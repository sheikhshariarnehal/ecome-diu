<template>
    <div v-if="!isLoading" class="main-container bg-white dark:bg-slate-900 mt-3" :dir="master.langDirection || 'ltr'">
        <div class="grid grid-cols-1 xl:grid-cols-[280px_minmax(0,1fr)] gap-5 xl:gap-6 items-start">
            <CategorySidebar class="hidden xl:flex xl:row-span-2 h-full" :categories="sidebarCategories" />

            <div class="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_260px] gap-5">
                <div class="min-w-0 rounded-[14px] overflow-hidden bg-white dark:bg-slate-800">
                    <swiper
                        :navigation="false"
                        :pagination="{ clickable: true }"
                        :slides-per-view="1"
                        :space-between="20"
                        :modules="modules"
                        class="mySwiper"
                        :loop="false"
                        :autoplay="{
                            delay: 4000,
                            disableOnInteraction: false
                        }">
                        <swiper-slide v-for="banner in banners" :key="banner.id">
                            <a
                                v-if="banner.url && isExternalUrl(banner.url)"
                                :href="banner.url"
                                target="_blank"
                                rel="noopener noreferrer">
                                <img :src="banner.thumbnail" loading="lazy" class="w-full h-[200px] sm:h-[280px] md:h-[360px] lg:h-[420px] xl:h-[460px] object-cover" />
                            </a>
                            <router-link v-else-if="banner.url" :to="banner.url">
                                <img :src="banner.thumbnail" loading="lazy" class="w-full h-[200px] sm:h-[280px] md:h-[360px] lg:h-[420px] xl:h-[460px] object-cover" />
                            </router-link>
                            <img
                                v-else
                                :src="banner.thumbnail"
                                loading="lazy"
                                class="w-full h-[200px] sm:h-[280px] md:h-[360px] lg:h-[420px] xl:h-[460px] object-cover" />
                        </swiper-slide>
                    </swiper>
                </div>

                <div class="hidden lg:grid sm:grid-cols-2 lg:grid-cols-1 gap-5 overflow-hidden">
                    <div
                        v-for="ad in ads"
                        :key="ad.id"
                        class="rounded-[12px] overflow-hidden bg-white dark:bg-slate-800">
                        <img :src="ad.thumbnail" loading="lazy" class="w-full h-[180px] lg:h-full object-cover aspect-[4/3]" />
                    </div>
                </div>
            </div>

            <!-- Support & Trust Strip (Desktop only: hidden on mobile) -->
            <div v-if="supportItems && supportItems.length"
                class="support-strip hidden lg:grid grid-cols-5 items-center col-span-1 rounded-[14px] bg-white dark:bg-slate-800 p-2 sm:p-2.5 xl:px-5 xl:py-2 shadow-[0_8px_24px_rgba(15,23,42,0.06)] border border-slate-100 dark:border-slate-700/60">
                <div
                    v-for="item in supportItems"
                    :key="item.id"
                    class="support-strip__item flex items-center gap-2.5 xl:gap-3 px-2 xl:px-2.5 2xl:px-3 py-2.5">
                    <div
                        class="flex h-10 w-10 xl:h-11 xl:w-11 shrink-0 items-center justify-center rounded-full bg-gradient-to-br from-primary/10 via-white dark:via-slate-700 to-primary/5 ring-1 ring-slate-100 dark:ring-slate-600 shadow-sm">
                        <img :src="item.icon" class="w-5 h-5 shrink-0 object-contain" loading="lazy" :alt="item.title || 'icon'" />
                    </div>
                    <div class="min-w-0 flex-1">
                        <div class="text-[13px] sm:text-[13.5px] xl:text-[14px] font-semibold text-slate-900 dark:text-white leading-tight break-words">
                            {{ item.title }}
                        </div>
                        <div class="text-[11px] xl:text-xs text-slate-500 dark:text-slate-400 mt-0.5 leading-snug break-words">
                            {{ item.description }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div v-else class="main-container mt-3">
        <div class="grid grid-cols-1 xl:grid-cols-[280px_minmax(0,1fr)] gap-5 xl:gap-6">
            <div class="hidden xl:block h-full">
                <SkeletonLoader class="w-full h-[540px] rounded-[24px]" />
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_260px] gap-5">
                <div class="w-full h-[200px] sm:h-[280px] md:h-[360px] lg:h-[420px] xl:h-[460px] rounded-[24px] overflow-hidden">
                    <SkeletonLoader class="w-full h-full rounded-[24px]" />
                </div>
                <div class="hidden lg:grid sm:grid-cols-2 lg:grid-cols-1 gap-5">
                    <div v-for="i in 2" :key="i" class="w-full h-[180px] rounded-[24px] overflow-hidden">
                        <SkeletonLoader class="w-full h-full rounded-[24px]" />
                    </div>
                </div>
            </div>

            <!-- Desktop skeleton only -->
            <div class="hidden lg:grid grid-cols-5 items-center col-span-1 rounded-[14px] bg-white dark:bg-slate-800 p-2 sm:p-2.5 xl:px-5 xl:py-2 shadow-[0_8px_24px_rgba(15,23,42,0.06)] border border-slate-100 dark:border-slate-700/60">
                <div v-for="i in 5" :key="`support-skel-d-${i}`" class="flex items-center gap-3 px-2 xl:px-4 py-2.5">
                    <SkeletonLoader class="w-12 h-12 rounded-full shrink-0" />
                    <div class="space-y-1.5 flex-1">
                        <SkeletonLoader class="h-4 w-3/4 rounded" />
                        <SkeletonLoader class="h-3 w-1/2 rounded" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { Swiper, SwiperSlide } from 'swiper/vue';
import { Navigation, Pagination, A11y, Autoplay } from 'swiper/modules';
import { computed } from 'vue';
import { useMaster } from '../stores/MasterStore';
import CategorySidebar from './CategorySidebar.vue';
const master = useMaster();
import SkeletonLoader from './SkeletonLoader.vue';

// Import Swiper styles
import 'swiper/css';

import 'swiper/css/navigation';
import 'swiper/css/pagination';

const modules = [
    Navigation, Pagination, A11y, Autoplay
];

const sidebarCategories = computed(() => master.categories.slice(0, 12));

const props = defineProps({
    banners: Array,
    ads: Array,
    supportItems: {
        type: Array,
        default: () => []
    },
    isLoading: {
        type: Boolean,
        default: true
    }
})

const isExternalUrl = (url) => /^https?:\/\//i.test(url);

</script>

<style>
.mySwiper .swiper-button-prev,
.mySwiper .swiper-button-next {
    position: absolute;
    width: 28px;
    height: 28px;
    background-color: #fff;
    color: #475569 !important;
    border-radius: 8px !important;
    margin-top: auto;
}

.mySwiper .swiper-button-next {
    left: auto;
    right: 18px;
    bottom: 18px;
}

.mySwiper .swiper-button-prev {
    left: auto;
    right: 54px;
    bottom: 18px;
}

.mySwiper .swiper-button-prev:after,
.mySwiper .swiper-button-next:after {
    font-size: 16px !important;
}

.mySwiper .swiper-pagination-bullet-active {
    @apply bg-primary w-6 h-2 rounded;
}

.support-strip__item {
    position: relative;
}

@media (min-width: 1024px) {
    .support-strip__item:not(:last-child)::after {
        content: '';
        position: absolute;
        top: 50%;
        right: 0;
        width: 1px;
        height: 38px;
        transform: translateY(-50%);
        background: linear-gradient(180deg, rgba(226, 232, 240, 0), rgba(226, 232, 240, 0.9), rgba(226, 232, 240, 0));
    }

    .dark .support-strip__item:not(:last-child)::after {
        background: linear-gradient(180deg, rgba(51, 65, 85, 0), rgba(51, 65, 85, 0.9), rgba(51, 65, 85, 0));
    }

    [dir="rtl"] .support-strip__item:not(:last-child)::after {
        right: auto;
        left: 0;
    }
}
</style>
