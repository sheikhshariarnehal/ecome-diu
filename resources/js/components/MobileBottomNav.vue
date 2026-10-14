<template>
    <!-- Fixed Mobile Bottom Navigation Bar (Daraz Style) -->
    <nav
        class="fixed bottom-0 inset-x-0 z-40 bg-white/95 dark:bg-slate-900/95 backdrop-blur-md border-t border-slate-200/80 dark:border-slate-800 shadow-[0_-4px_16px_rgba(0,0,0,0.06)] md:hidden"
        :dir="master.langDirection || 'ltr'"
        aria-label="Mobile Bottom Navigation"
    >
        <div class="grid grid-cols-4 items-center h-14 max-w-lg mx-auto px-2">
            <!-- 1. Home -->
            <router-link
                to="/"
                class="flex flex-col items-center justify-center py-1 transition-colors group"
                :class="isRouteActive('/') ? 'text-primary font-semibold' : 'text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-slate-200'"
            >
                <div class="relative flex items-center justify-center">
                    <component
                        :is="isRouteActive('/') ? HomeIconSolid : HomeIconOutline"
                        class="w-5 h-5 transition-transform duration-150 group-active:scale-90"
                    />
                </div>
                <span class="text-[11px] leading-tight mt-1 tracking-tight">
                    {{ $t('Home') }}
                </span>
            </router-link>

            <!-- 2. Categories -->
            <router-link
                to="/categories"
                class="flex flex-col items-center justify-center py-1 transition-colors group"
                :class="isRouteActive('/categories') ? 'text-primary font-semibold' : 'text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-slate-200'"
            >
                <div class="relative flex items-center justify-center">
                    <component
                        :is="isRouteActive('/categories') ? Squares2X2IconSolid : Squares2X2IconOutline"
                        class="w-5 h-5 transition-transform duration-150 group-active:scale-90"
                    />
                </div>
                <span class="text-[11px] leading-tight mt-1 tracking-tight">
                    {{ $t('Categories') }}
                </span>
            </router-link>

            <!-- 3. Cart (triggers Cart drawer Canvas) -->
            <button
                type="button"
                @click="openCart"
                class="flex flex-col items-center justify-center py-1 transition-colors group outline-none"
                :class="master.basketCanvas ? 'text-primary font-semibold' : 'text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-slate-200'"
            >
                <div class="relative flex items-center justify-center">
                    <ShoppingCartIconOutline class="w-5 h-5 transition-transform duration-150 group-active:scale-90" />
                    <!-- Cart Count Badge -->
                    <span
                        v-if="basketStore.total > 0"
                        class="absolute -top-1.5 -right-2.5 min-w-[17px] h-[17px] px-1 rounded-full bg-primary text-white text-[10px] font-bold flex items-center justify-center ring-2 ring-white dark:ring-slate-900 shadow-xs"
                    >
                        {{ basketStore.total > 99 ? '99+' : basketStore.total }}
                    </span>
                </div>
                <span class="text-[11px] leading-tight mt-1 tracking-tight">
                    {{ $t('Cart') }}
                </span>
            </button>

            <!-- 4. Account -->
            <button
                type="button"
                @click="handleAccountClick"
                class="flex flex-col items-center justify-center py-1 transition-colors group outline-none"
                :class="isAccountActive ? 'text-primary font-semibold' : 'text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-slate-200'"
            >
                <div class="relative flex items-center justify-center">
                    <!-- User Avatar if logged in with avatar, else User Icon -->
                    <div
                        v-if="authStore.user?.profile_photo_url || authStore.user?.avatar"
                        class="w-5 h-5 rounded-full overflow-hidden ring-1 ring-slate-300 dark:ring-slate-600"
                    >
                        <img
                            :src="authStore.user?.profile_photo_url || authStore.user?.avatar"
                            alt="Avatar"
                            class="w-full h-full object-cover"
                        />
                    </div>
                    <component
                        v-else
                        :is="isAccountActive ? UserIconSolid : UserIconOutline"
                        class="w-5 h-5 transition-transform duration-150 group-active:scale-90"
                    />
                </div>
                <span class="text-[11px] leading-tight mt-1 tracking-tight truncate max-w-[64px]">
                    {{ authStore.user ? $t('Account') : $t('Sign In') }}
                </span>
            </button>
        </div>
    </nav>
</template>

<script setup>
import { computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { HomeIcon as HomeIconOutline, Squares2X2Icon as Squares2X2IconOutline, ShoppingCartIcon as ShoppingCartIconOutline, UserIcon as UserIconOutline } from '@heroicons/vue/24/outline';
import { HomeIcon as HomeIconSolid, Squares2X2Icon as Squares2X2IconSolid, UserIcon as UserIconSolid } from '@heroicons/vue/24/solid';
import { useMaster } from '../stores/MasterStore';
import { useBasketStore } from '../stores/BasketStore';
import { useAuth } from '../stores/AuthStore';

const master = useMaster();
const basketStore = useBasketStore();
const authStore = useAuth();
const route = useRoute();
const router = useRouter();

const isRouteActive = (path) => {
    if (path === '/') {
        return route.path === '/';
    }
    return route.path.startsWith(path);
};

const isAccountActive = computed(() => {
    return route.path.startsWith('/dashboard') ||
           route.path.startsWith('/order-history') ||
           route.path.startsWith('/my-profile') ||
           route.path.startsWith('/manage-address');
});

const openCart = () => {
    if (!master.basketCanvas) {
        basketStore.fetchCheckoutProducts();
    }
    master.basketCanvas = true;
};

const handleAccountClick = () => {
    if (authStore.user) {
        router.push('/dashboard');
    } else {
        authStore.showLoginModal();
    }
};
</script>
