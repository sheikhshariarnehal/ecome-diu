<?php

namespace Database\Seeders;

use App\Models\SupportItem;
use Illuminate\Database\Seeder;

class SupportItemSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $items = [
            [
                'icon' => 'assets/icons/secure-payment.svg',
                'title' => 'Secure Payments',
                'ar_title' => 'নিরাপদ পেমেন্ট',
                'description' => '100% safe & trusted',
                'ar_description' => '১০০% নিরাপদ ও বিশ্বস্ত লেনদেন',
                'order' => 1,
            ],
            [
                'icon' => 'assets/icons/truck-time.svg',
                'title' => 'Free Delivery',
                'ar_title' => 'ফ্রি ডেলিভারি',
                'description' => 'On orders over 999',
                'ar_description' => '৯৯৯ টাকার বেশি অর্ডারে ফ্রি শিপিং',
                'order' => 2,
            ],
            [
                'icon' => 'assets/icons/card_support.svg',
                'title' => '100% Authentic',
                'ar_title' => '১০০% আসল পণ্য',
                'description' => 'Genuine products only',
                'ar_description' => 'শুধুমাত্র খাঁটি ও আসল পণ্য',
                'order' => 3,
            ],
            [
                'icon' => 'assets/icons/support.svg',
                'title' => '24/7 Support',
                'ar_title' => '২৪/৭ কাস্টমার সাপোর্ট',
                'description' => 'We are always here',
                'ar_description' => 'আমরা সর্বদা আপনার সেবায় প্রস্তুত',
                'order' => 4,
            ],
            [
                'icon' => 'assets/icons/easy-return.svg',
                'title' => 'Easy Returns',
                'ar_title' => 'সহজ রিটার্ন সুবিধা',
                'description' => 'Hassle free returns',
                'ar_description' => 'ঝামেলাহীন ও দ্রুত রিটার্ন পলিসি',
                'order' => 5,
            ],
        ];

        foreach ($items as $item) {
            $existing = SupportItem::where('title', $item['title'])->first();
            if ($existing) {
                $existing->update([
                    'ar_title' => $item['ar_title'],
                    'description' => $item['description'],
                    'ar_description' => $item['ar_description'],
                    'order' => $item['order'],
                ]);
            } else {
                SupportItem::create(array_merge($item, ['is_active' => true]));
            }
        }
    }
}
