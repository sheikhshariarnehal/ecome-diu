<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class AddSixteenCategoriesSeeder extends Seeder
{
    public function run(): void
    {
        $rootShop = generaleSetting('rootShop');
        $rootProduct = Product::where('shop_id', $rootShop?->id)->where('is_active', true)->first() ?? Product::where('is_active', true)->first();

        $newCats = [
            ['name' => 'Footwear & Shoes', 'icon' => 'files/1/Items/Footwear.png'],
            ['name' => 'Watches & Accessories', 'icon' => 'files/1/Items/Watches.png'],
            ['name' => 'Kitchen & Dining', 'icon' => 'files/1/Items/Blender.png'],
            ['name' => 'Pet Supplies', 'icon' => 'files/1/pet/Magic-CoCo-Coconut-Cat.png'],
            ['name' => 'Bags & Luggage', 'icon' => 'files/1/Items/Bags.png'],
        ];

        foreach ($newCats as $index => $item) {
            $cat = Category::updateOrCreate(['name' => $item['name']], [
                'name_ar' => $item['name'],
                'slug' => Str::slug($item['name']),
                'status' => 1,
                'order_by' => 12 + $index,
                'icon' => $item['icon'],
                'category_thumbnail' => $item['icon'],
            ]);

            if ($rootShop) {
                $rootShop->categories()->syncWithoutDetaching([$cat->id]);
                $cat->shops()->syncWithoutDetaching([$rootShop->id]);
            }

            if ($rootProduct) {
                $cat->products()->syncWithoutDetaching([$rootProduct->id]);
            }
        }
    }
}
