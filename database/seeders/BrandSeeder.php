<?php

namespace Database\Seeders;

use App\Models\Brand;
use App\Models\Media;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class BrandSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $brands = [
            ['name' => 'Nike', 'name_ar' => 'নাইকি'],
            ['name' => 'Adidas', 'name_ar' => 'অ্যাডিডাস'],
            ['name' => 'Apple', 'name_ar' => 'অ্যাপল'],
            ['name' => 'Samsung', 'name_ar' => 'স্যামসাং'],
            ['name' => 'Sony', 'name_ar' => 'সনি'],
            ['name' => 'HP', 'name_ar' => 'এইচপি'],
            ['name' => 'Dell', 'name_ar' => 'ডেল'],
            ['name' => 'Lenovo', 'name_ar' => 'লেনোভো'],
            ['name' => 'Canon', 'name_ar' => 'ক্যানন'],
            ['name' => 'LG', 'name_ar' => 'এলজি'],
            ['name' => 'Microsoft', 'name_ar' => 'মাইক্রোসফট'],
            ['name' => 'Puma', 'name_ar' => 'পুমা'],
            ['name' => 'H&M', 'name_ar' => 'এইচ অ্যান্ড এম'],
            ['name' => 'Zara', 'name_ar' => 'জারা'],
            ['name' => 'Gucci', 'name_ar' => 'গুচি'],
            ['name' => 'Toyota', 'name_ar' => 'টয়োটা'],
            ['name' => 'Honda', 'name_ar' => 'হোন্ডা'],
            ['name' => 'BMW', 'name_ar' => 'বিএমডব্লিউ'],
            ['name' => 'Mercedes-Benz', 'name_ar' => 'মার্সিডিজ-বেঞ্জ'],
        ];

        $shop = User::role('root')->whereHas('shop')->first()?->shop;

        foreach ($brands as $brand) {
            Brand::create([
                'name' => $brand['name'],
                'name_ar' => $brand['name_ar'],
                'slug' => Str::slug($brand['name']),
                'shop_id' => $shop->id,
                'media_id' => Media::factory()->create()->id,
                'is_default' => true,
            ]);
        }
    }
}
