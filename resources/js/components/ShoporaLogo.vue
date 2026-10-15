<template>
    <!-- Custom Uploaded Logo (if configured by admin) -->
    <img
        v-if="isCustom"
        :src="customLogo"
        :alt="alt || 'Logo'"
        :class="imageClass || 'h-full w-auto object-contain'"
        loading="lazy"
    />

    <!-- Interactive Animated Shopora SVG Logo (Full Fitted, No Shadow, Compact Kerning, Cyan Handle) -->
    <div
        v-else
        class="shopora-logo-container select-none cursor-pointer inline-flex items-center"
        :class="wrapperClass"
        @mouseenter="triggerReplay"
        @click="triggerReplay"
    >
        <svg
            :key="animationKey"
            xmlns="http://www.w3.org/2000/svg"
            viewBox="86 42 1076 310"
            class="shopora-svg-element w-auto h-full max-h-full block overflow-visible transition-transform duration-300 group-hover:scale-[1.02]"
            aria-label="Shopora Logo"
            role="img"
        >
            <defs>
                <!-- Cyan Bag Handle Gradient -->
                <linearGradient id="shoporaHandleCyan" x1="0%" y1="0%" x2="100%" y2="100%">
                    <stop offset="0%" stop-color="#38BDF8" />
                    <stop offset="100%" stop-color="#0284C7" />
                </linearGradient>

                <!-- Light Mode Navy Base Gradient -->
                <linearGradient id="shoporaNavyBaseLight" x1="0%" y1="0%" x2="100%" y2="100%">
                    <stop offset="0%" stop-color="#052C52" />
                    <stop offset="100%" stop-color="#021B35" />
                </linearGradient>

                <!-- Light Mode Navy Fold Gradient -->
                <linearGradient id="shoporaNavyFoldLight" x1="0%" y1="0%" x2="80%" y2="100%">
                    <stop offset="0%" stop-color="#0E467B" />
                    <stop offset="60%" stop-color="#07315A" />
                    <stop offset="100%" stop-color="#031D38" />
                </linearGradient>

                <!-- Dark Mode Sapphire Base Gradient -->
                <linearGradient id="shoporaNavyBaseDark" x1="0%" y1="0%" x2="100%" y2="100%">
                    <stop offset="0%" stop-color="#1E40AF" />
                    <stop offset="100%" stop-color="#0F172A" />
                </linearGradient>

                <!-- Dark Mode Sapphire Fold Gradient -->
                <linearGradient id="shoporaNavyFoldDark" x1="0%" y1="0%" x2="80%" y2="100%">
                    <stop offset="0%" stop-color="#38BDF8" />
                    <stop offset="60%" stop-color="#2563EB" />
                    <stop offset="100%" stop-color="#1E3A8A" />
                </linearGradient>

                <!-- Vibrant Pink/Red Base Gradient -->
                <linearGradient id="shoporaPinkBase" x1="0%" y1="0%" x2="100%" y2="100%">
                    <stop offset="0%" stop-color="#FF124A" />
                    <stop offset="100%" stop-color="#D9043D" />
                </linearGradient>

                <!-- 3D Ribbon Pink Fold Gradient -->
                <linearGradient id="shoporaPinkFold" x1="20%" y1="0%" x2="90%" y2="100%">
                    <stop offset="0%" stop-color="#FF2A5B" />
                    <stop offset="55%" stop-color="#E80943" />
                    <stop offset="100%" stop-color="#B50030" />
                </linearGradient>

                <!-- High-gloss Light Sheen Beam -->
                <linearGradient id="shoporaSheenLight" x1="0%" y1="0%" x2="100%" y2="0%">
                    <stop offset="0%" stop-color="#FFFFFF" stop-opacity="0" />
                    <stop offset="50%" stop-color="#FFFFFF" stop-opacity="0.75" />
                    <stop offset="100%" stop-color="#FFFFFF" stop-opacity="0" />
                </linearGradient>

                <!-- Clip Path for the 3D Shopping Bag Body -->
                <clipPath id="shoporaBagBodyClip">
                    <path d="M 108,158 C 110,141 122,130 140,130 L 260,130 C 278,130 290,141 292,158 L 312,292 C 315,310 301,322 282,322 L 118,322 C 99,322 85,310 88,292 Z" />
                </clipPath>
            </defs>

            <!-- Shopping Bag Icon (Clean - No Ground Shadow) -->
            <g id="Shopping-Bag-Icon" class="shopora-bag">
                <!-- Cyan Bag Handle -->
                <path
                    class="shopora-handle"
                    d="M 155,134 L 155,108 C 155,80 175,62 200,62 C 225,62 245,80 245,108 L 245,134 L 263,134 L 263,108 C 263,70 235,44 200,44 C 165,44 137,70 137,108 L 137,134 Z"
                    fill="url(#shoporaHandleCyan)"
                />

                <!-- Clipped 3D Bag Body -->
                <g clip-path="url(#shoporaBagBodyClip)">
                    <!-- Left Side Base Fold -->
                    <path
                        class="shopora-navy-fold shopora-navy-fold-base"
                        d="M 70,120 L 246,130 C 195,156 138,176 138,208 C 138,240 214,252 214,274 C 214,292 172,308 134,322 L 70,330 Z"
                    />

                    <!-- Left Side 3D Ribbon Fold Highlight/Shadow -->
                    <path
                        class="shopora-navy-fold shopora-navy-fold-highlight"
                        d="M 246,130 C 195,156 138,176 138,208 C 138,240 214,252 214,274 C 214,284 198,294 176,304 C 122,286 98,236 105,180 C 110,148 165,134 246,130 Z"
                    />

                    <!-- Right Side Pink Base -->
                    <path
                        class="shopora-pink-fold"
                        d="M 330,120 L 272,130 C 235,148 186,170 186,192 C 186,214 264,228 264,258 C 264,290 214,306 172,322 L 330,330 Z"
                        fill="url(#shoporaPinkBase)"
                    />

                    <!-- Right Side 3D Ribbon Fold Shading -->
                    <path
                        class="shopora-pink-fold"
                        d="M 226,154 C 202,166 186,178 186,192 C 186,214 264,228 264,258 C 264,290 214,306 172,322 L 262,322 C 296,294 300,240 278,198 C 264,172 245,160 226,154 Z"
                        fill="url(#shoporaPinkFold)"
                    />

                    <!-- High-Gloss Specular Sheen Beam Sweeping Across Folds -->
                    <rect
                        class="shopora-sheen"
                        x="60" y="120"
                        width="120" height="220"
                        fill="url(#shoporaSheenLight)"
                        transform="rotate(22 200 220)"
                    />
                </g>
            </g>

            <!-- "Shopora" Typography (Tightly Kerned & Proportioned) -->
            <g id="Typography">
                <!-- "S" (-8px shift, 16px gap from bag) -->
                <g transform="translate(-8, 0)">
                    <path
                        id="letter-S"
                        class="shopora-letter shopora-navy-letter"
                        d="M 468,136 L 398,136 C 363,136 344,154 344,183 C 344,213 367,225 405,235 C 420,239 426,244 426,252 C 426,260 419,264 404,264 L 375,264 C 356,264 343,277 336,304 L 409,304 C 449,304 470,283 470,250 C 470,218 447,205 408,195 C 395,191 391,187 391,180 C 391,173 397,170 410,170 L 436,170 C 453,170 463,157 468,136 Z"
                    />
                </g>

                <!-- "h" (-12px shift) -->
                <g transform="translate(-12, 0)">
                    <path
                        id="letter-h"
                        class="shopora-letter shopora-navy-letter"
                        d="M 482,114 L 516,138 L 516,195 C 526,184 539,179 554,179 C 578,179 592,195 592,223 L 592,304 L 550,304 L 550,234 C 550,220 544,213 534,213 C 524,213 518,220 518,234 L 518,304 L 482,304 Z"
                    />
                </g>

                <!-- "o" (-10px shift) -->
                <g transform="translate(-10, 0)">
                    <path
                        id="letter-o1"
                        class="shopora-letter shopora-navy-letter"
                        d="M 657,179 C 622,179 598,205 598,242 C 598,279 622,305 657,305 C 692,305 716,279 716,242 C 716,205 692,179 657,179 Z M 657,215 C 672,215 681,226 681,242 C 681,258 672,269 657,269 C 642,269 633,258 633,242 C 633,226 642,215 657,215 Z"
                    />
                </g>

                <!-- "p" (+12px shift) -->
                <g transform="translate(12, 0)">
                    <path
                        id="letter-p"
                        class="shopora-letter shopora-navy-letter"
                        d="M 702,350 C 728,347 744,332 744,306 L 744,242 C 744,225 753,214 766,214 C 779,214 788,224 788,241 C 788,257 779,267 766,267 C 759,267 754,264 750,260 L 750,300 C 757,303 766,305 775,305 C 806,305 826,279 826,241 C 826,204 801,179 765,179 C 728,179 702,205 702,244 Z"
                    />
                </g>

                <!-- "o" (+20px shift) -->
                <g transform="translate(20, 0)">
                    <path
                        id="letter-o2"
                        class="shopora-letter shopora-pink-letter"
                        d="M 885,179 C 850,179 826,205 826,242 C 826,279 850,305 885,305 C 920,305 944,279 944,242 C 944,205 920,179 885,179 Z M 885,215 C 900,215 909,226 909,242 C 909,258 900,269 885,269 C 870,269 861,258 861,242 C 861,226 870,215 885,215 Z"
                    />
                </g>

                <!-- "r" (+30px shift) -->
                <g transform="translate(30, 0)">
                    <path
                        id="letter-r"
                        class="shopora-letter shopora-pink-letter"
                        d="M 942,304 L 942,226 C 942,196 958,179 988,179 L 1020,179 L 1002,216 L 992,216 C 984,216 980,221 980,231 L 980,304 Z"
                    />
                </g>

                <!-- "a" (+28px shift, closely tucked under 'r') -->
                <g transform="translate(28, 0)">
                    <path
                        id="letter-a"
                        class="shopora-letter shopora-pink-letter"
                        d="M 1066,181 C 1031,181 1007,206 1007,243 C 1007,280 1030,304 1063,304 L 1080,304 L 1080,269 L 1064,269 C 1050,269 1042,259 1042,243 C 1042,226 1051,216 1065,216 C 1078,216 1085,223 1085,236 L 1085,274 C 1085,293 1099,304 1118,304 L 1125,304 L 1125,235 C 1125,199 1102,181 1066,181 Z"
                    />
                </g>
            </g>
        </svg>
    </div>
</template>

<script setup>
import { ref, computed } from 'vue'

const props = defineProps({
    customLogo: {
        type: String,
        default: null
    },
    alt: {
        type: String,
        default: 'Shopora Logo'
    },
    wrapperClass: {
        type: String,
        default: ''
    },
    imageClass: {
        type: String,
        default: ''
    }
})

const animationKey = ref(0)
let replayCooldown = false

// Check if user uploaded a custom logo via admin panel
const isCustom = computed(() => {
    if (!props.customLogo) return false
    const defaultPaths = [
        'assets/logoWhite.png',
        'assets/logoBlack.png',
        'assets/logo.png',
        'assets/logo.svg',
        'assets/logo-dark.svg'
    ]
    return !defaultPaths.some(p => props.customLogo.includes(p))
})

// Trigger smooth replay on hover/tap
const triggerReplay = () => {
    if (replayCooldown) return
    replayCooldown = true
    animationKey.value++
    setTimeout(() => {
        replayCooldown = false
    }, 1100)
}
</script>

<!-- Global un-scoped styles for infallible dark mode theme adaptation -->
<style>
.dark .shopora-navy-letter {
    fill: #FFFFFF !important;
}

.dark .shopora-pink-letter {
    fill: #FF2A5B !important;
}

.dark .shopora-navy-fold-base {
    fill: url(#shoporaNavyBaseDark) !important;
}

.dark .shopora-navy-fold-highlight {
    fill: url(#shoporaNavyFoldDark) !important;
}
</style>

<style scoped>
/* ==================== BASE THEME COLOR ==================== */
.shopora-navy-letter {
    fill: #0F172A;
    transition: fill 0.25s ease;
}

.shopora-pink-letter {
    fill: #FA0E47;
    transition: fill 0.25s ease;
}

.shopora-navy-fold-base {
    fill: url(#shoporaNavyBaseLight);
}

.shopora-navy-fold-highlight {
    fill: url(#shoporaNavyFoldLight);
}

/* ==================== CINEMATIC REVEAL KEYFRAMES ==================== */
@keyframes bagEntrance {
    0% { transform: scale(0.3) translateY(80px); opacity: 0; }
    60% { transform: scale(1.08) translateY(-8px); opacity: 1; }
    80% { transform: scale(0.97) translateY(3px); }
    100% { transform: scale(1) translateY(0); opacity: 1; }
}

@keyframes handleDrop {
    0% { transform: translateY(-50px) scaleY(0.3); opacity: 0; }
    60% { transform: translateY(5px) scaleY(1.15); opacity: 1; }
    100% { transform: translateY(0) scaleY(1); opacity: 1; }
}

@keyframes foldNavySlide {
    0% { transform: translateX(-45px) scale(0.85); opacity: 0; }
    100% { transform: translateX(0) scale(1); opacity: 1; }
}

@keyframes foldPinkSlide {
    0% { transform: translateX(45px) scale(0.85); opacity: 0; }
    100% { transform: translateX(0) scale(1); opacity: 1; }
}

@keyframes sheenSweep {
    0%, 35% { transform: translateX(-160px) rotate(22deg); opacity: 0; }
    50% { opacity: 0.85; }
    75%, 100% { transform: translateX(450px) rotate(22deg); opacity: 0; }
}

@keyframes letterRevealNavy {
    0% { transform: translateY(60px) scale(0.7); opacity: 0; }
    70% { transform: translateY(-6px) scale(1.05); opacity: 1; }
    100% { transform: translateY(0) scale(1); opacity: 1; }
}

@keyframes letterRevealPink {
    0% { transform: translateY(60px) scale(0.6) rotate(8deg); opacity: 0; }
    65% { transform: translateY(-10px) scale(1.14) rotate(-3deg); opacity: 1; }
    85% { transform: translateY(3px) scale(0.96) rotate(1deg); }
    100% { transform: translateY(0) scale(1) rotate(0deg); opacity: 1; }
}

/* Choreographic Animations */
.shopora-bag {
    transform-origin: 200px 226px;
    animation: bagEntrance 1.1s cubic-bezier(0.34, 1.56, 0.64, 1) both;
}

.shopora-handle {
    transform-origin: 200px 134px;
    animation: handleDrop 0.95s cubic-bezier(0.34, 1.56, 0.64, 1) 0.15s both;
}

.shopora-navy-fold {
    animation: foldNavySlide 0.9s cubic-bezier(0.16, 1, 0.3, 1) 0.22s both;
}

.shopora-pink-fold {
    animation: foldPinkSlide 0.9s cubic-bezier(0.16, 1, 0.3, 1) 0.22s both;
}

.shopora-sheen {
    animation: sheenSweep 2.8s ease-in-out infinite;
}

.shopora-letter {
    transform-origin: center center;
    animation-duration: 0.85s;
    animation-timing-function: cubic-bezier(0.34, 1.56, 0.64, 1);
    animation-fill-mode: both;
}

.shopora-navy-letter {
    animation-name: letterRevealNavy;
}

.shopora-pink-letter {
    animation-name: letterRevealPink;
}

/* Staggered letter delays */
#letter-S  { animation-delay: 0.45s; }
#letter-h  { animation-delay: 0.53s; }
#letter-o1 { animation-delay: 0.61s; }
#letter-p  { animation-delay: 0.69s; }
#letter-o2 { animation-delay: 0.77s; }
#letter-r  { animation-delay: 0.85s; }
#letter-a  { animation-delay: 0.93s; }
</style>
