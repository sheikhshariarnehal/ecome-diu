<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\SubCategory;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class CategorySeeder extends Seeder
{
    private const CATEGORY_ARABIC = [
        'Electronics' => 'ইলেকট্রনিক্স',
        'Fashion & Clothing' => 'ফ্যাশন ও পোশাক',
        'Beauty & Personal Care' => 'সৌন্দর্য ও ব্যক্তিগত যত্ন',
        'Home & Living' => 'হোম ও লিভিং',
        'Grocery & Essentials' => 'মুদি ও নিত্যপ্রয়োজনীয় পণ্য',
        'Toys & Games' => 'খেলনা ও গেমস',
        'Sports & Outdoors' => 'খেলাধুলা ও আউটডোর',
        'Books & Stationery' => 'বই ও স্টেশনারি',
        'Automotive' => 'অটোমোবাইল ও যানবাহন',
        'Health & Wellness' => 'স্বাস্থ্য ও সুস্থতা',
        'Jewelry & Accessories' => 'গয়না ও এক্সেসরিজ',
    ];

    private const SUBCATEGORY_ARABIC = [
        'Mobile Phones' => 'মোবাইল ফোন',
        'Laptops' => 'ল্যাপটপ',
        'Headphones' => 'হেডফোন',
        'Smart Watches' => 'স্মার্ট ওয়াচ',
        'Cameras' => 'ক্যামেরা',
        'Accessories' => 'এক্সেসরিজ',
        'Tablets' => 'ট্যাবলেট',
        'Gaming Consoles' => 'গেমিং কনসোল',
        'Televisions' => 'টেলিভিশন',
        'Speakers' => 'স্পিকার',
        'Power Banks' => 'পাওয়ার ব্যাংক',
        'Computer Components' => 'কম্পিউটার পার্টস',
        'Networking Devices' => 'নেটওয়ার্কিং ডিভাইস',
        'Printers & Scanners' => 'প্রিন্টার ও স্ক্যানার',
        'Wearable Devices' => 'স্মার্ট পরিধেয় সামগ্রী',
        "Men's Wear" => 'পুরুষদের পোশাক',
        "Women's Wear" => 'মহিলাদের পোশাক',
        'Kids Fashion' => 'শিশুদের ফ্যাশন',
        'Footwear' => 'জুতা ও স্যান্ডেল',
        'Bags' => 'ব্যাগ',
        'Watches' => 'ঘড়ি',
        'Ethnic Wear' => 'ঐতিহ্যবাহী পোশাক',
        'Winter Clothing' => 'শীতের পোশাক',
        'Sports Fashion' => 'স্পোর্টস পোশাক',
        'Innerwear' => 'অন্তর্বাস',
        'Plus Size Fashion' => 'প্লাস সাইজ পোশাক',
        'Travel Bags' => 'ট্রাভেল ব্যাগ',
        'Jewelry Sets' => 'জুয়েলারি সেট',
        'Sunglasses' => 'সানগ্লাস',
        'Belts & Wallets' => 'বেল্ট ও মানিব্যাগ',
        'Skincare' => 'ত্বকের যত্ন',
        'Makeup' => 'মেকআপ',
        'Hair Care' => 'চুলের যত্ন',
        'Fragrances' => 'পারফিউম ও সুগন্ধি',
        'Bath & Body' => 'বাথ ও বডি কেয়ার',
        'Personal Care Tools' => 'ব্যক্তিগত পরিচর্যার সামগ্রী',
        'Nail Care' => 'নখের যত্ন',
        'Men Grooming' => 'পুরুষদের গ্রুমিং',
        'Beauty Devices' => 'বিউটি ডিভাইস',
        'Face Masks' => 'ফেস মাস্ক',
        'Organic Beauty' => 'অর্গানিক বিউটি পণ্য',
        'Sun Care' => 'সানস্ক্রিন ও সান কেয়ার',
        'Lip Care' => 'ঠোঁটের যত্ন',
        'Body Lotions' => 'বডি লোশন',
        'Salon Essentials' => 'স্যালুন সামগ্রী',
        'Furniture' => 'আসবাবপত্র',
        'Home Decor' => 'হোম ডেকর',
        'Kitchen & Dining' => 'কিচেন ও ডাইনিং',
        'Bedding' => 'বিছানা ও চাদর',
        'Lighting' => 'লাইটিং ও বাতি',
        'Storage & Organization' => 'স্টোরেজ ও অর্গানাইজার',
        'Curtains & Blinds' => 'পর্দা ও ব্লাইন্ডস',
        'Bathroom Accessories' => 'বাথরুম সামগ্রী',
        'Home Appliances' => 'গৃহস্থালি যন্ত্রপাতি',
        'Wall Art' => 'ওয়াল আর্ট ও ফ্রেম',
        'Cleaning Tools' => 'পরিষ্কার-পরিচ্ছন্নতার সামগ্রী',
        'Flooring' => 'ফ্লোরিং ও ম্যাট',
        'Garden Decor' => 'বাগান সাজানোর জিনিস',
        'Cookware' => 'রান্নার পাত্র',
        'Tableware' => 'ডিনার সেট ও ক্রোকারিজ',
        'Beverages' => 'পানীয় ও জুস',
        'Snacks' => 'স্ন্যাকস ও নাস্তা',
        'Cooking Essentials' => 'রান্নার প্রয়োজনীয় উপাদান',
        'Dairy & Eggs' => 'দুধ ও ডিম',
        'Cleaning Supplies' => 'ক্লিনিং সামগ্রী',
        'Household Essentials' => 'নিত্যপ্রয়োজনীয় গৃহস্থালি পণ্য',
        'Rice & Grains' => 'চাল ও খাদ্যশস্য',
        'Spices & Seasonings' => 'মসলা ও উপাদান',
        'Frozen Foods' => 'ফ্রোজেন ফুড',
        'Fresh Produce' => 'টাটকা শাকসবজি ও ফল',
        'Bakery Items' => 'বেকারি ও বিস্কুট',
        'Canned Foods' => 'ক্যানড ও টিনজাত খাবার',
        'Breakfast Foods' => 'সকালের নাস্তা',
        'Pet Supplies' => 'পোষা প্রাণীর সামগ্রী',
        'Laundry Care' => 'লন্ড্রি ও কাপড় ধোয়া সামগ্রী',
        'Educational Toys' => 'শিক্ষামূলক খেলনা',
        'Action Figures' => 'অ্যাকশন ফিগার',
        'Board Games' => 'বোর্ড গেমস',
        'Puzzles' => 'ধাঁধা ও পাজল',
        'Remote Control Toys' => 'রিমোট কন্ট্রোল খেলনা',
        'Outdoor Play' => 'আউটডোর খেলনা',
        'Dolls & Playsets' => 'পুতুল ও প্লে-সেট',
        'Building Blocks' => 'বিল্ডিং ব্লকস',
        'Pretend Play' => 'প্রিটেন্ড প্লে খেলনা',
        'Ride On Toys' => 'রাইড-অন খেলনা ও গাড়ি',
        'STEM Toys' => 'বিজ্ঞান ও প্রযুক্তিভিত্তিক খেলনা',
        'Baby Toys' => 'ছোট শিশুদের খেলনা',
        'Card Games' => 'কার্ড গেমস',
        'Toy Vehicles' => 'খেলনা গাড়ি',
        'Musical Toys' => 'সঙ্গীতভিত্তিক খেলনা',
        'Fitness Equipment' => 'ফিটনেস যন্ত্রপাতি',
        'Sportswear' => 'খেলাধুলার পোশাক',
        'Camping Gear' => 'ক্যাম্পিং সরঞ্জাম',
        'Cycling' => 'সাইকেল ও এক্সেসরিজ',
        'Team Sports' => 'দলীয় খেলাধুলার সামগ্রী',
        'Outdoor Accessories' => 'আউটডোর এক্সেসরিজ',
        'Running Gear' => 'রানিং ও দৌড়ের সরঞ্জাম',
        'Yoga Supplies' => 'যোগব্যায়াম সামগ্রী',
        'Hiking Equipment' => 'হাইকিং গিয়ার',
        'Fishing Gear' => 'মাছ ধরার সরঞ্জাম',
        'Water Sports' => 'জলক্রীড়া সামগ্রী',
        'Winter Sports' => 'শীতকালীন খেলাধুলার পণ্য',
        'Exercise Machines' => 'ব্যায়ামের মেশিন',
        'Sports Protection' => 'নিরাপত্তা সরঞ্জাম',
        'Travel Outdoor Gear' => 'ভ্রমণ সামগ্রী',
        'Fiction Books' => 'কল্পকাহিনী ও উপন্যাস',
        'Academic Books' => 'একাডেমিক বই',
        'Children Books' => 'ছোটদের বই',
        'Office Supplies' => 'অফিস সাপ্লাই',
        'Notebooks' => 'খাতা ও নোটবুক',
        'Art Supplies' => 'আর্ট ও ড্রয়িং সরঞ্জাম',
        'Religious Books' => 'ধর্মীয় বই',
        'Comics & Manga' => 'কমিকস ও মাঙ্গা',
        'Exam Preparation' => 'পরীক্ষার প্রস্তুতিমূলক বই',
        'Journals & Diaries' => 'জার্নাল ও ডায়েরি',
        'School Supplies' => 'স্কুল সামগ্রী',
        'Pens & Writing' => 'কলম ও লেখার সরঞ্জাম',
        'Craft Materials' => 'হস্তশিল্প ও ক্রাফট সামগ্রী',
        'Business Books' => 'ব্যবসা ও ক্যারিয়ার বই',
        'Reference Books' => 'রেফারেন্স বই',
        'Car Accessories' => 'গাড়ির এক্সেসরিজ',
        'Motorbike Accessories' => 'মোটরসাইকেল পার্টস ও এক্সেসরিজ',
        'Engine Oils' => 'ইঞ্জিন অয়েল ও লুব্রিকেন্ট',
        'Tyres & Wheels' => 'টায়ার ও চাকা',
        'Car Care' => 'গাড়ির যত্ন ও ক্লিনিং',
        'Tools & Equipment' => 'টুলস ও যন্ত্রপাতি',
        'Interior Accessories' => 'গাড়ির ভেতরের এক্সেসরিজ',
        'Exterior Accessories' => 'গাড়ির বাইরের পার্টস',
        'Helmets & Safety Gear' => 'হেলমেট ও সেফটি গিয়ার',
        'Battery & Chargers' => 'ব্যাটারি ও চার্জার',
        'GPS & Navigation' => 'জিপিএস ও নেভিগেশন',
        'Car Audio' => 'কার সাউন্ড সিস্টেম',
        'Emergency Kits' => 'জরুরি কিট',
        'Lubricants' => 'লুব্রিকেন্ট ও তেল',
        'Seat Covers' => 'সিট কভার',
        'Vitamins & Supplements' => 'ভিটামিন ও সাপ্লিমেন্ট',
        'Medical Supplies' => 'মেডিকেল সামগ্রী',
        'Wellness Devices' => 'স্বাস্থ্য পর্যবেক্ষণ ডিভাইস',
        'Personal Hygiene' => 'ব্যক্তিগত স্বাস্থ্যবিধি',
        'Sexual Wellness' => 'যৌন স্বাস্থ্য ও সুস্থতা',
        'Health Monitors' => 'হেলথ মনিটর ও প্রেসার মেশিন',
        'Herbal Supplements' => 'ভেষজ ও হারবাল সাপ্লিমেন্ট',
        'First Aid' => 'প্রাথমিক চিকিৎসা সামগ্রী',
        'Mobility Aids' => 'হাঁটাহাঁটির সহায়ক সামগ্রী',
        'Sleep Support' => 'ঘুমের সহায়ক সামগ্রী',
        'Protein Nutrition' => 'প্রোটিন ও পুষ্টি উপাদান',
        'Mental Wellness' => 'মানসিক প্রশান্তি সামগ্রী',
        'Oral Care' => 'দাঁতের যত্ন',
        'Sanitary Care' => 'স্যানিটারি ও হাইজিন কেয়ার',
        'Therapy Equipment' => 'থেরাপি যন্ত্রপাতি',
        'Necklaces' => 'গলার হার ও নেকলেস',
        'Earrings' => 'কানের দুল',
        'Rings' => 'আংটি',
        'Bracelets' => 'ব্রেসলেট',
        'Wallets' => 'মানিব্যাগ',
        'Anklets' => 'নূপুর ও পায়েল',
        'Brooches' => 'ব্রোচ ও পিন',
        'Hair Accessories' => 'চুলের এক্সেসরিজ',
        'Handbags' => 'হ্যান্ডব্যাগ',
        'Scarves' => 'স্কার্ফ ও ওড়না',
        'Keychains' => 'চাবির রিং',
        'Cufflinks' => 'কাফলিঙ্কস',
        'Luxury Accessories' => 'লাক্সারি এক্সেসরিজ',
        'Gift Sets' => 'গিফট সেট',
    ];

    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $categories = [
            'Electronics' => [
                'Mobile Phones',
                'Laptops',
                'Headphones',
                'Smart Watches',
                'Cameras',
                'Accessories',
                'Tablets',
                'Gaming Consoles',
                'Televisions',
                'Speakers',
                'Power Banks',
                'Computer Components',
                'Networking Devices',
                'Printers & Scanners',
                'Wearable Devices',
            ],
            'Fashion & Clothing' => [
                "Men's Wear",
                "Women's Wear",
                'Kids Fashion',
                'Footwear',
                'Bags',
                'Watches',
                'Ethnic Wear',
                'Winter Clothing',
                'Sports Fashion',
                'Innerwear',
                'Plus Size Fashion',
                'Travel Bags',
                'Jewelry Sets',
                'Sunglasses',
                'Belts & Wallets',
            ],
            'Beauty & Personal Care' => [
                'Skincare',
                'Makeup',
                'Hair Care',
                'Fragrances',
                'Bath & Body',
                'Personal Care Tools',
                'Nail Care',
                'Men Grooming',
                'Beauty Devices',
                'Face Masks',
                'Organic Beauty',
                'Sun Care',
                'Lip Care',
                'Body Lotions',
                'Salon Essentials',
            ],
            'Home & Living' => [
                'Furniture',
                'Home Decor',
                'Kitchen & Dining',
                'Bedding',
                'Lighting',
                'Storage & Organization',
                'Curtains & Blinds',
                'Bathroom Accessories',
                'Home Appliances',
                'Wall Art',
                'Cleaning Tools',
                'Flooring',
                'Garden Decor',
                'Cookware',
                'Tableware',
            ],
            'Grocery & Essentials' => [
                'Beverages',
                'Snacks',
                'Cooking Essentials',
                'Dairy & Eggs',
                'Cleaning Supplies',
                'Household Essentials',
                'Rice & Grains',
                'Spices & Seasonings',
                'Frozen Foods',
                'Fresh Produce',
                'Bakery Items',
                'Canned Foods',
                'Breakfast Foods',
                'Pet Supplies',
                'Laundry Care',
            ],
            'Toys & Games' => [
                'Educational Toys',
                'Action Figures',
                'Board Games',
                'Puzzles',
                'Remote Control Toys',
                'Outdoor Play',
                'Dolls & Playsets',
                'Building Blocks',
                'Pretend Play',
                'Ride On Toys',
                'STEM Toys',
                'Baby Toys',
                'Card Games',
                'Toy Vehicles',
                'Musical Toys',
            ],
            'Sports & Outdoors' => [
                'Fitness Equipment',
                'Sportswear',
                'Camping Gear',
                'Cycling',
                'Team Sports',
                'Outdoor Accessories',
                'Running Gear',
                'Yoga Supplies',
                'Hiking Equipment',
                'Fishing Gear',
                'Water Sports',
                'Winter Sports',
                'Exercise Machines',
                'Sports Protection',
                'Travel Outdoor Gear',
            ],
            'Books & Stationery' => [
                'Fiction Books',
                'Academic Books',
                'Children Books',
                'Office Supplies',
                'Notebooks',
                'Art Supplies',
                'Religious Books',
                'Comics & Manga',
                'Exam Preparation',
                'Journals & Diaries',
                'School Supplies',
                'Pens & Writing',
                'Craft Materials',
                'Business Books',
                'Reference Books',
            ],
            'Automotive' => [
                'Car Accessories',
                'Motorbike Accessories',
                'Engine Oils',
                'Tyres & Wheels',
                'Car Care',
                'Tools & Equipment',
                'Interior Accessories',
                'Exterior Accessories',
                'Helmets & Safety Gear',
                'Battery & Chargers',
                'GPS & Navigation',
                'Car Audio',
                'Emergency Kits',
                'Lubricants',
                'Seat Covers',
            ],
            'Health & Wellness' => [
                'Vitamins & Supplements',
                'Medical Supplies',
                'Wellness Devices',
                'Personal Hygiene',
                'Sexual Wellness',
                'Health Monitors',
                'Herbal Supplements',
                'First Aid',
                'Mobility Aids',
                'Sleep Support',
                'Protein Nutrition',
                'Mental Wellness',
                'Oral Care',
                'Sanitary Care',
                'Therapy Equipment',
            ],
            'Jewelry & Accessories' => [
                'Necklaces',
                'Earrings',
                'Rings',
                'Bracelets',
                'Wallets',
                'Sunglasses',
                'Anklets',
                'Brooches',
                'Hair Accessories',
                'Handbags',
                'Scarves',
                'Keychains',
                'Cufflinks',
                'Luxury Accessories',
                'Gift Sets',
            ]
        ];

        $shop = User::role('root')->whereHas('shop')->first()?->shop;

        $order = 1;

        foreach ($categories as $categoryName => $subCategoryNames) {
            $category = Category::updateOrCreate([
                'name' => $categoryName,
            ], [
                'name_ar' => $this->categoryArabicName($categoryName),
                'slug' => Str::slug($categoryName),
                'description' => $this->categoryDescription($categoryName),
                'description_ar' => $this->categoryDescriptionArabic($categoryName),
                'status' => true,
                'order_by' => $order,
            ]);

            $order++;

            if ($shop) {
                $shop->categories()->syncWithoutDetaching([$category->id]);
            }

            $subCategoryIds = [];

            foreach ($subCategoryNames as $subCategoryName) {
                $subCategory = SubCategory::updateOrCreate([
                    'shop_id' => $shop?->id,
                    'name' => $subCategoryName,
                ], [
                    'name_ar' => $this->subCategoryArabicName($subCategoryName),
                    'slug' => Str::slug($subCategoryName),
                    'short_description' => $this->subCategoryDescription($subCategoryName),
                    'short_description_ar' => $this->subCategoryDescriptionArabic($subCategoryName),
                    'is_active' => true,
                ]);

                $subCategoryIds[] = $subCategory->id;
            }

            $category->subCategories()->syncWithoutDetaching($subCategoryIds);
        }
    }

    private function categoryDescription(string $categoryName): string
    {
        return "Explore premium {$categoryName} products chosen for quality, value, and everyday convenience.";
    }

    private function categoryArabicName(string $categoryName): string
    {
        return self::CATEGORY_ARABIC[$categoryName] ?? $categoryName;
    }

    private function categoryDescriptionArabic(string $categoryName): string
    {
        return "উচ্চ মান, সঠিক মূল্য এবং প্রাত্যহিক স্বাচ্ছন্দ্যের জন্য আমাদের বাছাইকৃত {$this->categoryArabicName($categoryName)} পণ্যের সমাহার দেখুন।";
    }

    private function subCategoryDescription(string $subCategoryName): string
    {
        return "Browse {$subCategoryName} picks designed for reliable use, style, and smart shopping.";
    }

    private function subCategoryArabicName(string $subCategoryName): string
    {
        return self::SUBCATEGORY_ARABIC[$subCategoryName] ?? $subCategoryName;
    }

    private function subCategoryDescriptionArabic(string $subCategoryName): string
    {
        return "দৈনন্দিন ব্যবহার, আধুনিক ফ্যাশন ও স্মার্ট কেনাকাটার জন্য সেরা মানের {$this->subCategoryArabicName($subCategoryName)} সামগ্রী এক্সপ্লোর করুন।";
    }
}
