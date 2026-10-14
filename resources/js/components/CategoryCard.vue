<template>
    <router-link
        :to="routeUrl"
        class="category-cell group relative flex flex-col items-center justify-between text-center p-3 sm:p-4 bg-white dark:bg-slate-900 hover:bg-slate-50/80 dark:hover:bg-slate-800/60 transition-colors duration-150 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-primary focus-visible:ring-inset min-h-[135px] sm:min-h-[150px] md:min-h-[160px]"
    >
        <div class="w-14 h-14 sm:w-16 sm:h-16 md:w-20 md:h-20 flex items-center justify-center shrink-0 my-auto">
            <img
                :src="imageSrc"
                :alt="props.category?.name"
                class="max-w-full max-h-full object-contain transition-transform duration-200 ease-out group-hover:scale-105"
                loading="lazy"
            />
        </div>
        <span
            class="w-full text-slate-800 dark:text-slate-200 group-hover:text-primary transition-colors text-xs sm:text-[13px] md:text-sm font-normal sm:font-medium leading-tight line-clamp-2 min-h-[2rem] sm:min-h-[2.25rem] flex items-center justify-center tracking-tight mt-1.5 sm:mt-2"
        >
            {{ props.category?.name }}
        </span>
    </router-link>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue';
import { useRoute } from 'vue-router';

const route = useRoute();

const props = defineProps({
    category: Object
});

const routeUrl = ref({ name: 'products', query: { category_slug: props.category?.slug } });
const imageSrc = computed(() => props.category?.icon || props.category?.thumbnail);

onMounted(() => {
    if (route.name === 'shop-detail') {
        routeUrl.value = `/shops/${route.params.id}/categories/${props.category?.id}`;
    }
});
</script>
