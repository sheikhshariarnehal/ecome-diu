<?php

namespace App\Http\Controllers;

use App\Events\ProductChatMessageSent;
use App\Models\Product;
use App\Models\ProductChat;
use App\Models\ProductChatMessage;
use App\Models\User;
use App\Repositories\MediaRepository;
use App\Repositories\NotificationRepository;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProductChatController extends Controller
{
    /**
     * List product chat threads for the authenticated Admin or Shop user.
     */
    public function threads(Request $request): JsonResponse
    {
        $context = $this->resolveViewerContext($request->user());
        $viewerType = $context['viewer_type'];
        $search = trim((string) $request->query('search', ''));

        $query = ProductChat::query()
            ->with([
                'product:id,name,slug,shop_id,price,discount_price,quantity,media_id,product_thumbnail,deleted_at',
                'product.media:id,src',
                'shop:id,name,user_id,logo_id,last_online,deleted_at',
                'shop.user:id,name,phone,email,media_id,last_online,deleted_at',
                'shop.user.media:id,src',
                'shop.mediaLogo:id,src',
                'latestMessage.sender:id,name,media_id,deleted_at',
                'latestMessage.attachment:id,name,src,type,extension',
            ])
            ->withCount([
                'messages as unread_count' => function ($q) use ($viewerType) {
                    $q->where('sender_type', '!=', $viewerType)
                        ->where('is_seen', false);
                },
            ]);

        if ($viewerType === 'shop') {
            $query->where('shop_id', $context['shop_id']);
        } elseif ($request->filled('shop_id')) {
            $query->where('shop_id', (int) $request->query('shop_id'));
        }

        if ($search !== '') {
            $query->where(function ($q) use ($search) {
                $q->whereHas('product', function ($pq) use ($search) {
                    $pq->where('name', 'LIKE', "%{$search}%");
                })->orWhereHas('shop', function ($sq) use ($search) {
                    $sq->where('name', 'LIKE', "%{$search}%")
                        ->orWhereHas('user', function ($uq) use ($search) {
                            $uq->where('name', 'LIKE', "%{$search}%");
                        });
                });
            });
        }

        $threads = $query->orderByDesc('last_message_at')
            ->orderByDesc('id')
            ->get();

        $rootShopId = generaleSetting('rootShop')?->id;

        $data = $threads->map(function (ProductChat $chat) use ($viewerType, $rootShopId) {
            return $this->serializeThread($chat, $viewerType, $rootShopId);
        })->values();

        return $this->json('success', [
            'viewer_type' => $viewerType,
            'total_unread' => $this->countUnreadForContext($context),
            'threads' => $data,
        ]);
    }

    /**
     * Load product chat metadata and messages for a specific product (optionally filtered with after_id).
     */
    public function show(Request $request, int $productId): JsonResponse
    {
        $product = Product::withTrashed()
            ->with(['media', 'shop.user.media', 'shop.mediaLogo', 'brand'])
            ->findOrFail($productId);

        $context = $this->resolveViewerContext($request->user(), $product);
        $viewerType = $context['viewer_type'];

        $chat = ProductChat::where('product_id', $product->id)
            ->where('shop_id', $product->shop_id)
            ->first();

        $afterId = (int) $request->query('after_id', 0);

        $messages = collect();
        if ($chat) {
            // Mark opposite side's unread messages as seen when viewing this thread.
            ProductChatMessage::where('product_chat_id', $chat->id)
                ->where('sender_type', '!=', $viewerType)
                ->where('is_seen', false)
                ->update([
                    'is_seen' => true,
                    'seen_at' => now(),
                ]);

            $messages = ProductChatMessage::query()
                ->where('product_chat_id', $chat->id)
                ->when($afterId > 0, fn ($q) => $q->where('id', '>', $afterId))
                ->with(['sender.media', 'attachment'])
                ->orderBy('id', 'asc')
                ->get();
        }

        // Also return IDs of outgoing messages that have now been seen so the sender's checkmarks stay live.
        $seenOutgoingIds = $chat
            ? ProductChatMessage::where('product_chat_id', $chat->id)
                ->where('sender_type', $viewerType)
                ->where('is_seen', true)
                ->pluck('id')
                ->values()
            : collect();

        $rootShopId = generaleSetting('rootShop')?->id;

        return $this->json('success', [
            'viewer_type' => $viewerType,
            'thread_id' => $chat?->id,
            'is_own_root_shop' => $rootShopId && (int) $product->shop_id === (int) $rootShopId,
            'product' => $this->serializeProduct($product),
            'shop' => $this->serializeShop($product),
            'messages' => $messages->map(fn (ProductChatMessage $m) => $this->serializeMessage($m, $viewerType))->values(),
            'seen_message_ids' => $seenOutgoingIds,
            'total_unread' => $this->countUnreadForContext($context),
        ]);
    }

    /**
     * Send a message (and optional attachment) on a product chat thread.
     */
    public function store(Request $request, int $productId): JsonResponse
    {
        $product = Product::withTrashed()
            ->with(['media', 'shop.user', 'shop.mediaLogo'])
            ->findOrFail($productId);

        $context = $this->resolveViewerContext($request->user(), $product);
        $viewerType = $context['viewer_type'];
        $user = $request->user();

        $validated = $request->validate([
            'message' => ['nullable', 'string', 'max:5000', 'required_without:attachment'],
            'attachment' => ['nullable', 'file', 'max:10240', 'mimes:jpg,jpeg,png,gif,webp,pdf,doc,docx,xls,xlsx,txt,zip'],
        ]);

        $body = isset($validated['message']) ? trim((string) $validated['message']) : null;
        if ($body === '') {
            $body = null;
        }

        if ($body === null && ! $request->hasFile('attachment')) {
            return $this->json(__('Please type a message or attach a file.'), [], 422);
        }

        $chat = ProductChat::firstOrCreate(
            [
                'product_id' => $product->id,
                'shop_id' => $product->shop_id,
            ]
        );

        $attachmentMedia = null;
        if ($request->hasFile('attachment')) {
            $attachmentMedia = MediaRepository::storeByRequest(
                $request->file('attachment'),
                'product-chat-attachments'
            );
        }

        $message = ProductChatMessage::create([
            'product_chat_id' => $chat->id,
            'product_id' => $product->id,
            'shop_id' => $product->shop_id,
            'sender_id' => $user->id,
            'sender_type' => $viewerType,
            'message' => $body,
            'attachment_id' => $attachmentMedia?->id,
            'is_seen' => false,
        ]);

        $previewText = $body ?? ($attachmentMedia ? '[Attachment] ' . $attachmentMedia->name : '');
        $chat->update([
            'last_message' => $previewText,
            'last_message_at' => $message->created_at,
        ]);

        $message->load(['sender.media', 'attachment']);

        $this->dispatchNotification($product, $message, $viewerType, $user);

        $serializedForAdmin = $this->serializeMessage($message, 'admin');
        $serializedForShop = $this->serializeMessage($message, 'shop');

        $this->dispatchBroadcast($product, [
            'thread_id' => $chat->id,
            'product_id' => $product->id,
            'shop_id' => $product->shop_id,
            'sender_type' => $viewerType,
            'message_admin' => $serializedForAdmin,
            'message_shop' => $serializedForShop,
        ]);

        return $this->json(__('Message sent successfully'), [
            'thread_id' => $chat->id,
            'message' => $this->serializeMessage($message, $viewerType),
        ]);
    }

    /**
     * Return total unread product-chat message count for the current viewer.
     */
    public function unreadCount(Request $request): JsonResponse
    {
        $context = $this->resolveViewerContext($request->user());

        return $this->json('success', [
            'viewer_type' => $context['viewer_type'],
            'unread_count' => $this->countUnreadForContext($context),
        ]);
    }

    /**
     * Resolve whether the authenticated user acts as 'admin' or 'shop', and enforce access.
     */
    private function resolveViewerContext(?User $user, ?Product $product = null): array
    {
        if (! $user) {
            abort(401);
        }

        $context = ProductChat::resolveContextForUser($user);
        if (! $context) {
            abort(403);
        }

        if ($context['viewer_type'] === 'shop' && $product && (int) $product->shop_id !== (int) $context['shop_id']) {
            abort(403, 'You do not have access to this product chat.');
        }

        return $context;
    }

    private function countUnreadForContext(array $context): int
    {
        $query = ProductChatMessage::query()
            ->where('sender_type', '!=', $context['viewer_type'])
            ->where('is_seen', false);

        if ($context['viewer_type'] === 'shop') {
            $query->where('shop_id', $context['shop_id']);
        }

        return $query->count();
    }

    private function serializeProduct(Product $product): array
    {
        return [
            'id' => $product->id,
            'name' => $product->name,
            'slug' => $product->slug,
            'price' => $product->price,
            'discount_price' => $product->discount_price,
            'formatted_price' => showCurrency($product->discount_price > 0 ? $product->discount_price : $product->price),
            'original_price' => $product->discount_price > 0 ? showCurrency($product->price) : null,
            'quantity' => $product->quantity,
            'thumbnail' => $product->thumbnail,
            'admin_show_url' => route('admin.product.show', $product->id) . '?open_chat=1',
            'shop_show_url' => route('shop.product.show', $product->id) . '?open_chat=1',
        ];
    }

    private function serializeShop(Product $product): array
    {
        $shop = $product->shop;
        $owner = $shop?->user;

        return [
            'id' => $shop?->id,
            'name' => $shop?->name ?? __('Unknown Shop'),
            'logo' => $shop?->logo ?? asset('default/default.jpg'),
            'owner_id' => $owner?->id,
            'owner_name' => $owner?->name ?? __('Shop Owner'),
            'owner_phone' => $owner?->phone,
            'owner_email' => $owner?->email,
            'owner_avatar' => $owner?->thumbnail ?? asset('default/profile.jpg'),
            'is_online' => (bool) ($owner?->last_online && $owner->last_online >= now()),
        ];
    }

    private function serializeMessage(ProductChatMessage $message, string $viewerType): array
    {
        $sender = $message->sender;
        $attachment = $message->attachment;
        $attachmentUrl = null;
        if ($attachment && $attachment->src && Storage::exists($attachment->src)) {
            $attachmentUrl = Storage::url($attachment->src);
        }

        return [
            'id' => $message->id,
            'product_chat_id' => $message->product_chat_id,
            'product_id' => $message->product_id,
            'shop_id' => $message->shop_id,
            'sender_id' => $message->sender_id,
            'sender_type' => $message->sender_type,
            'sender_role_label' => $message->sender_type === 'admin' ? __('Super Admin') : __('Shop Owner'),
            'sender_name' => $sender?->name ?? ($message->sender_type === 'admin' ? __('Super Admin') : __('Shop Owner')),
            'sender_avatar' => $sender?->thumbnail ?? asset('default/profile.jpg'),
            'is_mine' => $message->sender_type === $viewerType,
            'message' => $message->message,
            'attachment' => $attachmentUrl ? [
                'id' => $attachment->id,
                'name' => $attachment->name,
                'url' => $attachmentUrl,
                'type' => $attachment->type,
                'extension' => strtolower((string) $attachment->extension),
                'is_image' => in_array(strtolower((string) $attachment->extension), ['jpg', 'jpeg', 'png', 'gif', 'webp'], true),
            ] : null,
            'is_seen' => (bool) $message->is_seen,
            'created_at' => $message->created_at?->toIso8601String(),
        ];
    }

    private function serializeThread(ProductChat $chat, string $viewerType, ?int $rootShopId): array
    {
        $product = $chat->product;
        $shop = $chat->shop;
        $owner = $shop?->user;

        return [
            'id' => $chat->id,
            'product_id' => $chat->product_id,
            'shop_id' => $chat->shop_id,
            'is_own_root_shop' => $rootShopId && (int) $chat->shop_id === (int) $rootShopId,
            'product_name' => $product?->name ?? __('Deleted Product'),
            'product_thumbnail' => $product?->thumbnail ?? asset('default/default.jpg'),
            'product_price' => $product ? showCurrency($product->discount_price > 0 ? $product->discount_price : $product->price) : null,
            'admin_show_url' => $product ? route('admin.product.show', $product->id) . '?open_chat=1' : '#',
            'shop_show_url' => $product ? route('shop.product.show', $product->id) . '?open_chat=1' : '#',
            'shop_name' => $shop?->name ?? __('Unknown Shop'),
            'shop_logo' => $shop?->logo ?? asset('default/default.jpg'),
            'owner_name' => $owner?->name ?? __('Shop Owner'),
            'owner_avatar' => $owner?->thumbnail ?? asset('default/profile.jpg'),
            'is_online' => (bool) ($owner?->last_online && $owner->last_online >= now()),
            'last_message' => $chat->last_message ?? '',
            'last_message_at' => $chat->last_message_at?->toIso8601String(),
            'last_message_human' => $chat->last_message_at ? $chat->last_message_at->diffForHumans() : '',
            'unread_count' => (int) ($chat->unread_count ?? 0),
            'viewer_type' => $viewerType,
        ];
    }

    private function dispatchNotification(Product $product, ProductChatMessage $message, string $viewerType, User $sender): void
    {
        $rootShopId = generaleSetting('rootShop')?->id;
        if ($rootShopId && (int) $product->shop_id === (int) $rootShopId && $viewerType === 'admin') {
            // Avoid notifying root shop for its own admin inquiry.
            return;
        }

        $snippet = $message->message
            ? str($message->message)->limit(80)->toString()
            : __('Sent an attachment');

        try {
            if ($viewerType === 'admin') {
                NotificationRepository::storeByRequest((object) [
                    'title' => __('New Product Inquiry: ') . str($product->name)->limit(35),
                    'content' => $sender->name . ': ' . $snippet,
                    'url' => '/shop/product/' . $product->id . '/show?open_chat=1',
                    'icon' => 'bi-chat-dots-fill',
                    'type' => 'info',
                    'shop_id' => $product->shop_id,
                ]);
            } else {
                NotificationRepository::storeByRequest((object) [
                    'title' => __('Shop Reply on ') . str($product->name)->limit(35),
                    'content' => ($product->shop?->name ?? $sender->name) . ': ' . $snippet,
                    'url' => '/admin/product/' . $product->id . '/show?open_chat=1',
                    'icon' => 'bi-chat-dots-fill',
                    'type' => 'info',
                    'shop_id' => null,
                ]);
            }
        } catch (\Throwable $th) {
            // Do not fail message delivery if notification persistence encounters a non-critical error.
        }
    }

    private function dispatchBroadcast(Product $product, array $payload): void
    {
        if (
            config('broadcasting.default') !== 'pusher'
            || empty(config('broadcasting.connections.pusher.key'))
            || empty(config('broadcasting.connections.pusher.secret'))
        ) {
            return;
        }

        try {
            ProductChatMessageSent::dispatch((int) $product->id, (int) $product->shop_id, $payload);
        } catch (\Throwable $th) {
            // Gracefully fall back to AJAX polling if Pusher credentials/network fail.
        }
    }
}
