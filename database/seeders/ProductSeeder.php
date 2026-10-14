<?php

namespace Database\Seeders;

use App\Models\Media;
use App\Models\Product;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        $shop = User::role('root')->whereHas('shop')->first()?->shop;

        $colors = $shop->colors;
        $sizes = $shop->sizes;
        $categories = $shop->categories;
        $units = $shop->units;

        foreach ($categories as $category) {
            $subCategories = $category->subCategories()->inRandomOrder()->get();
            $categoryProductTarget = rand(10, 12);
            $categoryProductCount = 0;

            foreach ($subCategories as $subCategory) {
                if ($categoryProductCount >= $categoryProductTarget) {
                    break;
                }

                $subCategoryProductCount = rand(4, 5);

                for ($j = 1; $j <= $subCategoryProductCount; $j++) {
                    $productName = fake()->unique()->words(rand(2, 4), true);

                    $product = Product::factory()->create([
                        'name' => Str::title($productName),
                        'name_ar' => 'ডেমো পণ্য',
                        'slug' => Str::slug($productName),
                        'short_description_ar' => 'পণ্যের সংক্ষিপ্ত বিবরণ ও মূল বৈশিষ্ট্যসমূহ দ্রুত জানার জন্য।',
                        'description_ar' => 'এই পণ্যটি উচ্চ গুণগত মানসম্পন্ন এবং প্রতিদিনের ব্যবহারের জন্য অত্যন্ত নির্ভরযোগ্য। চমৎকার স্থায়িত্ব এবং দীর্ঘস্থায়ী পারফরম্যান্স নিশ্চিত করে।',
                        'unit_id' => $units->random()?->id,
                    ]);

                    // for ($k = 0; $k < 4; $k++) {
                    //     $media = Media::factory()->create();
                    //     $product->medias()->attach($media);
                    // }

                    $product->colors()->attach($colors->random(3));
                    $product->sizes()->attach($sizes->random(4));
                    $product->categories()->attach($category->id);
                    $product->subcategories()->attach($subCategory->id);
                }

                $categoryProductCount += $subCategoryProductCount;
            }
        }
    }
}
