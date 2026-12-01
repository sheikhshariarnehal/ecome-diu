<?php

namespace App\Events;

use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class ProductChatMessageSent implements ShouldBroadcast
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    /**
     * Create a new event instance.
     */
    public function __construct(
        public int $productId,
        public int $shopId,
        public array $payload
    ) {}

    /**
     * Get the channels the event should broadcast on.
     *
     * @return array<int, string>
     */
    public function broadcastOn(): array
    {
        return [
            'product_chat_' . $this->productId . '_' . $this->shopId,
            'product_chat_admin',
            'product_chat_shop_' . $this->shopId,
        ];
    }

    /**
     * Broadcast event name.
     */
    public function broadcastAs(): string
    {
        return 'product-chat-message';
    }

    /**
     * Data payload sent to listeners.
     */
    public function broadcastWith(): array
    {
        return $this->payload;
    }
}
