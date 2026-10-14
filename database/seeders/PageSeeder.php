<?php

namespace Database\Seeders;

use App\Models\Page;
use Illuminate\Database\Seeder;

class PageSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Pages
        $pages = [
            [
                'title' => 'Products',
                'title_ar' => 'পণ্যসমূহ',
                'slug' => 'products',
                'url' => 'products',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Shops',
                'title_ar' => 'দোকানসমূহ',
                'slug' => 'shops',
                'url' => 'shops',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Most Popular',
                'title_ar' => 'জনপ্রিয় পণ্য',
                'slug' => 'most-popular',
                'url' => 'most-popular',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Digital Products',
                'title_ar' => 'ডিজিটাল সামগ্রী',
                'slug' => 'digital-products',
                'url' => 'digital-products',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Best Deal',
                'title_ar' => 'সেরা অফার',
                'slug' => 'best-deal',
                'url' => 'best-deal',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Contact',
                'title_ar' => 'যোগাযোগ',
                'slug' => 'contact-us',
                'url' => 'contact-us',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'Blogs',
                'title_ar' => 'ব্লগ ও খবর',
                'slug' => 'blogs',
                'url' => 'blogs',
                'description' => null,
                'description_ar' => null,
                'is_active' => true,
                'is_default' => true,
                'is_editable' => false,
            ],
            [
                'title' => 'About Us',
                'title_ar' => 'আমাদের সম্পর্কে',
                'slug' => 'about-us',
                'url' => 'about-us',
                'description' => $this->aboutUsEnglish(),
                'description_ar' => $this->aboutUsBangla(),
                'is_active' => true,
                'is_default' => true,
                'is_editable' => true,
            ],
            [
                'title' => 'Privacy Policy',
                'title_ar' => 'গোপনীয়তা নীতি',
                'slug' => 'privacy-policy',
                'url' => 'privacy-policy',
                'description' => $this->privacyPolicyEnglish(),
                'description_ar' => $this->privacyPolicyBangla(),
                'is_active' => true,
                'is_default' => true,
                'is_editable' => true,
            ],
            [
                'title' => 'Terms of Service',
                'title_ar' => 'ব্যবহারের শর্তাবলী',
                'slug' => 'terms-and-conditions',
                'url' => 'terms-and-conditions',
                'description' => $this->termsEnglish(),
                'description_ar' => $this->termsBangla(),
                'is_active' => true,
                'is_default' => true,
                'is_editable' => true,
            ],
            [
                'title' => 'Return policy / Refund Policy',
                'title_ar' => 'রিটার্ন ও রিফান্ড নীতি',
                'slug' => 'return-and-refund-policy',
                'url' => 'page/return-and-refund-policy',
                'description' => $this->returnRefundEnglish(),
                'description_ar' => $this->returnRefundBangla(),
                'is_active' => true,
                'is_default' => false,
                'is_editable' => true,
            ],
            [
                'title' => 'Shipping & Delivery Policy',
                'title_ar' => 'শিপিং ও ডেলিভারি নীতি',
                'slug' => 'shipping-and-delivery-policy',
                'url' => 'page/shipping-and-delivery-policy',
                'description' => $this->shippingEnglish(),
                'description_ar' => $this->shippingBangla(),
                'is_active' => true,
                'is_default' => false,
                'is_editable' => true,
            ],
        ];

        foreach ($pages as $page) {
            Page::updateOrCreate(
                ['slug' => $page['slug']],
                $page
            );
        }
    }

    private function privacyPolicyEnglish(): string
    {
        return '<h2>Privacy Policy</h2>' .
            '<p>We value your privacy and are committed to protecting your personal data. This Privacy Policy describes how we collect, use, and safeguard information when you use our e-commerce platform.</p>' .
            '<h3>1. Information We Collect</h3>' .
            '<p>We collect information you provide directly to us when creating an account, placing an order, or contacting customer support. This includes your name, email address, phone number, shipping address, and payment confirmation details.</p>' .
            '<h3>2. How We Use Your Information</h3>' .
            '<p>Your information is used solely to process transactions, deliver orders, send order notifications, prevent fraudulent activities, and improve your overall shopping experience.</p>' .
            '<h3>3. Data Protection & Security</h3>' .
            '<p>We implement industry-standard encryption and security protocols to ensure that your personal credentials and order history remain strictly confidential.</p>' .
            '<h3>4. Contact Us</h3>' .
            '<p>If you have any questions regarding your personal information, please reach out to our support team.</p>';
    }

    private function privacyPolicyBangla(): string
    {
        return '<h2>গোপনীয়তা নীতি</h2>' .
            '<p>আমরা আপনার তথ্যের গোপনীয়তাকে সর্বোচ্চ গুরুত্ব দিয়ে থাকি। এই গোপনীয়তা নীতিমালায় উল্লেখ করা হয়েছে যে আমাদের প্ল্যাটফর্ম ব্যবহার করার সময় আমরা কীভাবে আপনার তথ্য সংগ্রহ, সংরক্ষণ ও সুরক্ষিত রাখি।</p>' .
            '<h3>১. সংগৃহীত তথ্য</h3>' .
            '<p>অ্যাকাউন্ট তৈরি, অর্ডার প্রদান বা কাস্টমার সাপোর্টে যোগাযোগের সময় আপনার নাম, ইমেইল, মোবাইল নম্বর এবং ডেলিভারির ঠিকানা সংগ্রহ করা হয়।</p>' .
            '<h3>২. তথ্যের ব্যবহার</h3>' .
            '<p>আপনার সংগৃহীত তথ্য কেবল অর্ডার প্রক্রিয়াকরণ, দ্রুত ডেলিভারি নিশ্চিতকরণ এবং মানসম্পন্ন সেবা প্রদানের কাজে ব্যবহার করা হয়।</p>' .
            '<h3>৩. তথ্য নিরাপত্তা</h3>' .
            '<p>আপনার ব্যক্তিগত তথ্য এবং লেনদেনের নিরাপত্তা নিশ্চিত করতে আমরা আধুনিক এনক্রিপশন ও তথ্য সুরক্ষা ব্যবস্থা মেনে চলি।</p>' .
            '<h3>৪. যোগাযোগ</h3>' .
            '<p>গোপনীয়তা নীতিমালা সংক্রান্ত যেকোনো জিজ্ঞাসা বা প্রশ্নের জন্য আমাদের সাপোর্ট সেন্টারে যোগাযোগ করুন।</p>';
    }

    private function termsEnglish(): string
    {
        return '<h2>Terms of Service</h2>' .
            '<p>Welcome to our platform. By accessing or using our services, you agree to comply with and be bound by the following terms and conditions.</p>' .
            '<h3>1. Account Responsibilities</h3>' .
            '<p>Users are responsible for maintaining the confidentiality of their account credentials and for all activities that occur under their account.</p>' .
            '<h3>2. Products and Pricing</h3>' .
            '<p>All product descriptions, pricing, and availability are subject to change without prior notice. We make every effort to display accurate product details and images.</p>' .
            '<h3>3. Orders & Cancellation</h3>' .
            '<p>We reserve the right to refuse or cancel any order for reasons such as product unavailability, pricing errors, or suspected unauthorized or illegal transactions.</p>' .
            '<h3>4. Governing Law</h3>' .
            '<p>These terms and conditions are governed by and construed in accordance with applicable commercial and e-commerce laws.</p>';
    }

    private function termsBangla(): string
    {
        return '<h2>ব্যবহারের শর্তাবলী</h2>' .
            '<p>আমাদের প্ল্যাটফর্মে আপনাকে স্বাগতম। আমাদের পরিষেবাগুলো ব্যবহারের মাধ্যমে আপনি নিচের শর্তাবলীর প্রতি সম্মতি প্রকাশ করছেন।</p>' .
            '<h3>১. অ্যাকাউন্টের দায়িত্ব</h3>' .
            '<p>আপনার অ্যাকাউন্টের পাসওয়ার্ড এবং তথ্যের নিরাপত্তা বজায় রাখা আপনার দায়িত্ব। কোনো অননুমোদিত ব্যবহারের ক্ষেত্রে অবিলম্বে আমাদের জানান।</p>' .
            '<h3>২. পণ্য এবং মূল্য</h3>' .
            '<p>ওয়েবসাইটে প্রদর্শিত পণ্যের বিবরণ ও মূল্য যেকোনো সময় পরিবর্তিত হতে পারে। আমরা পণ্যের সঠিক তথ্য নিশ্চিত করার সর্বোচ্চ চেষ্টা করি।</p>' .
            '<h3>৩. অর্ডার বাতিল ও সংশোধন</h3>' .
            '<p>পণ্যের অপর্যাপ্ত স্টক, মূল্যের অনিচ্ছাকৃত ত্রুটি বা সন্দেহজনক লেনদেনের ক্ষেত্রে অর্ডার সংশোধন বা বাতিল করার অধিকার সংরক্ষিত থাকে।</p>' .
            '<h3>৪. আইনগত বিধান</h3>' .
            '<p>এই নীতিমালা দেশের প্রচলিত ইলেকট্রনিক কমার্স এবং ডিজিটাল নিরাপত্তা আইনের আলোকে পরিচালিত হয়।</p>';
    }

    private function returnRefundEnglish(): string
    {
        return '<h2>Return & Refund Policy</h2>' .
            '<p>We strive to ensure complete customer satisfaction with every purchase. If you are not satisfied with your item, we are here to help.</p>' .
            '<h3>1. Return Eligibility</h3>' .
            '<p>Products can be returned within 7 days of delivery if they are damaged, defective, or incorrect. Items must be unused, in their original packaging, and with all tags intact.</p>' .
            '<h3>2. Refund Process</h3>' .
            '<p>Once your returned item is received and inspected, we will notify you of the approval or rejection of your refund. Approved refunds will be credited back to your original payment method within 5-7 business days.</p>' .
            '<h3>3. Non-Returnable Items</h3>' .
            '<p>Perishable goods, personal hygiene products, and downloadable digital items are not eligible for returns.</p>';
    }

    private function returnRefundBangla(): string
    {
        return '<h2>রিটার্ন ও রিফান্ড নীতি</h2>' .
            '<p>গ্রাহকদের সন্তুষ্টি আমাদের প্রধান অগ্রাধিকার। পণ্য গ্রহণের পর কোনো সমস্যা দেখা দিলে আপনি সহজ প্রক্রিয়ায় রিটার্ন বা রিফান্ড গ্রহণ করতে পারবেন।</p>' .
            '<h3>১. রিটার্নের যোগ্যতা</h3>' .
            '<p>ত্রুটিযুক্ত, ক্ষতিগ্রস্ত বা ভুল পণ্য প্রাপ্তির ক্ষেত্রে ডেলিভারির ৭ দিনের মধ্যে রিটার্নের অনুরোধ করা যাবে। পণ্যটি অব্যবহৃত এবং মূল প্যাকেটিংসহ থাকতে হবে।</p>' .
            '<h3>২. রিফান্ড প্রদান</h3>' .
            '<p>রিটার্নকৃত পণ্য যাচাই-বাছাইয়ের পর অনুমোদিত হলে ৫-৭ কার্যদিবসের মধ্যে আপনার মূল পেমেন্ট মাধ্যমে অথবা ডিজিটাল ওয়ালেটে টাকা ফেরত দেওয়া হবে।</p>' .
            '<h3>৩. অফেরতযোগ্য পণ্য</h3>' .
            '<p>ব্যক্তিগত স্বাস্থ্য বা হাইজিন পণ্য এবং ডিজিটাল পণ্য রিটার্ন বা রিফান্ডের আওতাভুক্ত নয়।</p>';
    }

    private function shippingEnglish(): string
    {
        return '<h2>Shipping & Delivery Policy</h2>' .
            '<p>We provide fast and secure delivery across all supported regions to bring your favorite products right to your doorstep.</p>' .
            '<h3>1. Delivery Timelines</h3>' .
            '<p>Standard delivery typically takes 2-3 business days within metropolitan areas and 3-5 business days for other regional destinations.</p>' .
            '<h3>2. Shipping Charges</h3>' .
            '<p>Shipping costs are calculated at checkout based on package weight, delivery location, and selected shipping tier.</p>' .
            '<h3>3. Order Tracking</h3>' .
            '<p>Once your order is dispatched, a tracking number and link will be provided via SMS and email to monitor your package in real-time.</p>';
    }

    private function shippingBangla(): string
    {
        return '<h2>শিপিং ও ডেলিভারি নীতি</h2>' .
            '<p>আমরা সর্বোচ্চ দ্রুততা ও নিরাপত্তার সাথে দেশব্যাপী আপনার অর্ডারকৃত পণ্য পৌঁছে দিতে প্রতিশ্রুতিবদ্ধ।</p>' .
            '<h3>১. ডেলিভারির সময়সীমা</h3>' .
            '<p>মেট্রোপলিটন এলাকায় সাধারণত ২-৩ কার্যদিবস এবং অন্যান্য জেলায় ৩-৫ কার্যদিবসের মধ্যে ডেলিভারি সম্পন্ন হয়।</p>' .
            '<h3>২. ডেলিভারি চার্জ</h3>' .
            '<p>ডেলিভারির অবস্থান এবং পণ্যের ওজনের ওপর ভিত্তি করে চেকআউটের সময় ডেলিভারি চার্জ নির্ধারিত হয়।</p>' .
            '<h3>৩. অর্ডার ট্র্যাকিং</h3>' .
            '<p>পণ্য কুরিয়ারে হস্তান্তরের পর ট্র্যাকিং কোড এসএমএস এবং ইমেলের মাধ্যমে প্রদান করা হবে, যার মাধ্যমে আপনি সরাসরি অর্ডারের অবস্থান জানতে পারবেন।</p>';
    }

    private function aboutUsEnglish(): string
    {
        return '<h2>About Us</h2>' .
            '<p>Welcome to our online marketplace, your premier destination for quality lifestyle, electronics, fashion, and everyday essentials.</p>' .
            '<p>Founded with a vision to redefine online shopping, our mission is to empower sellers and deliver authentic, top-tier products to customers with unrivaled speed, reliability, and service.</p>' .
            '<h3>Why Shop With Us?</h3>' .
            '<ul>' .
            '<li><strong>Authentic Products:</strong> 100% genuine items directly sourced from verified brands and trusted merchants.</li>' .
            '<li><strong>Secure Checkout:</strong> Industry-standard payment gateways ensuring effortless and safe transactions.</li>' .
            '<li><strong>Dedicated Support:</strong> Friendly 24/7 customer assistance ready to answer your inquiries.</li>' .
            '</ul>';
    }

    private function aboutUsBangla(): string
    {
        return '<h2>আমাদের সম্পর্কে</h2>' .
            '<p>আমাদের অনলাইন শপিং প্ল্যাটফর্মে আপনাকে স্বাগতম। গুণগত মানসম্পন্ন গ্যাজেট, ফ্যাশন এবং দৈনন্দিন প্রয়োজনীয় পণ্যের বিশ্বস্ত গন্তব্য।</p>' .
            '<p>গ্রাহকদের জন্য একটি নির্ভরযোগ্য, সহজ এবং চমৎকার শপিং অভিজ্ঞতা গড়ে তোলাই আমাদের মূল লক্ষ্য। আমরা সরাসরি ভেরিফায়েড বিক্রেতা ও ব্র্যান্ডের থেকে আসল পণ্য সরবরাহ নিশ্চিত করি।</p>' .
            '<h3>আমাদের বিশেষত্ব:</h3>' .
            '<ul>' .
            '<li><strong>১০০% আসল পণ্য:</strong> শীর্ষস্থানীয় ব্র্যান্ড ও বিশ্বস্ত বিক্রেতাদের থেকে সংগৃহীত।</li>' .
            '<li><strong>নিরাপদ লেনদেন:</strong> আধুনিক ও সুরক্ষিত পেমেন্ট গেটওয়ের মাধ্যমে সহজ কেনাকাটা।</li>' .
            '<li><strong>সার্বক্ষণিক সহায়তা:</strong> আপনার যেকোনো প্রয়োজনে আমাদের কাস্টমার কেয়ার টিম সর্বদা প্রস্তুত।</li>' .
            '</ul>';
    }
}
