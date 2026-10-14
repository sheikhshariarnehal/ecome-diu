<template>
    <section class="main-container mt-8 sm:mt-10 mb-10 sm:mb-12">
        <!-- Header -->
        <div class="flex items-center justify-between gap-3 mb-4 sm:mb-5">
            <h2 class="text-slate-800 dark:text-slate-100 text-xl sm:text-2xl font-normal sm:font-medium tracking-tight">
                {{ $t('Categories') }}
            </h2>

            <router-link
                to="/categories"
                class="inline-flex items-center gap-1 text-slate-500 hover:text-primary dark:text-slate-400 text-xs sm:text-sm font-medium transition-colors"
            >
                {{ $t('View All') }}
                <ChevronRightIcon class="w-4 h-4" />
            </router-link>
        </div>

        <!-- 2x8 Bordered Grid Container with theme border radius -->
        <div
            v-if="!isLoading"
            class="categories-grid-container rounded-xl overflow-hidden bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-sm"
            :dir="master.langDirection || 'ltr'"
        >
            <div class="categories-grid grid grid-cols-2 xs:grid-cols-3 sm:grid-cols-4 md:grid-cols-6 lg:grid-cols-8">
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
            class="categories-grid-container rounded-xl overflow-hidden bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-sm"
        >
            <div class="categories-grid grid grid-cols-2 xs:grid-cols-3 sm:grid-cols-4 md:grid-cols-6 lg:grid-cols-8">
                <div
                    v-for="i in 16"
                    :key="i"
                    class="category-cell p-3 sm:p-4 flex flex-col items-center justify-between min-h-[135px] sm:min-h-[150px] md:min-h-[160px]"
                >
                    <SkeletonLoader class="w-14 h-14 sm:w-16 sm:h-16 md:w-20 md:h-20 rounded-lg my-auto" />
                    <SkeletonLoader class="w-16 sm:w-20 h-3.5 sm:h-4 rounded mt-2" />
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

/* Remove end border on the last column per breakpoint */
@media (max-width: 374px) {
    .categories-grid :deep(.category-cell:nth-child(2n)),
    .categories-grid > .category-cell:nth-child(2n) {
        border-inline-end: none;
    }
    .categories-grid :deep(.category-cell:nth-child(n+15)),
    .categories-grid > .category-cell:nth-child(n+15) {
        border-bottom: none;
    }
}
@media (min-width: 375px) and (max-width: 639px) {
    .categories-grid :deep(.category-cell:nth-child(3n)),
    .categories-grid > .category-cell:nth-child(3n) {
        border-inline-end: none;
    }
    .categories-grid :deep(.category-cell:nth-child(n+16)),
    .categories-grid > .category-cell:nth-child(n+16) {
        border-bottom: none;
    }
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
