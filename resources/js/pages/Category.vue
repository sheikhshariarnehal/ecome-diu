<template>
    <div class="main-container pt-6 pb-12">
        <!-- Breadcrumb navigation -->
        <nav class="flex items-center gap-1.5 pb-4 text-sm font-medium text-slate-500 dark:text-slate-400" aria-label="Breadcrumb">
            <router-link to="/" class="shrink-0 flex items-center gap-1.5 hover:text-primary transition-colors">
                <HomeIcon class="w-4 h-4" />
                <span>{{ $t("Home") }}</span>
            </router-link>
            <span class="text-slate-300 dark:text-slate-600 select-none">/</span>
            <span class="text-slate-900 dark:text-slate-100 font-semibold truncate">{{ $t("All Categories") }}</span>
        </nav>

        <!-- Page Heading & Hierarchy -->
        <header class="flex flex-col sm:flex-row sm:items-end sm:justify-between gap-3 pb-4 border-b border-slate-100 dark:border-slate-800">
            <div>
                <div class="flex items-center gap-3 flex-wrap">
                    <h1 class="text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white leading-tight">
                        {{ $t('All Categories') }}
                    </h1>
                    <span v-if="!isLoading && categories.length"
                        class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 tabular-nums">
                        {{ categories.length }} {{ $t('Categories') }}
                    </span>
                </div>
                <p class="mt-1.5 text-sm sm:text-base text-slate-500 dark:text-slate-400 max-w-2xl leading-relaxed">
                    {{ $t('Explore our curated product categories, collections, and departments.') }}
                </p>
            </div>
        </header>

        <!-- Skeleton Loading State -->
        <div v-if="isLoading" class="mt-6 grid grid-cols-1 md:grid-cols-2 2xl:grid-cols-3 gap-4 lg:gap-6 items-start">
            <div v-for="i in 6" :key="`skeleton-category-${i}`"
                class="rounded-2xl bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700 p-5 space-y-4">
                <div class="flex items-center gap-4">
                    <SkeletonLoader class="w-14 h-14 rounded-full shrink-0" />
                    <div class="space-y-2 flex-1">
                        <SkeletonLoader class="h-5 w-3/5 rounded-md" />
                        <SkeletonLoader class="h-3.5 w-2/5 rounded-md" />
                    </div>
                </div>
                <div class="grid grid-cols-1 xs:grid-cols-2 gap-3 pt-2">
                    <SkeletonLoader v-for="j in 4" :key="`skeleton-sub-${j}`" class="h-12 rounded-xl" />
                </div>
            </div>
        </div>

        <!-- Categories with subcategories -->
        <div v-else-if="categories.length > 0"
            class="mt-6 grid grid-cols-1 md:grid-cols-2 2xl:grid-cols-3 gap-4 lg:gap-6 items-start">
            <article v-for="category in categories" :key="category.id"
                class="category-grid-card rounded-2xl bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700 overflow-hidden h-full">

                <!-- Category header -->
                <div class="flex items-start justify-between gap-4 p-4 sm:p-5 border-b border-slate-100 dark:border-slate-700">
                    <router-link :to="{ name: 'products', query: { category_slug: category.slug } }"
                        class="flex items-center gap-3.5 min-w-0 group flex-1">
                        <div
                            class="category-card-circle relative flex items-center justify-center w-14 h-14 sm:w-16 sm:h-16 rounded-full overflow-hidden shrink-0">
                            <img :src="category.icon || category.thumbnail" :alt="category.name"
                                class="w-8 h-8 sm:w-9 sm:h-9 object-contain" loading="lazy" />
                        </div>
                        <div class="min-w-0">
                            <h2
                                class="text-base sm:text-lg font-semibold text-slate-800 dark:text-slate-100 group-hover:text-primary transition-colors tracking-tight leading-snug line-clamp-1">
                                {{ category.name }}
                            </h2>
                            <p class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-1 line-clamp-2 leading-relaxed">
                                {{ category.description
                                    ? category.description
                                    : `${category.sub_categories?.length || 0} ${$t('subcategories available')}` }}
                            </p>
                        </div>
                    </router-link>

                    <router-link :to="{ name: 'products', query: { category_slug: category.slug } }"
                        class="inline-flex items-center gap-1 text-xs sm:text-sm font-semibold text-primary hover:text-primary-700 dark:hover:text-primary-400 transition-colors shrink-0 py-1 px-2 rounded-lg hover:bg-primary-50 dark:hover:bg-slate-700/50">
                        <span>{{ $t('View All') }}</span>
                        <ChevronRightIcon class="w-4 h-4 transition-transform group-hover:translate-x-0.5" />
                    </router-link>
                </div>

                <!-- Subcategories -->
                <div v-if="category.sub_categories?.length"
                    class="p-4 sm:p-5 grid grid-cols-1 xs:grid-cols-2 gap-3">
                    <router-link v-for="subcategory in category.sub_categories" :key="subcategory.id"
                        :to="{ name: 'products', query: { category_slug: category.slug, sub_category_slug: subcategory.slug } }"
                        class="group p-3 rounded-xl border border-slate-100 dark:border-slate-700 hover:border-primary hover:bg-primary-50/40 dark:hover:bg-slate-700/40 transition-all duration-200 flex items-center gap-3">
                        <img :src="subcategory.thumbnail" :alt="subcategory.name"
                            class="w-10 h-10 rounded-lg object-cover border border-slate-100 dark:border-slate-700 bg-white dark:bg-slate-800 shrink-0"
                            loading="lazy" />
                        <span class="min-w-0 text-sm font-medium text-slate-700 dark:text-slate-200 group-hover:text-primary dark:group-hover:text-primary-400 truncate leading-snug transition-colors">
                            {{ subcategory.name }}
                        </span>
                    </router-link>
                </div>

                <div v-else class="p-4 sm:p-5 text-xs sm:text-sm text-slate-400 dark:text-slate-500 italic">
                    {{ $t('No subcategories found for this category.') }}
                </div>
            </article>
        </div>

        <!-- Empty state -->
        <div v-else class="mt-12 py-16 px-4 text-center rounded-2xl bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700">
            <div class="inline-flex items-center justify-center w-14 h-14 rounded-full bg-slate-100 dark:bg-slate-700/60 text-slate-400 mb-4">
                <Squares2X2Icon class="w-7 h-7" />
            </div>
            <h3 class="text-lg font-semibold text-slate-900 dark:text-white tracking-tight">
                {{ $t('No Categories Found') }}
            </h3>
            <p class="mt-1 text-sm text-slate-500 dark:text-slate-400 max-w-sm mx-auto leading-relaxed">
                {{ $t('We could not find any active product categories at the moment. Please check back later.') }}
            </p>
        </div>
    </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { ChevronRightIcon, HomeIcon, Squares2X2Icon } from '@heroicons/vue/24/outline';
import SkeletonLoader from '../components/SkeletonLoader.vue';

const categories = ref([]);
const isLoading = ref(true);

onMounted(() => {
    fetchCategories();
    window.scrollTo(0, 0);
});

const fetchCategories = async () => {
    isLoading.value = true;
    try {
        const response = await axios.get('/categories');
        categories.value = response.data.data.categories || [];
    } catch (error) {
        console.error('Failed to fetch categories:', error);
    } finally {
        isLoading.value = false;
    }
};
</script>

<style scoped>
.category-grid-card {
    box-shadow: 0 4px 20px -2px rgba(15, 23, 42, 0.05);
    transition: transform 0.2s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.2s ease, border-color 0.2s ease;
}

.category-grid-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 12px 28px -4px rgba(15, 23, 42, 0.08);
    border-color: rgba(251, 146, 60, 0.2);
}

.category-card-circle {
    background:
        radial-gradient(circle at top, rgba(255, 255, 255, 0.96), rgba(255, 255, 255, 0.65) 45%, rgba(248, 250, 252, 0.95) 100%),
        linear-gradient(135deg, #eef2ff 0%, #fff1f2 48%, #fef3c7 100%);
    box-shadow: 0 6px 18px rgba(148, 163, 184, 0.16);
}
</style>

