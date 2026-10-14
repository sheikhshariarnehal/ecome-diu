<template>
    <section class="main-container mt-8 sm:mt-10 mb-10 sm:mb-12">
        <!-- Header -->
        <div class="section-header">
            <h2 class="section-title">
                {{ $t('Categories') }}
            </h2>

            <router-link
                to="/categories"
                class="section-view-all"
            >
                {{ $t('View All') }}
                <ChevronRightIcon class="w-4 h-4" />
            </router-link>
        </div>

        <!-- Categories container: Full-width 2-row scrollable carousel on mobile (< sm), grid on sm and up -->
        <div
            v-if="!isLoading"
            class="categories-wrapper sm:rounded-xl sm:overflow-hidden sm:bg-white sm:dark:bg-slate-900 sm:border sm:border-slate-200 sm:dark:border-slate-800 sm:shadow-sm"
            :dir="master.langDirection || 'ltr'"
        >
            <!-- Mobile View: Full-width edge-to-edge 2-row swipeable carousel matching screenshot -->
            <div class="sm:hidden -mx-4 px-4 overflow-x-auto no-scrollbar scroll-smooth py-1">
                <div class="grid grid-rows-2 grid-flow-col gap-x-3.5 gap-y-3.5 auto-cols-[78px] w-max">
                    <router-link
                        v-for="category in categories"
                        :key="category.id"
                        :to="{ name: 'products', query: { category_slug: category?.slug } }"
                        class="flex flex-col items-center text-center group active:scale-95 transition-transform w-[78px]"
                    >
                        <!-- Rounded Tile with image covering tile -->
                        <div class="w-[78px] h-[78px] rounded-[18px] bg-[#f2f3f5] dark:bg-slate-800 overflow-hidden flex items-center justify-center p-0 shadow-sm transition-all group-hover:opacity-90">
                            <img
                                :src="category?.thumbnail || category?.icon"
                                :alt="category?.name"
                                class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105"
                                loading="lazy"
                            />
                        </div>
                        <!-- Label below tile -->
                        <span class="mt-1.5 text-[12px] font-normal text-slate-800 dark:text-slate-200 line-clamp-2 leading-[1.25] text-center w-full px-0.5">
                            {{ category?.name }}
                        </span>
                    </router-link>
                </div>
            </div>

            <!-- Tablet / Desktop View: Classic clean grid -->
            <div class="hidden sm:grid categories-grid sm:grid-cols-4 md:grid-cols-6 lg:grid-cols-8">
                <CategoryCard
                    v-for="category in categories"
                    :key="category.id"
                    :category="category"
                />
            </div>
        </div>

        <!-- Skeleton Loading Grid -->
        <div
            v-else
            class="categories-wrapper sm:rounded-xl sm:overflow-hidden sm:bg-white sm:dark:bg-slate-900 sm:border sm:border-slate-200 sm:dark:border-slate-800 sm:shadow-sm"
        >
            <!-- Mobile Skeleton -->
            <div class="sm:hidden -mx-4 px-4 overflow-x-auto no-scrollbar py-1">
                <div class="grid grid-rows-2 grid-flow-col gap-x-3.5 gap-y-3.5 auto-cols-[78px] w-max">
                    <div
                        v-for="i in 16"
                        :key="`mob-skel-${i}`"
                        class="flex flex-col items-center text-center w-[78px]"
                    >
                        <div class="w-[78px] h-[78px] rounded-[18px] bg-[#f2f3f5] dark:bg-slate-800 p-0 flex items-center justify-center overflow-hidden">
                            <SkeletonLoader class="w-full h-full rounded-[18px]" />
                        </div>
                        <SkeletonLoader class="w-14 h-3 rounded mt-1.5" />
                    </div>
                </div>
            </div>

            <!-- Desktop Skeleton -->
            <div class="hidden sm:grid categories-grid sm:grid-cols-4 md:grid-cols-6 lg:grid-cols-8">
                <div
                    v-for="i in 16"
                    :key="i"
                    class="category-cell p-3 sm:p-4 flex flex-col items-center justify-between min-h-[150px] md:min-h-[160px]"
                >
                    <SkeletonLoader class="w-16 sm:h-16 md:w-20 md:h-20 rounded-lg my-auto" />
                    <SkeletonLoader class="w-20 h-4 rounded mt-2" />
                </div>
            </div>
        </div>
    </section>
</template>

<script setup>
import { ChevronRightIcon } from '@heroicons/vue/20/solid';
import CategoryCard from './CategoryCard.vue';
import SkeletonLoader from './SkeletonLoader.vue';
import { useMaster } from '../stores/MasterStore';

const master = useMaster();

defineProps({
    categories: {
        type: Array,
        default: () => []
    },
    isLoading: {
        type: Boolean,
        default: true
    }
});
</script>

<style lang="scss" scoped>
/* Hide scrollbar for Chrome, Safari and Opera */
.no-scrollbar::-webkit-scrollbar {
    display: none;
}
/* Hide scrollbar for IE, Edge and Firefox */
.no-scrollbar {
    -ms-overflow-style: none;  /* IE and Edge */
    scrollbar-width: none;  /* Firefox */
}

.categories-grid :deep(.category-cell),
.categories-grid > .category-cell {
    border-inline-end: 1px solid #e2e8f0;
    border-bottom: 1px solid #e2e8f0;
}

:global(.dark) .categories-grid :deep(.category-cell),
:global(.dark) .categories-grid > .category-cell {
    border-inline-end-color: #1e293b;
    border-bottom-color: #1e293b;
}

@media (min-width: 640px) and (max-width: 767px) {
    .categories-grid :deep(.category-cell:nth-child(4n)),
    .categories-grid > .category-cell:nth-child(4n) {
        border-inline-end: none;
    }
    .categories-grid :deep(.category-cell:nth-child(n+13)),
    .categories-grid > .category-cell:nth-child(n+13) {
        border-bottom: none;
    }
}
@media (min-width: 768px) and (max-width: 1023px) {
    .categories-grid :deep(.category-cell:nth-child(6n)),
    .categories-grid > .category-cell:nth-child(6n) {
        border-inline-end: none;
    }
    .categories-grid :deep(.category-cell:nth-child(n+13)),
    .categories-grid > .category-cell:nth-child(n+13) {
        border-bottom: none;
    }
}
@media (min-width: 1024px) {
    .categories-grid :deep(.category-cell:nth-child(8n)),
    .categories-grid > .category-cell:nth-child(8n) {
        border-inline-end: none;
    }
    .categories-grid :deep(.category-cell:nth-child(n+9)),
    .categories-grid > .category-cell:nth-child(n+9) {
        border-bottom: none;
    }
}
</style>
