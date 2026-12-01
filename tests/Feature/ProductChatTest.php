<?php

namespace Tests\Feature;

use App\Enums\Roles;
use App\Http\Middleware\CheckHasRootUser;
use App\Http\Middleware\EnsureInstalled;
use App\Models\GeneraleSetting;
use App\Models\Product;
use App\Models\ProductChat;
use App\Models\ProductChatMessage;
use App\Models\Shop;
use App\Models\User;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use Spatie\Permission\Models\Role;
use Tests\TestCase;

class ProductChatTest extends TestCase
{
    private User $rootUser;
    private Shop $rootShop;
    private User $vendorOwner;
    private Shop $vendorShop;
    private User $otherVendorOwner;
    private Shop $otherVendorShop;
    private User $customerUser;
    private Product $vendorProduct;
    private Product $rootProduct;
    private Product $otherVendorProduct;

    protected function setUp(): void
    {
        parent::setUp();

        $this->withoutMiddleware([EnsureInstalled::class, CheckHasRootUser::class]);
        Cache::flush();
        app(\Spatie\Permission\PermissionRegistrar::class)->forgetCachedPermissions();

        $this->buildMinimalSchema();

        foreach (Roles::cases() as $role) {
            Role::firstOrCreate(['name' => $role->value, 'guard_name' => 'web']);
        }

        GeneraleSetting::create([
            'name' => 'Test Store',
            'currency' => '$',
            'shop_type' => 'multi',
        ]);

        $this->rootUser = User::create([
            'name' => 'Super Admin',
            'phone' => '01700000001',
            'email' => 'root@example.com',
            'password' => bcrypt('password'),
            'is_active' => true,
        ]);
        $this->rootUser->assignRole(Roles::ROOT->value);

        $this->rootShop = Shop::create([
            'user_id' => $this->rootUser->id,
            'name' => 'Root Shop',
            'status' => true,
        ]);

        $this->vendorOwner = User::create([
            'name' => 'Vendor Alice',
            'phone' => '01700000002',
            'email' => 'alice@example.com',
            'password' => bcrypt('password'),
            'is_active' => true,
        ]);
        $this->vendorOwner->assignRole(Roles::SHOP->value);

        $this->vendorShop = Shop::create([
            'user_id' => $this->vendorOwner->id,
            'name' => 'Alice Electronics',
            'status' => true,
        ]);

        $this->otherVendorOwner = User::create([
            'name' => 'Vendor Bob',
            'phone' => '01700000003',
            'email' => 'bob@example.com',
            'password' => bcrypt('password'),
            'is_active' => true,
        ]);
        $this->otherVendorOwner->assignRole(Roles::SHOP->value);

        $this->otherVendorShop = Shop::create([
            'user_id' => $this->otherVendorOwner->id,
            'name' => 'Bob Fashion',
            'status' => true,
        ]);

        $this->customerUser = User::create([
            'name' => 'Customer Carol',
            'phone' => '01700000004',
            'email' => 'carol@example.com',
            'password' => bcrypt('password'),
            'is_active' => true,
        ]);
        $this->customerUser->assignRole(Roles::CUSTOMER->value);

        $this->vendorProduct = Product::create([
            'shop_id' => $this->vendorShop->id,
            'name' => 'Wireless Mechanical Keyboard',
            'slug' => 'wireless-mechanical-keyboard',
            'price' => 120,
            'discount_price' => 99,
            'quantity' => 15,
            'short_description' => 'Compact wireless keyboard',
            'description' => 'Detailed keyboard specs',
            'is_active' => true,
            'is_approve' => true,
        ]);

        $this->rootProduct = Product::create([
            'shop_id' => $this->rootShop->id,
            'name' => 'Root Flagship Item',
            'slug' => 'root-flagship-item',
            'price' => 50,
            'discount_price' => 0,
            'quantity' => 10,
            'short_description' => 'Owned by root shop',
            'description' => 'Root item details',
            'is_active' => true,
            'is_approve' => true,
        ]);

        $this->otherVendorProduct = Product::create([
            'shop_id' => $this->otherVendorShop->id,
            'name' => 'Leather Jacket',
            'slug' => 'leather-jacket',
            'price' => 200,
            'discount_price' => 0,
            'quantity' => 5,
            'short_description' => 'Warm jacket',
            'description' => 'Jacket details',
            'is_active' => true,
            'is_approve' => true,
        ]);
    }

    private function buildMinimalSchema(): void
    {
        Schema::create('media', function (Blueprint $table) {
            $table->id();
            $table->string('type')->nullable();
            $table->string('name')->nullable();
            $table->string('src');
            $table->string('extension')->nullable();
            $table->timestamps();
        });

        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->string('phone')->nullable();
            $table->string('email')->nullable();
            $table->string('password');
            $table->foreignId('media_id')->nullable();
            $table->foreignId('shop_id')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamp('last_online')->nullable();
            $table->timestamp('email_verified_at')->nullable();
            $table->rememberToken();
            $table->softDeletes();
            $table->timestamps();
        });

        Schema::create('shops', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable();
            $table->string('name');
            $table->foreignId('logo_id')->nullable();
            $table->foreignId('banner_id')->nullable();
            $table->boolean('status')->default(true);
            $table->timestamp('last_online')->nullable();
            $table->softDeletes();
            $table->timestamps();
        });

        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id');
            $table->foreignId('brand_id')->nullable();
            $table->foreignId('unit_id')->nullable();
            $table->foreignId('media_id')->nullable();
            $table->foreignId('video_id')->nullable();
            $table->string('name');
            $table->string('slug')->nullable();
            $table->string('product_thumbnail')->nullable();
            $table->decimal('price', 12, 2)->default(0);
            $table->decimal('discount_price', 12, 2)->default(0);
            $table->decimal('discount', 12, 2)->default(0);
            $table->integer('discount_type')->default(0);
            $table->integer('quantity')->default(0);
            $table->text('short_description')->nullable();
            $table->longText('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->boolean('is_approve')->default(true);
            $table->boolean('is_new')->default(false);
            $table->boolean('is_preorder')->default(false);
            $table->softDeletes();
            $table->timestamps();
        });

        Schema::create('brands', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id')->nullable();
            $table->string('name');
            $table->timestamps();
        });

        Schema::create('categories', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id')->nullable();
            $table->string('name');
            $table->timestamps();
        });

        Schema::create('product_categories', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id');
            $table->foreignId('category_id');
        });

        Schema::create('shop_categories', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id');
            $table->foreignId('category_id');
        });

        Schema::create('colors', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id')->nullable();
            $table->string('name');
            $table->timestamps();
        });

        Schema::create('flash_sales', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->date('start_date')->nullable();
            $table->time('start_time')->nullable();
            $table->date('end_date')->nullable();
            $table->time('end_time')->nullable();
            $table->boolean('status')->default(false);
            $table->timestamps();
        });

        Schema::create('product_colors', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id');
            $table->foreignId('color_id');
            $table->decimal('price', 12, 2)->nullable();
            $table->string('img')->nullable();
        });

        Schema::create('sizes', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->timestamps();
        });

        Schema::create('product_sizes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id');
            $table->foreignId('size_id');
            $table->decimal('price', 12, 2)->nullable();
        });

        Schema::create('product_thumbnails', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id');
            $table->foreignId('media_id');
            $table->timestamps();
        });

        Schema::create('reviews', function (Blueprint $table) {
            $table->id();
            $table->foreignId('product_id');
            $table->integer('rating')->default(5);
            $table->timestamps();
        });

        Schema::create('order_products', function (Blueprint $table) {
            $table->id();
            $table->foreignId('order_id')->nullable();
            $table->foreignId('product_id');
            $table->integer('quantity')->default(1);
            $table->string('color')->nullable();
            $table->string('unit')->nullable();
            $table->string('size')->nullable();
            $table->decimal('price', 12, 2)->default(0);
            $table->timestamps();
        });

        Schema::create('orders', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id')->nullable();
            $table->string('order_status')->nullable();
            $table->boolean('pos_order')->default(false);
            $table->timestamps();
        });

        Schema::create('generate_settings', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->string('currency')->default('$');
            $table->string('currency_position')->default('prefix');
            $table->string('shop_type')->default('multi');
            $table->string('business_based_on')->nullable();
            $table->string('direction')->default('ltr');
            $table->string('footer_text')->nullable();
            $table->string('footer_phone')->nullable();
            $table->string('footer_email')->nullable();
            $table->foreignId('favicon_id')->nullable();
            $table->foreignId('logo_id')->nullable();
            $table->timestamps();
        });

        Schema::create('currencies', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->string('symbol')->default('$');
            $table->boolean('is_default')->default(true);
            $table->timestamps();
        });

        Schema::create('notifications', function (Blueprint $table) {
            $table->id();
            $table->string('title')->nullable();
            $table->text('content')->nullable();
            $table->foreignId('user_id')->nullable();
            $table->foreignId('shop_id')->nullable();
            $table->string('url')->nullable();
            $table->string('icon')->nullable();
            $table->string('type')->nullable();
            $table->foreignId('withdraw_id')->nullable();
            $table->boolean('is_read')->default(false);
            $table->timestamps();
        });

        Schema::create('roles', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('guard_name');
            $table->boolean('is_shop')->default(false);
            $table->timestamps();
        });

        Schema::create('permissions', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('guard_name');
            $table->timestamps();
        });

        Schema::create('model_has_permissions', function (Blueprint $table) {
            $table->unsignedBigInteger('permission_id');
            $table->string('model_type');
            $table->unsignedBigInteger('model_id');
            $table->primary(['permission_id', 'model_id', 'model_type']);
        });

        Schema::create('model_has_roles', function (Blueprint $table) {
            $table->unsignedBigInteger('role_id');
            $table->string('model_type');
            $table->unsignedBigInteger('model_id');
            $table->primary(['role_id', 'model_id', 'model_type']);
        });

        Schema::create('role_has_permissions', function (Blueprint $table) {
            $table->unsignedBigInteger('permission_id');
            $table->unsignedBigInteger('role_id');
            $table->primary(['permission_id', 'role_id']);
        });

        Schema::create('user_non_permissions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id');
            $table->string('name');
            $table->timestamps();
        });

        Schema::create('social_links', function (Blueprint $table) {
            $table->id();
            $table->string('name')->nullable();
            $table->string('link')->nullable();
            $table->string('logo')->nullable();
            $table->timestamps();
        });

        Schema::create('languages', function (Blueprint $table) {
            $table->id();
            $table->string('name')->default('English');
            $table->string('title')->default('English');
            $table->timestamps();
        });

        Schema::create('pre_order_settings', function (Blueprint $table) {
            $table->id();
            $table->boolean('is_active')->default(false);
            $table->timestamps();
        });

        Artisan::call('migrate', [
            '--path' => 'database/migrations/2026_12_01_000001_create_product_chats_table.php',
            '--force' => true,
        ]);
        Artisan::call('migrate', [
            '--path' => 'database/migrations/2026_12_01_000002_create_product_chat_messages_table.php',
            '--force' => true,
        ]);
    }

    public function test_super_admin_and_shop_owner_can_exchange_per_product_messages_and_attachments(): void
    {
        Storage::fake('public');

        $file = UploadedFile::fake()->image('spec-sheet.png', 200, 200);

        $sendResponse = $this->actingAs($this->rootUser)
            ->post(route('product-chats.store', $this->vendorProduct->id), [
                'message' => 'Please confirm battery capacity for this keyboard.',
                'attachment' => $file,
            ]);

        $sendResponse->assertOk()
            ->assertJsonPath('data.message.sender_type', 'admin')
            ->assertJsonPath('data.message.message', 'Please confirm battery capacity for this keyboard.')
            ->assertJsonPath('data.message.attachment.is_image', true);

        $this->assertDatabaseHas('product_chats', [
            'product_id' => $this->vendorProduct->id,
            'shop_id' => $this->vendorShop->id,
        ]);

        $this->assertDatabaseHas('notifications', [
            'shop_id' => $this->vendorShop->id,
        ]);

        $this->actingAs($this->vendorOwner)
            ->getJson(route('product-chats.unread'))
            ->assertOk()
            ->assertJsonPath('data.unread_count', 1);

        $showRes = $this->actingAs($this->vendorOwner)
            ->getJson(route('product-chats.show', $this->vendorProduct->id));

        $showRes->assertOk()
            ->assertJsonPath('data.viewer_type', 'shop')
            ->assertJsonPath('data.total_unread', 0)
            ->assertJsonCount(1, 'data.messages');

        $firstMsgId = $showRes->json('data.messages.0.id');
        $this->assertTrue(ProductChatMessage::find($firstMsgId)->is_seen);

        $this->actingAs($this->vendorOwner)
            ->postJson(route('product-chats.store', $this->vendorProduct->id), [
                'message' => 'It uses a 4000mAh rechargeable Li-Po battery.',
            ])
            ->assertOk()
            ->assertJsonPath('data.message.sender_type', 'shop');

        $this->actingAs($this->rootUser)
            ->getJson(route('product-chats.show', ['product' => $this->vendorProduct->id, 'after_id' => $firstMsgId]))
            ->assertOk()
            ->assertJsonCount(1, 'data.messages')
            ->assertJsonPath('data.messages.0.message', 'It uses a 4000mAh rechargeable Li-Po battery.')
            ->assertJsonPath('data.seen_message_ids.0', $firstMsgId);

        $this->actingAs($this->rootUser)
            ->getJson(route('product-chats.threads'))
            ->assertOk()
            ->assertJsonCount(1, 'data.threads')
            ->assertJsonPath('data.threads.0.product_id', $this->vendorProduct->id)
            ->assertJsonPath('data.threads.0.shop_name', 'Alice Electronics');

        $this->assertEquals(1, ProductChat::count());
        $this->assertEquals(2, ProductChatMessage::count());
    }

    public function test_vendor_cannot_access_another_shops_product_chat_and_customer_is_forbidden(): void
    {
        $this->actingAs($this->vendorOwner)
            ->getJson(route('product-chats.show', $this->otherVendorProduct->id))
            ->assertForbidden();

        $this->actingAs($this->vendorOwner)
            ->postJson(route('product-chats.store', $this->otherVendorProduct->id), [
                'message' => 'Unauthorized message',
            ])
            ->assertForbidden();

        $this->actingAs($this->customerUser)
            ->getJson(route('product-chats.threads'))
            ->assertForbidden();

        auth()->logout();

        $this->getJson(route('product-chats.unread'))
            ->assertUnauthorized();
    }

    public function test_root_shop_product_marks_is_own_root_shop_and_views_render_live_chat_ui(): void
    {
        $this->actingAs($this->rootUser)
            ->getJson(route('product-chats.show', $this->rootProduct->id))
            ->assertOk()
            ->assertJsonPath('data.is_own_root_shop', true);

        $this->actingAs($this->rootUser)
            ->get(route('admin.product.show', $this->vendorProduct->id) . '?open_chat=1')
            ->assertOk()
            ->assertSee('Live Chat with Owner')
            ->assertSee('plc-drawer')
            ->assertSee('Alice Electronics');

        $this->actingAs($this->vendorOwner)
            ->get(route('shop.product.show', $this->vendorProduct->id))
            ->assertOk()
            ->assertSee('Live Chat with Super Admin')
            ->assertSee('plc-drawer');

        $this->actingAs($this->rootUser)
            ->get(route('shop.customer.chat.index', ['tab' => 'product']))
            ->assertOk()
            ->assertSee('Product Chats')
            ->assertSee('Customer Chats');

        $this->actingAs($this->rootUser)
            ->get(route('admin.product.index'))
            ->assertOk()
            ->assertSee('open_chat=1');

        $this->actingAs($this->vendorOwner)
            ->get(route('shop.product.index'))
            ->assertOk()
            ->assertSee('open_chat=1');

        $this->actingAs($this->vendorOwner)
            ->get(route('shop.product.index', ['view_type' => 'list']))
            ->assertOk()
            ->assertSee('open_chat=1');

        $this->actingAs($this->vendorOwner)
            ->get(route('shop.customer.chat.index', ['tab' => 'product']))
            ->assertOk()
            ->assertSee('Product Inquiries');
    }
}
