// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  devtools: { enabled: true },

  modules: [
    '@nuxt/content',
    '@nuxt/image',
    '@nuxtjs/i18n',
    '@nuxtjs/tailwindcss',
    '@nuxtjs/color-mode',
    '@pinia/nuxt',
    '@vueuse/nuxt',
  ],

  css: ['~/assets/css/main.css'],

  typescript: {
    strict: true,
  },

  // 运行时配置
  runtimeConfig: {
    public: {
      apiBase: 'https://www.mcwar.cn/api', // 生产环境默认值，本地开发通过 .env 中 NUXT_PUBLIC_API_BASE 覆盖
    },
  },

  colorMode: {
    classSuffix: '',
  },

  i18n: {
    locales: ['zh', 'en'],
    defaultLocale: 'zh',
    vueI18n: './i18n.config.ts',
    bundle: {
      optimizeTranslationDirective: false, // 禁用即将废弃的功能
    },
  },

  nitro: {
    preset: 'node-server',
  },

  app: {
    head: {
      title: 'Azathoth - Minecraft MMORPG Framework',
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        { name: 'description', content: 'Azathoth - A high-performance Minecraft MMORPG server framework' },
        { property: 'og:url', content: 'https://www.mcwar.cn' },
      ],
      link: [
        { rel: 'canonical', href: 'https://www.mcwar.cn' },
      ],
    },
  },

  compatibilityDate: '2024-12-29',
});
