<?php

namespace App\Models;

use App\Enums\Roles;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class ProductChat extends Model
{
    use HasFactory;

    protected $guarded = ['id'];

    protected $casts = [
        'last_message_at' => 'datetime',
    ];

    /**
     * Get the product this chat thread belongs to.
     */
    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class)->withTrashed();
    }

    /**
     * Get the shop that owns the product.
     */
    public function shop(): BelongsTo
    {
        return $this->belongsTo(Shop::class)->withTrashed();
    }

    /**
     * Get all messages in this product chat thread.
     */
    public function messages(): HasMany
    {
        return $this->hasMany(ProductChatMessage::class);
    }

    /**
     * Get the latest message in this thread.
     */
    public function latestMessage(): HasOne
    {
        return $this->hasOne(ProductChatMessage::class)->latestOfMany();
    }

    /**
     * Determine whether the user acts as 'admin' or 'shop' for product chats.
     */
    public static function resolveContextForUser(?User $user): ?array
    {
        if (! $user) {
            return null;
        }

        $isAdminRole = $user->hasRole(Roles::ROOT->value) || $user->hasRole(Roles::ADMIN->value);

        $isNonShopStaff = $user->shop_id === null
            && ! $user->hasAnyRole([
                Roles::SHOP->value,
                Roles::CUSTOMER->value,
                Roles::DRIVER->value,
                Roles::VISITOR->value,
                Roles::SUPPLIER->value,
            ])
            && $user->roles()->where('is_shop', '!=', 1)->exists();

        if ($isAdminRole || $isNonShopStaff) {
            if (
                ! $user->hasRole(Roles::ROOT->value)
                && ! $user->can('admin.product.show')
                && ! $user->can('admin.conversation.customer.chat.index')
            ) {
                return null;
            }

            return [
                'viewer_type' => 'admin',
                'shop_id' => null,
            ];
        }

        $shop = generaleSetting('shop', $user);
        $isShopUser = $shop && ($user->hasRole(Roles::SHOP->value) || (int) $user->shop_id === (int) $shop->id);

        if ($isShopUser) {
            return [
                'viewer_type' => 'shop',
                'shop_id' => (int) $shop->id,
            ];
        }

        return null;
    }

    /**
     * Count unread messages on a specific product for the given user.
     */
    public static function unreadCountForProduct(Product $product, ?User $user): int
    {
        $context = self::resolveContextForUser($user);
        if (! $context) {
            return 0;
        }

        if ($context['viewer_type'] === 'shop' && (int) $product->shop_id !== (int) $context['shop_id']) {
            return 0;
        }

        return ProductChatMessage::query()
            ->where('product_id', $product->id)
            ->where('shop_id', $product->shop_id)
            ->where('sender_type', '!=', $context['viewer_type'])
            ->where('is_seen', false)
            ->count();
    }
}
