<?php

namespace Database\Seeders;

use App\Models\ThemeColor;
use Illuminate\Database\Seeder;

class ThemeColorSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $currentDefaultPrimary = ThemeColor::where('is_default', true)->value('primary');

        ThemeColor::truncate();

        $palettes = $this->getPalettes();

        $hasDefault = false;
        foreach ($palettes as &$palette) {
            if ($currentDefaultPrimary && strtolower($palette['primary']) === strtolower($currentDefaultPrimary)) {
                $palette['is_default'] = true;
                $hasDefault = true;
            } else {
                $palette['is_default'] = false;
            }
        }
        unset($palette);

        // Fallback to first palette if no active default was matched
        if (!$hasDefault && count($palettes) > 0) {
            $palettes[0]['is_default'] = true;
        }

        ThemeColor::insert($palettes);
    }

    /**
     * Curated e-commerce color palettes
     */
    private function getPalettes(): array
    {
        return [
            // 1. Rose Crimson (Original Default)
            [
                'primary' => '#EE456B',
                'secondary' => '#FEE5E8',
                'variant_50' => '#FFF1F3',
                'variant_100' => '#FEE5E8',
                'variant_200' => '#FCCFD6',
                'variant_300' => '#FAA7B5',
                'variant_400' => '#F7758F',
                'variant_500' => '#EE456B',
                'variant_600' => '#DD2C5C',
                'variant_700' => '#B91747',
                'variant_800' => '#9B1642',
                'variant_900' => '#84173E',
                'variant_950' => '#4A071D',
                'is_default' => true,
            ],
            // 2. Emerald Green (Eco, Organic, Fresh Health & Grocery)
            [
                'primary' => '#10b981',
                'secondary' => '#d1fae5',
                'variant_50' => '#ecfdf5',
                'variant_100' => '#d1fae5',
                'variant_200' => '#a7f3d0',
                'variant_300' => '#6ee7b7',
                'variant_400' => '#34d399',
                'variant_500' => '#10b981',
                'variant_600' => '#059669',
                'variant_700' => '#047857',
                'variant_800' => '#065f46',
                'variant_900' => '#064e3b',
                'variant_950' => '#022c22',
                'is_default' => false,
            ],
            // 3. Ocean Blue (Classic Trust, Tech & Modern Retail)
            [
                'primary' => '#2563eb',
                'secondary' => '#dbeafe',
                'variant_50' => '#eff6ff',
                'variant_100' => '#dbeafe',
                'variant_200' => '#bfdbfe',
                'variant_300' => '#93c5fd',
                'variant_400' => '#60a5fa',
                'variant_500' => '#2563eb',
                'variant_600' => '#1d4ed8',
                'variant_700' => '#1e40af',
                'variant_800' => '#1e3a8a',
                'variant_900' => '#172554',
                'variant_950' => '#0f172a',
                'is_default' => false,
            ],
            // 4. Sunset Orange (High Conversion Marketplace - Daraz/Amazon style)
            [
                'primary' => '#f97316',
                'secondary' => '#ffedd5',
                'variant_50' => '#fff7ed',
                'variant_100' => '#ffedd5',
                'variant_200' => '#fed7aa',
                'variant_300' => '#fdba74',
                'variant_400' => '#fb923c',
                'variant_500' => '#f97316',
                'variant_600' => '#ea580c',
                'variant_700' => '#c2410c',
                'variant_800' => '#9a3412',
                'variant_900' => '#7c2d12',
                'variant_950' => '#431407',
                'is_default' => false,
            ],
            // 5. Modern Teal (Cosmetics, Gadgets & Contemporary Boutique)
            [
                'primary' => '#0d9488',
                'secondary' => '#ccfbf1',
                'variant_50' => '#f0fdfa',
                'variant_100' => '#ccfbf1',
                'variant_200' => '#99f6e4',
                'variant_300' => '#5eead4',
                'variant_400' => '#2dd4bf',
                'variant_500' => '#0d9488',
                'variant_600' => '#0f766e',
                'variant_700' => '#115e59',
                'variant_800' => '#134e4a',
                'variant_900' => '#042f2e',
                'variant_950' => '#021a19',
                'is_default' => false,
            ],
            // 6. Royal Purple
            [
                'primary' => '#a855f7',
                'secondary' => '#f3e8ff',
                'variant_50' => '#faf5ff',
                'variant_100' => '#f3e8ff',
                'variant_200' => '#e9d5ff',
                'variant_300' => '#d8b4fe',
                'variant_400' => '#c084fc',
                'variant_500' => '#a855f7',
                'variant_600' => '#9333ea',
                'variant_700' => '#7e22ce',
                'variant_800' => '#6b21a8',
                'variant_900' => '#581c87',
                'variant_950' => '#3b0764',
                'is_default' => false,
            ],
            // 7. Electric Violet
            [
                'primary' => '#8b5cf6',
                'secondary' => '#ede9fe',
                'variant_50' => '#f5f3ff',
                'variant_100' => '#ede9fe',
                'variant_200' => '#ddd6fe',
                'variant_300' => '#c4b5fd',
                'variant_400' => '#a78bfa',
                'variant_500' => '#8b5cf6',
                'variant_600' => '#7c3aed',
                'variant_700' => '#6d28d9',
                'variant_800' => '#5b21b6',
                'variant_900' => '#4c1d95',
                'variant_950' => '#2e1065',
                'is_default' => false,
            ],
            // 8. Midnight Slate (Luxury, Premium Fashion & Minimalist)
            [
                'primary' => '#0f172a',
                'secondary' => '#f1f5f9',
                'variant_50' => '#f8fafc',
                'variant_100' => '#f1f5f9',
                'variant_200' => '#e2e8f0',
                'variant_300' => '#cbd5e1',
                'variant_400' => '#94a3b8',
                'variant_500' => '#64748b',
                'variant_600' => '#475569',
                'variant_700' => '#334155',
                'variant_800' => '#1e293b',
                'variant_900' => '#0f172a',
                'variant_950' => '#020617',
                'is_default' => false,
            ],
        ];
    }
}
