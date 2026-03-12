<template>
  <div>
    <h1 class="text-4xl font-bold text-gray-900 dark:text-white mb-4">
      {{ $t('docs.index.title') }}
    </h1>
    <p class="text-xl text-gray-600 dark:text-gray-400 mb-8">
      {{ $t('docs.index.subtitle') }}
    </p>

    <!-- Quick Links -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-12">
      <NuxtLink
        to="/docs/getting-started"
        class="block p-6 bg-white dark:bg-gray-800 rounded-lg shadow hover:shadow-lg transition-shadow border border-gray-200 dark:border-gray-700"
      >
        <div class="flex items-center mb-3">
          <div class="w-10 h-10 bg-primary-100 dark:bg-primary-900 rounded-lg flex items-center justify-center mr-3">
            <svg class="w-6 h-6 text-primary-600 dark:text-primary-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
            </svg>
          </div>
          <h2 class="text-lg font-semibold text-gray-900 dark:text-white">{{ $t('docs.index.quickStart') }}</h2>
        </div>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.quickStartDesc') }}
        </p>
      </NuxtLink>

      <NuxtLink
        to="/docs/core/architecture"
        class="block p-6 bg-white dark:bg-gray-800 rounded-lg shadow hover:shadow-lg transition-shadow border border-gray-200 dark:border-gray-700"
      >
        <div class="flex items-center mb-3">
          <div class="w-10 h-10 bg-green-100 dark:bg-green-900 rounded-lg flex items-center justify-center mr-3">
            <svg class="w-6 h-6 text-green-600 dark:text-green-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
            </svg>
          </div>
          <h2 class="text-lg font-semibold text-gray-900 dark:text-white">{{ $t('docs.index.architecture') }}</h2>
        </div>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.architectureDesc') }}
        </p>
      </NuxtLink>

      <NuxtLink
        to="/docs/systems/skill"
        class="block p-6 bg-white dark:bg-gray-800 rounded-lg shadow hover:shadow-lg transition-shadow border border-gray-200 dark:border-gray-700"
      >
        <div class="flex items-center mb-3">
          <div class="w-10 h-10 bg-purple-100 dark:bg-purple-900 rounded-lg flex items-center justify-center mr-3">
            <svg class="w-6 h-6 text-purple-600 dark:text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
            </svg>
          </div>
          <h2 class="text-lg font-semibold text-gray-900 dark:text-white">{{ $t('docs.index.gameSystems') }}</h2>
        </div>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.gameSystemsDesc') }}
        </p>
      </NuxtLink>

      <NuxtLink
        to="/docs/api/overview"
        class="block p-6 bg-white dark:bg-gray-800 rounded-lg shadow hover:shadow-lg transition-shadow border border-gray-200 dark:border-gray-700"
      >
        <div class="flex items-center mb-3">
          <div class="w-10 h-10 bg-orange-100 dark:bg-orange-900 rounded-lg flex items-center justify-center mr-3">
            <svg class="w-6 h-6 text-orange-600 dark:text-orange-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 20l4-16m4 4l4 4-4 4M6 16l-4-4 4-4" />
            </svg>
          </div>
          <h2 class="text-lg font-semibold text-gray-900 dark:text-white">{{ $t('docs.index.apiReference') }}</h2>
        </div>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.apiReferenceDesc') }}
        </p>
      </NuxtLink>
    </div>

    <!-- Features -->
    <h2 class="text-2xl font-bold text-gray-900 dark:text-white mb-6">{{ $t('docs.index.coreFeatures') }}</h2>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-12">
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.modular.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.modular.description') }}
        </p>
      </div>
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.network.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.network.description') }}
        </p>
      </div>
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.gameSystems.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.gameSystems.description') }}
        </p>
      </div>
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.ai.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.ai.description') }}
        </p>
      </div>
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.storage.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.storage.description') }}
        </p>
      </div>
      <div class="p-4">
        <h3 class="font-semibold text-gray-900 dark:text-white mb-2">{{ $t('docs.index.features.toolchain.title') }}</h3>
        <p class="text-gray-600 dark:text-gray-400 text-sm">
          {{ $t('docs.index.features.toolchain.description') }}
        </p>
      </div>
    </div>

    <!-- Code Example -->
    <h2 class="text-2xl font-bold text-gray-900 dark:text-white mb-6">{{ $t('docs.index.codeExample') }}</h2>
    <div class="bg-gray-900 rounded-lg p-6 mb-8 overflow-x-auto">
      <pre class="text-sm text-gray-300"><code>@AzathothPlugin(
    id = "my-plugin",
    name = "My First Plugin",
    version = "1.0.0"
)
class MyPlugin : AzathothPluginBase() {

    @Inject
    lateinit var skillService: SkillService

    override fun onEnable() {
        logger.info { "Plugin enabled!" }

        // 注册自定义技能
        skillService.registerSkill(FireballSkill())
    }

    override fun onDisable() {
        logger.info { "Plugin disabled!" }
    }
}</code></pre>
    </div>

    <!-- Next Steps -->
    <div class="bg-primary-50 dark:bg-primary-900/20 border border-primary-200 dark:border-primary-800 rounded-lg p-6">
      <h3 class="font-semibold text-primary-900 dark:text-primary-100 mb-2">{{ $t('docs.index.nextSteps') }}</h3>
      <p class="text-primary-800 dark:text-primary-200 mb-4">
        {{ $t('docs.index.nextStepsDesc') }}
      </p>
      <NuxtLink
        to="/docs/getting-started"
        class="inline-flex items-center text-primary-600 dark:text-primary-400 font-medium hover:underline"
      >
        {{ $t('docs.index.getStarted') }}
        <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
        </svg>
      </NuxtLink>
    </div>
  </div>
</template>

<script setup lang="ts">
const { t } = useI18n()

definePageMeta({
  layout: 'docs',
})

useHead({
  title: t('docs.index.title') + ' - Azathoth',
})
</script>
