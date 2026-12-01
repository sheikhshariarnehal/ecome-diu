<?php

use App\Models\Product;
use App\Models\ProductChat;
use App\Models\Shop;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('product_chat_messages', function (Blueprint $table) {
            $table->id();
            $table->foreignIdFor(ProductChat::class)->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Product::class)->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Shop::class)->constrained()->cascadeOnDelete();
            $table->foreignId('sender_id')->constrained('users')->cascadeOnDelete();
            $table->string('sender_type', 20); // 'admin' or 'shop'
            $table->text('message')->nullable();
            $table->foreignId('attachment_id')->nullable()->constrained('media')->nullOnDelete();
            $table->boolean('is_seen')->default(false);
            $table->timestamp('seen_at')->nullable();
            $table->timestamps();

            $table->index(['product_chat_id', 'id']);
            $table->index(['shop_id', 'sender_type', 'is_seen']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('product_chat_messages');
    }
};
