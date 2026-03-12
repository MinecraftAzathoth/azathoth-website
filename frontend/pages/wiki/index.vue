<template>
  <div class="p-6 lg:p-8 max-w-4xl">
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900 dark:text-white mb-4">
        {{ $t('wiki.index.title') }}
      </h1>
      <p class="text-lg text-gray-600 dark:text-gray-400">
        {{ $t('wiki.index.subtitle') }}
      </p>
    </div>

    <!-- Quick Links -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-8">
      <NuxtLink
        v-for="item in quickLinks"
        :key="item.to"
        :to="item.to"
        class="block p-6 bg-white dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700 hover:border-primary-500 dark:hover:border-primary-500 transition-colors"
      >
        <h3 class="text-lg font-semibold text-gray-900 dark:text-white mb-2">
          {{ item.title }}
        </h3>
        <p class="text-sm text-gray-600 dark:text-gray-400">
          {{ item.description }}
        </p>
      </NuxtLink>
    </div>

    <!-- Getting Started -->
    <div class="prose dark:prose-invert max-w-none">
      <h2>{{ $t('wiki.index.quickStart') }}</h2>
      <p>{{ $t('wiki.index.baseUrlDesc') }}</p>
      <pre><code>https://api.azathoth.dev/v1</code></pre>

      <h3>{{ $t('wiki.index.authentication') }}</h3>
      <p>{{ $t('wiki.index.authDesc') }}</p>
      <pre><code>Authorization: Bearer &lt;access_token&gt;</code></pre>

      <h3>{{ $t('wiki.index.responseFormat') }}</h3>
      <p>{{ $t('wiki.index.responseDesc') }}</p>
      <pre><code>{
  "success": true,
  "data": { ... }
}</code></pre>

      <h3>{{ $t('wiki.index.errorHandling') }}</h3>
      <p>{{ $t('wiki.index.errorDesc') }}</p>
      <pre><code>{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Error description"
  }
}</code></pre>
    </div>
  </div>
</template>

<script setup lang="ts">
const { t } = useI18n()

definePageMeta({
  layout: 'wiki'
})

const quickLinks = computed(() => [
  {
    to: '/wiki/api/auth',
    title: t('wiki.sidebar.auth'),
    description: t('wiki.index.modules.auth')
  },
  {
    to: '/wiki/api/market',
    title: t('wiki.sidebar.market'),
    description: t('wiki.index.modules.market')
  },
  {
    to: '/wiki/api/payment',
    title: t('wiki.sidebar.payment'),
    description: t('wiki.index.modules.payment')
  },
  {
    to: '/wiki/api/generator',
    title: t('wiki.sidebar.generator'),
    description: t('wiki.index.modules.generator')
  },
  {
    to: '/wiki/api/forum',
    title: t('wiki.sidebar.forum'),
    description: t('wiki.index.modules.forum')
  },
  {
    to: '/wiki/api/review',
    title: t('wiki.sidebar.review'),
    description: t('wiki.index.modules.review')
  },
])

useHead({
  title: t('wiki.index.title') + ' - Azathoth',
  meta: [
    { name: 'description', content: t('wiki.index.subtitle') }
  ]
})
</script>

<style scoped>
.prose pre {
  @apply bg-gray-800 text-gray-100 rounded-lg p-4 overflow-x-auto;
}

.prose code {
  @apply text-sm;
}

.prose :not(pre) > code {
  @apply bg-gray-100 dark:bg-gray-800 px-1 py-0.5 rounded text-primary-600 dark:text-primary-400;
}
</style>
