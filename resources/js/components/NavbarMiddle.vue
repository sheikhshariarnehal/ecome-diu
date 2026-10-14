<template>
    <div class="bg-white dark:bg-slate-900">
        <!-- Desktop Navbar (md and up) -->
        <div class="hidden md:flex main-container items-center justify-between gap-6 py-5 lg:gap-8">
            <div class="flex min-w-0 flex-1 items-center lg:grid lg:grid-cols-[220px_minmax(0,1fr)] lg:gap-8 xl:grid-cols-[240px_minmax(0,1fr)] xl:gap-10">
                <router-link to="/" class="shrink-0 lg:min-w-[220px]">
                    <img :src="currentLogo" alt="" class="h-8 w-auto lg:h-12">
                </router-link>

                <div class="hidden min-w-0 lg:flex lg:justify-center">
                    <div class="w-full max-w-[560px] xl:max-w-[700px] 2xl:max-w-[760px]">
                    <div class="relative flex h-12 overflow-visible rounded-[5px] border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 shadow-sm">
                        <input
                            type="text"
                            v-model="search"
                            :placeholder="$t('Search for products, brands and more...')"
                            class="min-w-0 grow rounded-l-[5px] border-0 px-5 text-[15px] text-slate-700 dark:text-slate-200 bg-transparent placeholder:text-slate-400 dark:placeholder:text-slate-500 focus:outline-none"
                            @keyup.enter="searchProducts()">

                        <Menu as="div" class="relative hidden items-center border-l border-slate-200 dark:border-slate-700 px-4 2xl:flex">
                            <MenuButton
                                class="flex min-w-[170px] items-center justify-between gap-3 py-2 text-left text-sm font-medium text-slate-700 dark:text-slate-300 focus:outline-none">
                                <span class="truncate">{{ selectedCategoryLabel }}</span>
                                <ChevronDownIcon class="h-4 w-4 shrink-0 text-slate-500 dark:text-slate-400" />
                            </MenuButton>

                            <transition
                                enter-active-class="transition ease-out duration-100"
                                enter-from-class="transform opacity-0 scale-95"
                                enter-to-class="transform opacity-100 scale-100"
                                leave-active-class="transition ease-in duration-75"
                                leave-from-class="transform opacity-100 scale-100"
                                leave-to-class="transform opacity-0 scale-95">
                                <MenuItems
                                    class="absolute right-0 top-full z-30 mt-3 w-56 origin-top-right rounded-[5px] border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 p-2 shadow-[0_16px_40px_rgba(15,23,42,0.14)] focus:outline-none">
                                    <div class="max-h-64 overflow-y-auto">
                                        <MenuItem v-slot="{ active }">
                                        <button
                                            type="button"
                                            class="block w-full rounded-lg px-3 py-2 text-left text-sm transition"
                                            :class="selectedCategory === 'all' ? 'bg-slate-100 dark:bg-slate-700 text-slate-900 dark:text-white' : active ? 'bg-slate-50 dark:bg-slate-700 text-slate-900 dark:text-white' : 'text-slate-700 dark:text-slate-300'"
                                            @click="selectedCategory = 'all'">
                                            {{ $t('All Categories') }}
                                        </button>
                                        </MenuItem>

                                        <MenuItem
                                            v-for="category in master.categories"
                                            :key="`search-category-${category.id}`"
                                            v-slot="{ active }">
                                        <button
                                            type="button"
                                            class="block w-full rounded-lg px-3 py-2 text-left text-sm transition"
                                            :class="selectedCategory === category.slug ? 'bg-slate-100 dark:bg-slate-700 text-slate-900 dark:text-white' : active ? 'bg-slate-50 dark:bg-slate-700 text-slate-900 dark:text-white' : 'text-slate-700 dark:text-slate-300'"
                                            @click="selectedCategory = category.slug">
                                            {{ category.name }}
                                        </button>
                                        </MenuItem>
                                    </div>
                                </MenuItems>
                            </transition>
                        </Menu>

                        <button
                            class="flex h-full w-14 shrink-0 items-center justify-center rounded-r-[5px] bg-primary text-white transition hover:bg-primary-700 lg:w-16"
                            @click="searchProducts()">
                            <MagnifyingGlassIcon class="h-5 w-5 lg:h-6 lg:w-6" />
                        </button>
                    </div>
                    </div>
                </div>
            </div>

            <div class="hidden shrink-0 md:flex items-center justify-end gap-1 lg:gap-2">
                <button
                    type="button"
                    class="flex h-10 w-10 items-center justify-center rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-700 dark:text-slate-300 shadow-sm transition hover:border-primary-200 hover:bg-primary-50 hover:text-primary lg:hidden"
                    @click="toggleSearch">
                    <MagnifyingGlassIcon class="h-5 w-5" />
                </button>

                <button
                    type="button"
                    class="group flex flex-col items-center gap-1 text-slate-700 dark:text-slate-300 transition-colors hover:text-primary"
                    @click="showWishlist()">
                    <div class="relative flex h-10 w-10 items-center justify-center rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 transition group-hover:border-primary-200 group-hover:bg-primary-50">
                        <img :src="'/assets/icons/heart.svg'" class="h-6 w-6" />
                        <span
                            class="absolute -right-0.5 -top-1 flex h-5 min-w-[20px] items-center justify-center rounded-full bg-primary px-1 text-[10px] font-bold text-white">
                            {{ AuthStore.favoriteProducts }}
                        </span>
                    </div>
                </button>

                <button
                    type="button"
                    class="group flex flex-col items-center gap-1 text-slate-700 dark:text-slate-300 transition-colors hover:text-primary"
                    @click="master.basketCanvas = true">
                    <div class="relative flex h-10 w-10 items-center justify-center rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 transition group-hover:border-primary-200 group-hover:bg-primary-50">
                        <img :src="'/assets/icons/bag.svg'" class="h-6 w-6" />
                        <span
                            class="absolute -right-0.5 -top-1 flex h-5 min-w-[20px] items-center justify-center rounded-full bg-primary px-1 text-[10px] font-bold text-white">
                            {{ basketStore.total }}
                        </span>
                    </div>
                </button>

                <button
                    v-if="!AuthStore.user"
                    type="button"
                    class="group flex items-center gap-2 bg-white dark:bg-slate-900 py-2 pl-2 pr-2 text-slate-700 dark:text-slate-300 transition hover:text-primary"
                    @click="showLoginDialog">
                    <div class="relative flex h-10 w-10 items-center justify-center rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 transition group-hover:border-primary-200 group-hover:bg-primary-50">
                        <img :src="'/assets/icons/profile.svg'" class="h-6 w-6" />
                    </div>
                </button>

                <div v-else class="shrink-0">
                    <AuthUserDropdown />
                </div>
            </div>
        </div>

        <!--******=== Mobile View Header (md:hidden) ===********-->
        <div class="block md:hidden px-3.5 sm:px-6 pt-2.5 pb-2.5 space-y-2">
            <!-- Row 1: [Hamburger + Logo] on left, [Cart button with badge] on right -->
            <div class="flex items-center justify-between gap-3">
                <!-- Left: Hamburger Menu + Brand Logo -->
                <div class="flex items-center gap-2.5 min-w-0">
                    <button
                        type="button"
                        class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg text-slate-800 dark:text-slate-100 hover:bg-slate-100 dark:hover:bg-slate-800 transition active:scale-95 -ml-1 focus:outline-none"
                        @click="mobileMenuOpen = true"
                        aria-label="Open Navigation Menu">
                        <Bars3Icon class="h-6 w-6" />
                    </button>

                    <router-link to="/" class="flex items-center shrink-0 min-w-0">
                        <img
                            :src="currentLogo"
                            alt="Logo"
                            class="h-7 w-auto max-w-[150px] sm:max-w-[180px] object-contain"
                        />
                    </router-link>
                </div>

                <!-- Right: Cart button with circular styling and counter badge -->
                <button
                    type="button"
                    class="relative flex h-10 w-10 shrink-0 items-center justify-center rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-slate-100 shadow-xs hover:border-primary-300 dark:hover:border-primary-500 hover:text-primary transition active:scale-95 focus:outline-none"
                    @click="master.basketCanvas = true"
                    aria-label="Shopping Cart">
                    <ShoppingCartIcon class="h-5 w-5" />
                    <span
                        class="absolute -right-1 -top-1 flex h-5 min-w-[20px] items-center justify-center rounded-full bg-primary px-1 text-[11px] font-bold text-white shadow-xs ring-2 ring-white dark:ring-slate-900">
                        {{ basketStore.total }}
                    </span>
                </button>
            </div>

            <!-- Row 2: Pill-shaped Full-Width Search Bar -->
            <div class="relative w-full">
                <form @submit.prevent="searchProducts()" class="relative flex items-center w-full">
                    <input
                        type="text"
                        v-model="search"
                        :placeholder="$t('Search product, brand, and more...')"
                        class="w-full h-10 sm:h-11 pl-4 pr-12 rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-[14px] text-slate-800 dark:text-slate-100 placeholder:text-slate-400 dark:placeholder:text-slate-500 shadow-xs focus:outline-none focus:border-primary focus:ring-2 focus:ring-primary/20 transition-all"
                    />

                    <!-- Clear text button -->
                    <button
                        v-if="search"
                        type="button"
                        @click="search = ''"
                        class="absolute right-11 flex h-6 w-6 items-center justify-center text-slate-400 hover:text-slate-600 dark:hover:text-slate-200 transition"
                        aria-label="Clear search">
                        <XMarkIcon class="h-4 w-4" />
                    </button>

                    <!-- Circular Primary Search Button pinned inside pill -->
                    <button
                        type="submit"
                        class="absolute right-1 sm:right-1.5 flex h-8 w-8 sm:h-8.5 sm:w-8.5 items-center justify-center rounded-full bg-primary text-white shadow-xs hover:bg-primary-600 active:scale-95 transition-all focus:outline-none"
                        aria-label="Search">
                        <MagnifyingGlassIcon class="h-4 w-4" />
                    </button>
                </form>
            </div>
        </div>

        <!-- Tablet Search Modal (for toggleSearch) -->
        <TransitionRoot as="template" :show="showSearch">
            <Dialog class="relative z-50" @close="showSearch = false">
                <TransitionChild as="template" enter="ease-out duration-300" enter-from="opacity-0"
                    enter-to="opacity-100" leave="ease-in duration-200" leave-from="opacity-100"
                    leave-to="opacity-0">
                    <div class="fixed inset-0 bg-gray-500/75 transition-opacity" />
                </TransitionChild>

                <div class="fixed inset-0 z-10 w-screen overflow-y-auto">
                    <div class="flex min-h-full items-center justify-center p-4 text-center sm:items-center sm:p-0">
                        <TransitionChild as="template" enter="ease-out duration-300"
                            enter-from="opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95"
                            enter-to="opacity-100 translate-y-0 sm:scale-100" leave="ease-in duration-200"
                            leave-from="opacity-100 translate-y-0 sm:scale-100"
                            leave-to="opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95">
                            <DialogPanel
                                class="relative transform overflow-hidden rounded-lg bg-white dark:bg-slate-800 text-left shadow-xl transition-all sm:my-8 w-full sm:w-full sm:max-w-lg">
                                <div class="bg-white dark:bg-slate-800 px-4 pb-2 pt-5">
                                    <div class="w-full flex items-center justify-between mb-3 border-b dark:border-slate-700 pb-2">
                                        <span class="text-slate-700 dark:text-slate-200">{{ $t('Search') }}</span>
                                        <button type="button"
                                            class="border border-slate-100 dark:border-slate-700 rounded-full p-1 outline-none"
                                            @click="showSearch = false">
                                            <XMarkIcon class="w-5 h-5 text-slate-950 dark:text-slate-200" />
                                        </button>
                                    </div>
                                    <input type="text" v-model="search" :placeholder="$t('Search product')"
                                        class="px-2 py-2.5 block rounded-lg border border-slate-200 dark:border-slate-600 dark:bg-slate-700 dark:text-slate-200 focus:border-primary w-full placeholder:text-gray-400 dark:placeholder:text-slate-500 outline-none text-base font-normal leading-normal"
                                        @keyup.enter="showSearch = false; searchProducts()" />
                                </div>
                                <div class="bg-gray-50 dark:bg-slate-700 px-4 py-3">
                                    <button type="button"
                                        class="inline-flex w-full justify-center rounded-md bg-primary px-3 py-2.5 text-sm font-semibold text-white shadow-sm hover:bg-primary-600"
                                        @click="showSearch = false; searchProducts()">
                                        {{ $t('Search') }}
                                    </button>
                                </div>
                            </DialogPanel>
                        </TransitionChild>
                    </div>
                </div>
            </Dialog>
        </TransitionRoot>

        <!-- Mobile Menu Canvas Drawer (Slides from Left) -->
        <TransitionRoot as="template" :show="mobileMenuOpen">
            <Dialog as="div" class="relative z-50" @close="mobileMenuOpen = false">
                <TransitionChild as="template" enter="ease-in-out duration-300" enter-from="opacity-0"
                    enter-to="opacity-100" leave="ease-in-out duration-300" leave-from="opacity-100"
                    leave-to="opacity-0">
                    <div class="fixed inset-0 bg-slate-900/60 backdrop-blur-xs transition-opacity" />
                </TransitionChild>

                <div class="fixed inset-0 overflow-hidden">
                    <div class="absolute inset-0 overflow-hidden">
                        <div class="pointer-events-none fixed inset-y-0 flex max-w-full w-full sm:w-auto"
                            :class="master.langDirection == 'rtl' ? 'right-0 sm:pl-10' : 'left-0 sm:pr-10'">
                            <TransitionChild as="template"
                                enter="transform transition ease-in-out duration-300"
                                :enter-from="master.langDirection == 'rtl' ? 'translate-x-full' : '-translate-x-full'"
                                enter-to="translate-x-0"
                                leave="transform transition ease-in-out duration-300"
                                leave-from="translate-x-0"
                                :leave-to="master.langDirection == 'rtl' ? 'translate-x-full' : '-translate-x-full'">
                                <DialogPanel class="pointer-events-auto relative w-screen max-w-full sm:max-w-sm">
                                    <div class="flex h-full flex-col overflow-y-auto bg-white dark:bg-slate-900 shadow-2xl p-4 sm:p-5">
                                        <!-- Drawer Header -->
                                        <div class="flex justify-between items-center pb-3 border-b border-slate-100 dark:border-slate-800">
                                            <router-link to="/" class="flex items-center" @click="mobileMenuOpen = false">
                                                <img :src="currentLogo" alt="Logo" class="h-6.5 w-auto max-w-[140px] object-contain" />
                                            </router-link>
                                            <button
                                                class="w-8 h-8 flex justify-center items-center bg-slate-100 dark:bg-slate-800 hover:bg-slate-200 dark:hover:bg-slate-700 text-slate-600 dark:text-slate-300 rounded-full transition"
                                                @click="mobileMenuOpen = false"
                                                aria-label="Close menu">
                                                <XMarkIcon class="w-5 h-5" />
                                            </button>
                                        </div>

                                        <!-- Login / Profile Card -->
                                        <div v-if="!AuthStore.user" class="mt-4">
                                            <button
                                                type="button"
                                                class="w-full flex items-center justify-between p-3 rounded-xl bg-slate-50 dark:bg-slate-800 border border-slate-200 dark:border-slate-700 hover:border-primary/40 transition text-left"
                                                @click="showLoginDialog">
                                                <div class="flex items-center gap-3">
                                                    <div class="flex h-9 w-9 items-center justify-center rounded-full bg-primary/10 text-primary">
                                                        <UserIcon class="w-5 h-5" />
                                                    </div>
                                                    <div>
                                                        <div class="text-sm font-semibold text-slate-800 dark:text-slate-100">{{ $t('Sign In / Register') }}</div>
                                                        <div class="text-xs text-slate-500 dark:text-slate-400">{{ $t('Manage your orders & account') }}</div>
                                                    </div>
                                                </div>
                                                <ChevronRightIcon class="w-5 h-5 text-slate-400" />
                                            </button>
                                        </div>

                                        <div v-else class="mt-4 bg-slate-50 dark:bg-slate-800 p-3 rounded-xl border border-slate-200 dark:border-slate-700">
                                            <AuthUserDropdown />
                                        </div>

                                        <!-- Quick Action Cards: Wishlist & Cart -->
                                        <div class="grid grid-cols-2 gap-2 mt-3">
                                            <button
                                                type="button"
                                                class="flex items-center gap-2 p-2.5 bg-slate-50 dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 hover:border-primary/40 transition text-left"
                                                @click="showWishlist()">
                                                <img :src="'/assets/icons/heart.svg'" class="w-5 h-5 text-slate-600" />
                                                <div class="min-w-0 flex-1">
                                                    <div class="text-xs font-semibold text-slate-700 dark:text-slate-200 truncate">{{ $t('Wishlist') }}</div>
                                                    <span class="text-[11px] font-bold text-primary">{{ AuthStore.favoriteProducts }} {{ $t('items') }}</span>
                                                </div>
                                            </button>

                                            <button
                                                type="button"
                                                class="flex items-center gap-2 p-2.5 bg-slate-50 dark:bg-slate-800 rounded-xl border border-slate-200 dark:border-slate-700 hover:border-primary/40 transition text-left"
                                                @click="showMyCart()">
                                                <img :src="'/assets/icons/bag.svg'" class="w-5 h-5 text-slate-600" />
                                                <div class="min-w-0 flex-1">
                                                    <div class="text-xs font-semibold text-slate-700 dark:text-slate-200 truncate">{{ $t('My Cart') }}</div>
                                                    <span class="text-[11px] font-bold text-primary">{{ basketStore.total }} {{ $t('items') }}</span>
                                                </div>
                                            </button>
                                        </div>

                                        <!-- Categories in Drawer -->
                                        <div class="mt-4 border-t border-slate-100 dark:border-slate-800 pt-3">
                                            <button
                                                type="button"
                                                class="flex w-full items-center justify-between py-2 text-sm font-semibold text-slate-900 dark:text-slate-100 hover:text-primary transition"
                                                @click="showCategoriesInMenu = !showCategoriesInMenu">
                                                <div class="flex items-center gap-2.5">
                                                    <Squares2X2Icon class="h-4 w-4 text-primary" />
                                                    <span>{{ $t('Categories') }}</span>
                                                </div>
                                                <ChevronDownIcon
                                                    class="h-4 w-4 text-slate-400 transition-transform duration-200"
                                                    :class="{ 'rotate-180': showCategoriesInMenu }"
                                                />
                                            </button>

                                            <div v-show="showCategoriesInMenu" class="mt-1 space-y-0.5 max-h-56 overflow-y-auto pl-1 pr-1">
                                                <div
                                                    v-for="cat in master.categories"
                                                    :key="`drawer-cat-${cat.id}`"
                                                    @click="goToCategory(cat)"
                                                    class="flex items-center gap-2.5 rounded-lg px-2.5 py-2 text-sm text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 cursor-pointer transition">
                                                    <img :src="cat.icon || cat.thumbnail" class="h-5 w-5 rounded object-contain shrink-0" />
                                                    <span class="truncate flex-1">{{ cat.name }}</span>
                                                    <ChevronRightIcon class="h-3.5 w-3.5 text-slate-400" />
                                                </div>
                                                <router-link
                                                    to="/categories"
                                                    @click="mobileMenuOpen = false"
                                                    class="flex items-center justify-between px-2.5 py-2 text-xs font-semibold text-primary hover:underline">
                                                    <span>{{ $t('View All Categories') }}</span>
                                                    <ChevronRightIcon class="h-3.5 w-3.5" />
                                                </router-link>
                                            </div>
                                        </div>

                                        <!-- Navigation Links -->
                                        <div class="mt-3 border-t border-slate-100 dark:border-slate-800 pt-2 flex flex-col space-y-1">
                                            <div class="px-2.5 py-1 text-[11px] font-bold uppercase tracking-wider text-slate-400 dark:text-slate-500">
                                                {{ $t('Navigation') }}
                                            </div>
                                            <div v-for="menu in master.menus" :key="menu.id">
                                                <router-link
                                                    v-if="!menu.is_external"
                                                    :to="menu.url"
                                                    @click="mobileMenuOpen = false"
                                                    class="block rounded-lg px-2.5 py-2 text-sm font-medium text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 transition">
                                                    {{ menu.name }}
                                                </router-link>
                                                <a
                                                    v-else
                                                    :href="menu.url"
                                                    :target="menu.target"
                                                    class="block rounded-lg px-2.5 py-2 text-sm font-medium text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 transition">
                                                    {{ menu.name }}
                                                </a>
                                            </div>

                                            <!-- Become a Seller for Mobile -->
                                            <a
                                                href="/shop/register"
                                                class="flex items-center gap-2 rounded-lg px-2.5 py-2 text-sm font-semibold text-primary hover:bg-primary-50 dark:hover:bg-slate-800 transition">
                                                <BuildingStorefrontIcon class="w-4 h-4 text-primary" />
                                                <span>{{ $t('Become a Seller') }}</span>
                                            </a>
                                        </div>
                                    </div>
                                </DialogPanel>
                            </TransitionChild>
                        </div>
                    </div>
                </div>
            </Dialog>
        </TransitionRoot>
    </div>
    <!-- Login Dialog Modal -->
    <LoginModal />
    <!-- End Login Dialog Modal -->
</template>

<script setup>
import { Dialog, DialogPanel, Menu, MenuButton, MenuItem, MenuItems, TransitionChild, TransitionRoot } from '@headlessui/vue'
import { Bars3Icon, BuildingStorefrontIcon, ChevronDownIcon, ChevronRightIcon, ShoppingCartIcon, Squares2X2Icon, UserIcon, XMarkIcon } from '@heroicons/vue/24/outline'
import { MagnifyingGlassIcon } from '@heroicons/vue/24/solid'
import { computed, ref, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import AuthUserDropdown from './AuthUserDropdown.vue'
import LoginModal from './LoginModal.vue'

import { useAuth } from '../stores/AuthStore'
import { useBasketStore } from '../stores/BasketStore'
import { useMaster } from '../stores/MasterStore'
import { useTheme } from '../composables/useTheme'
import localization from '../localization'

const route = useRoute();
const router = useRouter();
const basketStore = useBasketStore();

const AuthStore = useAuth();
const master = useMaster();
const { isDark } = useTheme();
const t = localization.i18n.global.t;

const search = ref('');
const selectedCategory = ref('all');
const showSearch = ref(false);
const mobileMenuOpen = ref(false);
const showCategoriesInMenu = ref(false);

const currentLogo = computed(() => {
    if (isDark.value) {
        return master.darkLogo || '/assets/logoBlack.png';
    }

    return master.logo || '/assets/logoWhite.png';
});
const selectedCategoryLabel = computed(() => {
    if (selectedCategory.value === 'all') {
        return t('All Categories');
    }

    const category = master.categories.find((item) => item.slug === selectedCategory.value);
    return category?.name || t('All Categories');
});

const toggleSearch = () => {
    showSearch.value = !showSearch.value
}

const showMyCart = () => {
    mobileMenuOpen.value = false;
    master.basketCanvas = true
}

const showWishlist = () => {
    mobileMenuOpen.value = false;
    if (!AuthStore.token) {
        return showLoginDialog();
    }
    router.push('/wishlist')
}

const goToCategory = (category) => {
    mobileMenuOpen.value = false;
    if (!category?.slug) {
        return;
    }
    router.push({ name: 'products', query: { category_slug: category.slug } });
};

watch(() => route.path, () => {
    mobileMenuOpen.value = false;
    if (route.path == '/products') {
        search.value = master.search
        selectedCategory.value = route.query.category_slug ?? 'all'
    } else {
        search.value = ''
        selectedCategory.value = 'all'
    }
});

onMounted(() => {
    if (route.path == '/products') {
        search.value = master.search
        selectedCategory.value = route.query.category_slug ?? 'all'
    } else {
        search.value = ''
    }
});

const showLoginDialog = () => {
    mobileMenuOpen.value = false;
    AuthStore.showLoginModal();
}

const searchProducts = () => {
    master.search = search.value
    if (route.path != '/products') {
        search.value = '';
    }
    router.push({
        name: 'products',
        query: selectedCategory.value !== 'all' ? { category_slug: selectedCategory.value } : {},
    })
}

</script>

<style scoped>
.router-link-active {
    @apply border-primary text-primary
}

.fade-enter-active,
.fade-leave-active {
    transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
    opacity: 0;
}
</style>
