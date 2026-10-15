<template>
    <div class="bg-white dark:bg-slate-900">
        <!-- Desktop Navbar (md and up) -->
        <div class="hidden md:flex main-container items-center justify-between gap-6 py-5 lg:gap-8">
            <div class="flex min-w-0 flex-1 items-center lg:grid lg:grid-cols-[220px_minmax(0,1fr)] lg:gap-8 xl:grid-cols-[240px_minmax(0,1fr)] xl:gap-10">
                <router-link to="/" class="shrink-0 lg:min-w-[220px] flex items-center">
                    <ShoporaLogo :custom-logo="currentLogo" class="h-9 w-auto lg:h-[50px] xl:h-[52px]" />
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
                        <ShoporaLogo
                            :custom-logo="currentLogo"
                            class="h-8 sm:h-9.5 w-auto max-w-[170px] sm:max-w-[200px]"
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
                        <div class="pointer-events-none fixed inset-y-0 flex max-w-full w-full"
                            :class="master.langDirection == 'rtl' ? 'right-0' : 'left-0'">
                            <TransitionChild as="template"
                                enter="transform transition ease-in-out duration-300"
                                :enter-from="master.langDirection == 'rtl' ? 'translate-x-full' : '-translate-x-full'"
                                enter-to="translate-x-0"
                                leave="transform transition ease-in-out duration-300"
                                leave-from="translate-x-0"
                                :leave-to="master.langDirection == 'rtl' ? 'translate-x-full' : '-translate-x-full'">
                                <DialogPanel class="pointer-events-auto relative w-screen max-w-full">
                                    <div class="flex h-full flex-col overflow-y-auto bg-white dark:bg-slate-900 p-4 sm:p-6 pb-28">
                                        <!-- Drawer Header -->
                                        <div class="flex justify-between items-center pb-3 border-b border-slate-100 dark:border-slate-800/80">
                                            <router-link to="/" class="flex items-center" @click="mobileMenuOpen = false">
                                                <ShoporaLogo :custom-logo="currentLogo" class="h-8 w-auto max-w-[155px]" />
                                            </router-link>
                                            <button
                                                type="button"
                                                class="w-8 h-8 flex justify-center items-center bg-slate-100 dark:bg-slate-800 hover:bg-slate-200 dark:hover:bg-slate-700 text-slate-500 dark:text-slate-400 hover:text-slate-800 dark:hover:text-white rounded-full transition active:scale-95"
                                                @click="mobileMenuOpen = false"
                                                aria-label="Close menu">
                                                <XMarkIcon class="w-5 h-5" />
                                            </button>
                                        </div>

                                        <!-- User Profile Section -->
                                        <!-- Case 1: Authenticated User (Profile Banner + 4-item Action Grid) -->
                                        <div v-if="AuthStore.user" class="mt-3.5 rounded-2xl bg-gradient-to-b from-slate-50/90 to-slate-100/50 dark:from-slate-800/80 dark:to-slate-850/80 border border-slate-200/60 dark:border-slate-700/60 p-3 shadow-xs">
                                            <router-link
                                                to="/profile"
                                                @click="mobileMenuOpen = false"
                                                class="flex items-center justify-between gap-3 group">
                                                <div class="flex items-center gap-2.5 min-w-0">
                                                    <div class="relative shrink-0">
                                                        <img
                                                            :src="AuthStore.user?.profile_photo || '/assets/icons/profile.svg'"
                                                            alt="User Avatar"
                                                            class="h-10 w-10 rounded-full object-cover ring-2 ring-primary/20 bg-white dark:bg-slate-700"
                                                        />
                                                        <span class="absolute -bottom-0.5 -right-0.5 block h-2.5 w-2.5 rounded-full bg-emerald-500 ring-2 ring-white dark:ring-slate-800" />
                                                    </div>
                                                    <div class="min-w-0 flex-1">
                                                        <div class="text-sm font-bold text-slate-900 dark:text-white truncate group-hover:text-primary transition-colors">
                                                            {{ AuthStore.user?.name }}
                                                        </div>
                                                        <div class="text-[11px] text-slate-500 dark:text-slate-400 truncate font-normal">
                                                            {{ AuthStore.user?.email || AuthStore.user?.phone || $t('Active Member') }}
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="shrink-0 p-1 text-slate-400 group-hover:text-primary group-hover:translate-x-0.5 transition-all rounded-lg">
                                                    <ChevronRightIcon class="w-4 h-4" />
                                                </div>
                                            </router-link>

                                            <!-- Compact 4-Action Grid: Dashboard, Orders, Profile, Log Out -->
                                            <div class="grid grid-cols-4 gap-1 pt-2.5 mt-2.5 border-t border-slate-200/60 dark:border-slate-700/50">
                                                <router-link
                                                    to="/dashboard"
                                                    @click="mobileMenuOpen = false"
                                                    class="flex flex-col items-center justify-center py-1.5 px-0.5 rounded-xl hover:bg-white dark:hover:bg-slate-700/70 text-slate-700 dark:text-slate-200 transition group text-center active:scale-95">
                                                    <div class="w-8 h-8 rounded-xl bg-white dark:bg-slate-700 shadow-xs border border-slate-200/60 dark:border-slate-600/50 flex items-center justify-center text-slate-600 dark:text-slate-300 group-hover:text-primary group-hover:border-primary/40 transition">
                                                        <Squares2X2Icon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <span class="text-[10px] font-medium text-slate-600 dark:text-slate-300 group-hover:text-slate-900 dark:group-hover:text-white mt-1 whitespace-nowrap">{{ $t('Dashboard') }}</span>
                                                </router-link>

                                                <router-link
                                                    to="/order-history"
                                                    @click="mobileMenuOpen = false"
                                                    class="flex flex-col items-center justify-center py-1.5 px-0.5 rounded-xl hover:bg-white dark:hover:bg-slate-700/70 text-slate-700 dark:text-slate-200 transition group text-center active:scale-95">
                                                    <div class="w-8 h-8 rounded-xl bg-white dark:bg-slate-700 shadow-xs border border-slate-200/60 dark:border-slate-600/50 flex items-center justify-center text-slate-600 dark:text-slate-300 group-hover:text-primary group-hover:border-primary/40 transition">
                                                        <ArchiveBoxIcon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <span class="text-[10px] font-medium text-slate-600 dark:text-slate-300 group-hover:text-slate-900 dark:group-hover:text-white mt-1 whitespace-nowrap">{{ $t('Orders') }}</span>
                                                </router-link>

                                                <router-link
                                                    to="/profile"
                                                    @click="mobileMenuOpen = false"
                                                    class="flex flex-col items-center justify-center py-1.5 px-0.5 rounded-xl hover:bg-white dark:hover:bg-slate-700/70 text-slate-700 dark:text-slate-200 transition group text-center active:scale-95">
                                                    <div class="w-8 h-8 rounded-xl bg-white dark:bg-slate-700 shadow-xs border border-slate-200/60 dark:border-slate-600/50 flex items-center justify-center text-slate-600 dark:text-slate-300 group-hover:text-primary group-hover:border-primary/40 transition">
                                                        <UserIcon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <span class="text-[10px] font-medium text-slate-600 dark:text-slate-300 group-hover:text-slate-900 dark:group-hover:text-white mt-1 whitespace-nowrap">{{ $t('Profile') }}</span>
                                                </router-link>

                                                <button
                                                    type="button"
                                                    @click="confirmLogout"
                                                    class="flex flex-col items-center justify-center py-1.5 px-0.5 rounded-xl hover:bg-rose-50/80 dark:hover:bg-rose-950/30 text-rose-600 dark:text-rose-400 transition group text-center active:scale-95">
                                                    <div class="w-8 h-8 rounded-xl bg-rose-50 dark:bg-rose-950/40 shadow-xs border border-rose-200/60 dark:border-rose-900/40 flex items-center justify-center text-rose-500 group-hover:bg-rose-100/90 dark:group-hover:bg-rose-900/60 transition">
                                                        <ArrowRightOnRectangleIcon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <span class="text-[10px] font-medium text-rose-500 dark:text-rose-400 mt-1 whitespace-nowrap">{{ $t('Log Out') }}</span>
                                                </button>
                                            </div>
                                        </div>

                                        <!-- Case 2: Guest / Unauthenticated Banner -->
                                        <div v-else class="mt-3.5 rounded-2xl bg-gradient-to-br from-primary/10 via-primary/5 to-slate-50 dark:from-slate-800 dark:via-slate-800 dark:to-slate-850 border border-primary/20 dark:border-slate-700/60 p-3.5 shadow-xs">
                                            <div class="flex items-center gap-3">
                                                <div class="w-10 h-10 rounded-xl bg-primary text-white flex items-center justify-center shrink-0 shadow-sm shadow-primary/30">
                                                    <UserIcon class="w-5 h-5 shrink-0" />
                                                </div>
                                                <div class="min-w-0 flex-1">
                                                    <div class="text-sm font-bold text-slate-900 dark:text-white truncate">
                                                        {{ $t('Welcome to') }} {{ master.appName || 'Shopora' }}
                                                    </div>
                                                    <div class="text-xs text-slate-500 dark:text-slate-400 truncate">
                                                        {{ $t('Sign in for exclusive deals & orders') }}
                                                    </div>
                                                </div>
                                            </div>
                                            <button
                                                type="button"
                                                class="mt-3 w-full py-2.5 px-4 rounded-xl bg-primary text-white text-xs font-semibold hover:brightness-105 active:scale-[0.98] transition-all flex items-center justify-center gap-2 shadow-sm shadow-primary/30"
                                                @click="showLoginDialog">
                                                <span>{{ $t('Sign In / Register') }}</span>
                                                <ChevronRightIcon class="w-4 h-4 shrink-0" />
                                            </button>
                                        </div>

                                        <!-- Quick Action Chips: Wishlist & Cart -->
                                        <div class="grid grid-cols-2 gap-2 mt-3">
                                            <button
                                                type="button"
                                                class="flex items-center justify-between p-2.5 rounded-xl bg-slate-50/90 dark:bg-slate-800/60 border border-slate-200/60 dark:border-slate-700/60 hover:border-rose-300 dark:hover:border-rose-800 hover:bg-rose-50/30 transition-all text-left group active:scale-[0.98]"
                                                @click="showWishlist()">
                                                <div class="flex items-center gap-2 min-w-0">
                                                    <div class="w-7.5 h-7.5 rounded-lg bg-rose-500/10 text-rose-500 flex items-center justify-center shrink-0 group-hover:scale-105 transition-transform" style="width: 30px; height: 30px;">
                                                        <HeartIcon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <div class="min-w-0">
                                                        <div class="text-xs font-semibold text-slate-800 dark:text-slate-200 truncate">{{ $t('Wishlist') }}</div>
                                                        <div class="text-[10px] text-slate-400 dark:text-slate-500">{{ $t('Saved items') }}</div>
                                                    </div>
                                                </div>
                                                <span class="px-1.5 py-0.5 text-[11px] font-bold rounded-full bg-rose-100 dark:bg-rose-900/40 text-rose-600 dark:text-rose-300 shrink-0">
                                                    {{ AuthStore.favoriteProducts || 0 }}
                                                </span>
                                            </button>

                                            <button
                                                type="button"
                                                class="flex items-center justify-between p-2.5 rounded-xl bg-slate-50/90 dark:bg-slate-800/60 border border-slate-200/60 dark:border-slate-700/60 hover:border-primary/40 hover:bg-primary/5 transition-all text-left group active:scale-[0.98]"
                                                @click="showMyCart()">
                                                <div class="flex items-center gap-2 min-w-0">
                                                    <div class="w-7.5 h-7.5 rounded-lg bg-primary/10 text-primary flex items-center justify-center shrink-0 group-hover:scale-105 transition-transform" style="width: 30px; height: 30px;">
                                                        <ShoppingBagIcon class="w-4 h-4 shrink-0" />
                                                    </div>
                                                    <div class="min-w-0">
                                                        <div class="text-xs font-semibold text-slate-800 dark:text-slate-200 truncate">{{ $t('My Cart') }}</div>
                                                        <div class="text-[10px] text-slate-400 dark:text-slate-500">{{ $t('In your basket') }}</div>
                                                    </div>
                                                </div>
                                                <span class="px-1.5 py-0.5 text-[11px] font-bold rounded-full bg-primary/10 text-primary shrink-0">
                                                    {{ basketStore.total || 0 }}
                                                </span>
                                            </button>
                                        </div>

                                        <!-- Main Navigation Links -->
                                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 flex flex-col space-y-1">
                                            <div class="px-2 py-1 text-[10px] font-bold uppercase tracking-wider text-slate-400 dark:text-slate-500">
                                                {{ $t('Explore') }}
                                            </div>
                                            <div v-for="menu in master.menus" :key="menu.id">
                                                <router-link
                                                    v-if="!menu.is_external"
                                                    :to="menu.url"
                                                    @click="mobileMenuOpen = false"
                                                    class="group flex items-center gap-3 rounded-xl px-2.5 py-2 text-sm transition-all"
                                                    :class="isRouteActive(menu.url)
                                                        ? 'bg-primary/10 text-primary font-semibold dark:bg-primary/15'
                                                        : 'text-slate-700 dark:text-slate-300 hover:bg-slate-100/70 dark:hover:bg-slate-800/70 hover:text-slate-900 dark:hover:text-white font-medium'">
                                                    <div
                                                        class="w-7 h-7 rounded-lg flex items-center justify-center shrink-0 transition-colors"
                                                        :class="isRouteActive(menu.url)
                                                            ? 'bg-primary text-white shadow-xs'
                                                            : 'bg-slate-100 dark:bg-slate-800 text-slate-500 dark:text-slate-400 group-hover:bg-slate-200/80 dark:group-hover:bg-slate-700 group-hover:text-primary dark:group-hover:text-primary'">
                                                        <component
                                                            :is="getMenuIcon(menu.name, menu.url)"
                                                            class="w-4 h-4 shrink-0"
                                                        />
                                                    </div>
                                                    <span class="truncate flex-1">{{ menu.name }}</span>
                                                    <span v-if="isRouteActive(menu.url)" class="w-1.5 h-1.5 rounded-full bg-primary shrink-0" />
                                                </router-link>
                                                <a
                                                    v-else
                                                    :href="menu.url"
                                                    :target="menu.target"
                                                    class="group flex items-center gap-3 rounded-xl px-2.5 py-2 text-sm font-medium text-slate-700 dark:text-slate-300 hover:bg-slate-100/70 dark:hover:bg-slate-800/70 hover:text-slate-900 dark:hover:text-white transition-all">
                                                    <div class="w-7 h-7 rounded-lg bg-slate-100 dark:bg-slate-800 text-slate-500 dark:text-slate-400 flex items-center justify-center shrink-0 group-hover:bg-slate-200/80 dark:group-hover:bg-slate-700 group-hover:text-primary dark:group-hover:text-primary transition-colors">
                                                        <component
                                                            :is="getMenuIcon(menu.name, menu.url)"
                                                            class="w-4 h-4 shrink-0"
                                                        />
                                                    </div>
                                                    <span class="truncate flex-1">{{ menu.name }}</span>
                                                </a>
                                            </div>
                                        </div>

                                        <!-- Become a Seller Banner -->
                                        <div class="mt-4 pt-1">
                                            <a
                                                href="/shop/register"
                                                class="flex items-center gap-3 p-3 rounded-2xl bg-gradient-to-r from-amber-500/10 via-amber-500/[0.04] to-transparent dark:from-amber-500/15 dark:via-slate-800/80 dark:to-slate-800/40 border border-amber-500/25 dark:border-amber-500/30 hover:border-amber-500/40 transition-all group active:scale-[0.99] shadow-xs">
                                                <div class="w-9 h-9 rounded-xl bg-gradient-to-br from-amber-400 to-amber-500 text-white flex items-center justify-center shrink-0 shadow-sm shadow-amber-500/25 group-hover:scale-105 transition-transform">
                                                    <BuildingStorefrontIcon class="w-5 h-5" />
                                                </div>
                                                <div class="min-w-0 flex-1">
                                                    <div class="text-xs font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                                                        <span>{{ $t('Become a Seller') }}</span>
                                                        <span class="px-1.5 py-0.5 text-[9px] font-extrabold uppercase rounded bg-amber-500/20 text-amber-700 dark:text-amber-300">Earn</span>
                                                    </div>
                                                    <div class="text-[10.5px] text-slate-500 dark:text-slate-400 truncate">
                                                        {{ $t('Start selling on Shopora today') }}
                                                    </div>
                                                </div>
                                                <ChevronRightIcon class="w-4 h-4 text-amber-600 dark:text-amber-400 group-hover:translate-x-0.5 transition-transform shrink-0" />
                                            </a>
                                        </div>

                                        <!-- Preferences: Language, Currency, Dark Mode in One Row -->
                                        <div class="mt-4 pt-3 border-t border-slate-100 dark:border-slate-800 space-y-2">
                                            <div class="px-1 text-[10px] font-bold uppercase tracking-wider text-slate-400 dark:text-slate-500">
                                                {{ $t('Preferences') }}
                                            </div>

                                            <!-- Row: Language Selector, Currency Selector & Dark Mode Icon Button -->
                                            <div class="flex items-center gap-2">
                                                <!-- Language Selector -->
                                                <Menu as="div" class="relative flex-1 min-w-0">
                                                    <MenuButton
                                                        class="h-9 w-full flex items-center justify-between px-2.5 rounded-xl bg-slate-50 dark:bg-slate-800 border border-slate-200/80 dark:border-slate-700 text-xs font-semibold text-slate-700 dark:text-slate-200 hover:border-primary/40 active:scale-[0.99] transition shadow-xs">
                                                        <span class="truncate">{{ currentLanguageTitle }}</span>
                                                        <ChevronDownIcon class="w-3.5 h-3.5 text-slate-400 shrink-0 ml-1" />
                                                    </MenuButton>

                                                    <transition
                                                        enter-active-class="transition duration-100 ease-out"
                                                        enter-from-class="transform scale-95 opacity-0"
                                                        enter-to-class="transform scale-100 opacity-100"
                                                        leave-active-class="transition duration-75 ease-in"
                                                        leave-from-class="transform scale-100 opacity-100"
                                                        leave-to-class="transform scale-95 opacity-0">
                                                        <MenuItems
                                                            class="absolute bottom-full mb-1.5 left-0 z-30 w-full min-w-[120px] rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 p-1 shadow-xl focus:outline-none origin-bottom-left">
                                                            <MenuItem
                                                                v-for="language in master.languages"
                                                                :key="language.id"
                                                                v-slot="{ active }">
                                                                <button
                                                                    type="button"
                                                                    @click="setCurrentLanguage(language.name)"
                                                                    class="flex w-full items-center justify-between px-2.5 py-1.5 text-xs rounded-lg transition"
                                                                    :class="master.locale === language.name ? 'bg-primary/10 text-primary font-bold' : active ? 'bg-slate-100 dark:bg-slate-700 text-slate-900 dark:text-white' : 'text-slate-600 dark:text-slate-300'">
                                                                    <span>{{ language.title }}</span>
                                                                    <span v-if="master.locale === language.name" class="w-1.5 h-1.5 rounded-full bg-primary" />
                                                                </button>
                                                            </MenuItem>
                                                        </MenuItems>
                                                    </transition>
                                                </Menu>

                                                <!-- Currency Selector -->
                                                <Menu as="div" class="relative flex-1 min-w-0">
                                                    <MenuButton
                                                        class="h-9 w-full flex items-center justify-between px-2.5 rounded-xl bg-slate-50 dark:bg-slate-800 border border-slate-200/80 dark:border-slate-700 text-xs font-semibold text-slate-700 dark:text-slate-200 hover:border-primary/40 active:scale-[0.99] transition shadow-xs">
                                                        <span class="truncate">{{ (master.selectedCurrency?.symbol || '$') + ' ' + (master.selectedCurrency?.name || 'USD') }}</span>
                                                        <ChevronDownIcon class="w-3.5 h-3.5 text-slate-400 shrink-0 ml-1" />
                                                    </MenuButton>

                                                    <transition
                                                        enter-active-class="transition duration-100 ease-out"
                                                        enter-from-class="transform scale-95 opacity-0"
                                                        enter-to-class="transform scale-100 opacity-100"
                                                        leave-active-class="transition duration-75 ease-in"
                                                        leave-from-class="transform scale-100 opacity-100"
                                                        leave-to-class="transform scale-95 opacity-0">
                                                        <MenuItems
                                                            class="absolute bottom-full mb-1.5 right-0 z-30 w-full min-w-[120px] rounded-xl border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 p-1 shadow-xl focus:outline-none origin-bottom-right">
                                                            <MenuItem
                                                                v-for="currency in master.currencies"
                                                                :key="currency.id"
                                                                v-slot="{ active }">
                                                                <button
                                                                    type="button"
                                                                    @click="setCurrentCurrency(currency)"
                                                                    class="flex w-full items-center justify-between px-2.5 py-1.5 text-xs rounded-lg transition"
                                                                    :class="master.selectedCurrency?.id === currency.id ? 'bg-primary/10 text-primary font-bold' : active ? 'bg-slate-100 dark:bg-slate-700 text-slate-900 dark:text-white' : 'text-slate-600 dark:text-slate-300'">
                                                                    <span>{{ currency.symbol }} {{ currency.name }}</span>
                                                                    <span v-if="master.selectedCurrency?.id === currency.id" class="w-1.5 h-1.5 rounded-full bg-primary" />
                                                                </button>
                                                            </MenuItem>
                                                        </MenuItems>
                                                    </transition>
                                                </Menu>

                                                <!-- Dark / Light Mode Simple Icon Button -->
                                                <button
                                                    type="button"
                                                    @click="toggleTheme"
                                                    class="h-9 w-9 shrink-0 flex items-center justify-center rounded-xl bg-slate-50 dark:bg-slate-800 border border-slate-200/80 dark:border-slate-700 text-slate-600 dark:text-slate-300 hover:text-primary dark:hover:text-primary hover:border-primary/40 active:scale-95 transition shadow-xs"
                                                    :title="isDark ? $t('Switch to Light Mode') : $t('Switch to Dark Mode')"
                                                    :aria-label="isDark ? $t('Switch to Light Mode') : $t('Switch to Dark Mode')">
                                                    <SunIcon v-if="isDark" class="w-4 h-4 text-amber-400" />
                                                    <MoonIcon v-else class="w-4 h-4 text-slate-600 dark:text-slate-300" />
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </DialogPanel>
                            </TransitionChild>
                        </div>
                    </div>
                </div>
            </Dialog>
        </TransitionRoot>

        <!-- Logout Confirmation Modal (Mobile Drawer) -->
        <TransitionRoot as="template" :show="logoutModal">
            <Dialog as="div" class="relative z-[100]" style="z-index: 9999;" @close="logoutModal = false">
                <TransitionChild as="template" enter="ease-out duration-300" enter-from="opacity-0" enter-to="opacity-100"
                    leave="ease-in duration-200" leave-from="opacity-100" leave-to="opacity-0">
                    <div class="fixed inset-0 bg-slate-900/60 backdrop-blur-xs transition-opacity" style="z-index: 9999;" />
                </TransitionChild>

                <div class="fixed inset-0 z-[100] w-screen overflow-y-auto" style="z-index: 9999;">
                    <div class="flex min-h-full items-center justify-center p-4 text-center sm:p-0">
                        <TransitionChild as="template" enter="ease-out duration-300"
                            enter-from="opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95"
                            enter-to="opacity-100 translate-y-0 sm:scale-100" leave="ease-in duration-200"
                            leave-from="opacity-100 translate-y-0 sm:scale-100"
                            leave-to="opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95">
                            <DialogPanel
                                class="relative transform overflow-hidden rounded-2xl bg-white dark:bg-slate-800 text-left shadow-2xl ring-1 ring-black/5 transition-all sm:my-8 w-full max-w-sm"
                                style="z-index: 10000;">

                                <button type="button"
                                    class="absolute top-4 right-4 text-slate-400 hover:text-slate-600 dark:hover:text-slate-200 transition-colors"
                                    @click="logoutModal = false">
                                    <XMarkIcon class="w-5 h-5" />
                                </button>

                                <div class="p-6 text-center">
                                    <div class="relative w-16 h-16 mx-auto flex justify-center items-center">
                                        <span class="absolute inset-0 rounded-full bg-red-500/10 animate-ping"></span>
                                        <div class="relative w-14 h-14 rounded-full bg-gradient-to-br from-red-500 to-red-600 flex justify-center items-center shadow-lg shadow-red-500/30 text-white">
                                            <ArrowRightOnRectangleIcon class="w-6 h-6" />
                                        </div>
                                    </div>

                                    <div class="mt-4 text-slate-900 dark:text-white text-xl font-bold">
                                        {{ $t('Log Out') }}?
                                    </div>

                                    <div class="mt-2 text-slate-500 dark:text-slate-400 text-xs font-normal leading-relaxed">
                                        {{ $t('Are you sure you want to log out? You will need to sign in again to access your account') }}.
                                    </div>

                                    <div class="flex justify-between items-center gap-3 mt-6">
                                        <button
                                            class="grow text-slate-700 dark:text-slate-200 text-xs font-semibold py-3 px-4 rounded-xl border border-slate-200 dark:border-slate-700 hover:bg-slate-50 dark:hover:bg-slate-700 transition"
                                            @click="logoutModal = false">
                                            {{ $t('Cancel') }}
                                        </button>

                                        <button
                                            class="grow text-white bg-gradient-to-br from-red-500 to-red-600 text-xs font-semibold py-3 px-4 rounded-xl shadow-md shadow-red-500/30 hover:brightness-105 active:scale-[0.98] transition"
                                            @click="handleLogout">
                                            {{ $t('Yes, Log Out') }}
                                        </button>
                                    </div>
                                </div>
                            </DialogPanel>
                        </TransitionChild>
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
import {
    ArchiveBoxIcon,
    ArrowRightOnRectangleIcon,
    Bars3Icon,
    BuildingStorefrontIcon,
    ChatBubbleLeftRightIcon,
    ChevronDownIcon,
    ChevronRightIcon,
    DocumentTextIcon,
    HeartIcon,
    HomeIcon,
    MoonIcon,
    ShoppingBagIcon,
    ShoppingCartIcon,
    Squares2X2Icon,
    SunIcon,
    TagIcon,
    UserIcon,
    XMarkIcon
} from '@heroicons/vue/24/outline'
import { MagnifyingGlassIcon } from '@heroicons/vue/24/solid'
import { computed, ref, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useToast } from 'vue-toastification'
import AuthUserDropdown from './AuthUserDropdown.vue'
import LoginModal from './LoginModal.vue'
import ShoporaLogo from './ShoporaLogo.vue'

import { useAuth } from '../stores/AuthStore'
import { useBasketStore } from '../stores/BasketStore'
import { useMaster } from '../stores/MasterStore'
import { useTheme } from '../composables/useTheme'
import localization from '../localization'

const route = useRoute();
const router = useRouter();
const basketStore = useBasketStore();
const toast = useToast();

const AuthStore = useAuth();
const master = useMaster();
const { isDark, toggleTheme } = useTheme();
const t = localization.i18n.global.t;

const currentLanguageTitle = computed(() => {
    const lang = master.languages.find(l => l.name === master.locale);
    return lang ? lang.title : 'English';
});

const setCurrentLanguage = (lang) => {
    master.locale = lang;
    localStorage.setItem('locale', lang);
    window.axios.defaults.headers.common['Accept-Language'] = lang;

    const language = master.languages.find(l => l.name === lang);
    if (language) {
        master.langDirection = language.direction || 'ltr';
    }
    localization.fetchLocalizationData();
    window.location.reload();
};

const setCurrentCurrency = (currency) => {
    master.selectedCurrency = currency;
};

const search = ref('');
const selectedCategory = ref('all');
const showSearch = ref(false);
const mobileMenuOpen = ref(false);
const showCategoriesInMenu = ref(false);
const logoutModal = ref(false);

const currentLogo = computed(() => {
    if (isDark.value) {
        return master.darkLogo || '/assets/logo-dark.svg';
    }

    return master.logo || '/assets/logo.svg';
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

const confirmLogout = () => {
    mobileMenuOpen.value = false;
    logoutModal.value = true;
};

const handleLogout = () => {
    logoutModal.value = false;
    mobileMenuOpen.value = false;
    AuthStore.logout();
    basketStore.total = 0;
    basketStore.checkoutProducts = [];
    basketStore.products = [];
    basketStore.address = null;
    basketStore.selectedShopIds = [];
    basketStore.coupon_code = '';
    basketStore.payable_amount = 0;
    basketStore.delivery_charge = 0;
    basketStore.coupon_discount = 0;

    toast.success(t('Logout successfully'), {
        position: master.langDirection === 'rtl' ? "bottom-right" : "bottom-left",
    });
    router.push('/');
};

const isRouteActive = (url) => {
    if (!url) return false;
    if (url === '/') return route.path === '/';
    return route.path === url || route.path.startsWith(url + '/');
};

const getMenuIcon = (name, url) => {
    const n = (name || '').toLowerCase();
    const u = (url || '').toLowerCase();
    if (u === '/' || n.includes('home')) return HomeIcon;
    if (u.includes('product') || n.includes('product')) return ShoppingBagIcon;
    if (u.includes('shop') || n.includes('shop')) return BuildingStorefrontIcon;
    if (u.includes('brand') || n.includes('brand')) return TagIcon;
    if (u.includes('blog') || n.includes('blog') || n.includes('article')) return DocumentTextIcon;
    if (u.includes('contact') || n.includes('contact')) return ChatBubbleLeftRightIcon;
    return Squares2X2Icon;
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
.fade-enter-active,
.fade-leave-active {
    transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
    opacity: 0;
}
</style>
