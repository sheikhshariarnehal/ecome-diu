<?php

namespace Database\Seeders;

use App\Models\Currency;
use Illuminate\Database\Seeder;

class CurrencySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Currency::query()->delete();

        $currencies = [
            [
                'name' => 'BDT',
                'symbol' => '৳',
                'rate' => 1,
                'is_active' => true,
                'is_default' => true,
            ],
            [
                'name' => 'USD',
                'symbol' => '$',
                'rate' => 0.0083,
                'is_active' => true,
                'is_default' => false,
            ],
        ];

        foreach ($currencies as $currency) {
            $exists = Currency::where('name', $currency['name'])->first();
            if (!$exists) {
                Currency::create($currency);
            }
        }
    }
}
