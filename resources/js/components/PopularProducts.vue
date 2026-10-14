<template>
    <div class="main-container home-section">

        <!-- Header -->
        <div v-if="!isLoading" class="section-header">
            <h2 class="section-title">{{ $t('Popular Products') }}</h2>

            <router-link to="/most-popular" class="section-view-all">
                {{ $t('View All') }}
                <ChevronRightIcon class="w-4 h-4" />
            </router-link>
        </div>
        <!-- loading -->
        <SkeletonLoader v-else class="w-48 sm:w-60 md:w-72 lg:w-96 h-8 rounded-lg mb-3 sm:mb-4" />

        <!-- Products -->
        <div class="mt-4 sm:mt-6 grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 xl:grid-cols-6 gap-2 sm:gap-3 md:gap-6 items-stretch">

            <div v-if="!isLoading" v-for="product in products" :key="product.id" class="w-full h-full">
                <ProductCard :product="product" class="h-full" />
            </div>

            <!-- loading -->
            <div v-else v-for="i in 6" :key="i" class="w-full h-full">
                <SkeletonLoader class="w-full h-[220px] sm:h-[330px]" />
            </div>
        </div>

    </div>
</template>

<script setup>
import { ChevronRightIcon } from '@heroicons/vue/20/solid';
import ProductCard from './ProductCard.vue';
import SkeletonLoader from './SkeletonLoader.vue';

const props = defineProps({
    products: Array,
    isLoading: Boolean
})

</script>
