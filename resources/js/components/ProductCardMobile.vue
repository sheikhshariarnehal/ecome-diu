<template>
    <router-link
        :to="productLink"
        class="group relative flex flex-col justify-between w-full h-full bg-white dark:bg-slate-800 rounded-md overflow-hidden border border-slate-100 dark:border-slate-700 shadow-sm active:scale-[0.99] transition-transform duration-150 block cursor-pointer"
        :class="available ? 'hover:border-primary/50 active:border-primary/60' : 'opacity-70'"
    >
        <!-- Thumbnail Container (Daraz 1:1 Aspect Ratio without Heart Button) -->
        <div class="relative w-full aspect-square bg-slate-50 dark:bg-slate-900 overflow-hidden">
            <img
                :src="props.product?.thumbnail"
                :alt="props.product?.name"
                class="w-full h-full object-contain p-2 group-hover:scale-105 transition-transform duration-300"
                loading="lazy"
            />

            <!-- Digital Product / Quick Access Badge -->
            <span
                v-if="props.product?.is_digital"
                class="absolute bottom-1.5 left-1.5 inline-flex items-center gap-1 rounded bg-gradient-to-r from-emerald-600 to-teal-700 px-1.5 py-0.5 text-[10px] font-bold text-white shadow-sm"
            >
                <ArrowDownTrayIcon class="w-2.5 h-2.5" />
                {{ $t('Digital') }}
            </span>

            <!-- Out of Stock Overlay -->
            <div
                v-if="!available"
                class="absolute inset-0 bg-black/40 backdrop-blur-[1px] flex items-center justify-center"
            >
                <span class="bg-black/75 text-white text-[11px] font-semibold px-2 py-0.5 rounded">
                    {{ $t('Stock Out') }}
                </span>
            </div>
        </div>

        <!-- Content Area: Flex-1 with Space-Between for Perfect Alignment -->
        <div class="p-2 flex flex-col flex-1 justify-between gap-1">
            <!-- Dynamic Height Title (Clamped to max 2 lines, no prefix badge) -->
            <div class="text-[12px] leading-[17px] text-slate-800 dark:text-slate-100 font-normal line-clamp-2">
                {{ props.product?.name }}
            </div>

            <!-- Price and Social Proof Section (Pinned to Bottom) -->
            <div class="mt-auto flex flex-col gap-0.5 pt-1">
                <!-- Current Price + Strikethrough + Discount % -->
                <div class="flex items-baseline gap-1.5 flex-wrap">
                    <span class="text-primary text-[15px] font-bold leading-tight">
                        {{ masterStore.showCurrency(displayPrice) }}
                    </span>
                    <!-- Strikethrough Original Price -->
                    <span
                        v-if="hasDiscount"
                        class="text-slate-400 text-[11px] line-through leading-tight"
                    >
                        {{ masterStore.showCurrency(props.product?.price) }}
                    </span>
                    <!-- Discount Percentage Badge next to Price -->
                    <span
                        v-if="discountPercentageText"
                        class="text-primary text-[11px] font-semibold leading-tight"
                    >
                        {{ discountPercentageText }}
                    </span>
                </div>

                <!-- Rating and Reviews / Sold Count -->
                <div class="flex items-center gap-1 text-[11px] text-slate-500 dark:text-slate-400 pt-0.5 whitespace-nowrap overflow-hidden">
                    <StarIcon class="w-3 h-3 text-amber-400 shrink-0" />
                    <span class="font-medium text-slate-700 dark:text-slate-200 text-[11px]">
                        {{ productRating }}
                    </span>
                    <span v-if="reviewCount > 0" class="text-slate-400 text-[10px]">
                        ({{ reviewCount }})
                    </span>
                    <span v-if="totalSold > 0" class="text-slate-300 dark:text-slate-600">&middot;</span>
                    <span v-if="totalSold > 0" class="text-slate-400 text-[10px]">
                        {{ totalSold }} {{ $t('Sold') }}
                    </span>
                </div>
            </div>
        </div>
    </router-link>
</template>

<script setup>
import { computed } from 'vue';
import { ArrowDownTrayIcon } from '@heroicons/vue/24/outline';
import { StarIcon } from '@heroicons/vue/24/solid';
import { useMaster } from '../stores/MasterStore';

const masterStore = useMaster();

const props = defineProps({
    product: {
        type: Object,
        required: true,
    },
});

const isPreOrder = computed(() => Boolean(masterStore.preOrder && props.product?.is_preorder));
const available = computed(() => (props.product?.quantity > 0 || isPreOrder.value));

const productLink = computed(() => {
    if (props.product?.slug) {
        return { name: 'productDetails', params: { slug: props.product.slug } };
    }
    return '#';
});

const hasDiscount = computed(() => {
    return Number(props.product?.discount_price) > 0 && Number(props.product?.discount_price) < Number(props.product?.price);
});

const displayPrice = computed(() => {
    return hasDiscount.value ? props.product.discount_price : props.product?.price;
});

const discountPercentageText = computed(() => {
    if (props.product?.discount_percentage > 0) {
        return `-${Math.round(props.product.discount_percentage)}%`;
    }
    return '';
});

const productRating = computed(() => {
    const r = Number(props.product?.rating || 0);
    return r > 0 ? r.toFixed(1) : '5.0';
});

const reviewCount = computed(() => Number(props.product?.total_reviews || 0));
const totalSold = computed(() => Number(props.product?.total_sold || 0));
</script>
