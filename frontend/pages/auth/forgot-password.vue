<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-50 dark:bg-gray-900 py-12 px-4">
    <div class="max-w-md w-full">
      <div class="text-center mb-8">
        <NuxtLink to="/" class="inline-block">
          <img src="/logo.svg" alt="Azathoth" class="h-12 mx-auto" />
        </NuxtLink>
        <h1 class="mt-6 text-3xl font-bold text-gray-900 dark:text-white">
          {{ $t('auth.forgotPassword.title') }}
        </h1>
        <p class="mt-2 text-gray-600 dark:text-gray-400">
          {{ $t('auth.forgotPassword.description') }}
        </p>
      </div>

      <div class="bg-white dark:bg-gray-800 rounded-lg shadow p-8">
        <form v-if="!submitted" @submit.prevent="handleSubmit" class="space-y-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
              {{ $t('auth.forgotPassword.email') }}
            </label>
            <input
              v-model="email"
              type="email"
              required
              class="w-full px-4 py-2 border border-gray-300 dark:border-gray-600 rounded-lg bg-white dark:bg-gray-700 text-gray-900 dark:text-white focus:ring-2 focus:ring-primary-500"
            />
          </div>

          <div v-if="error" class="p-3 bg-red-50 dark:bg-red-900/20 text-red-600 dark:text-red-400 rounded-lg text-sm">
            {{ error }}
          </div>

          <button
            type="submit"
            :disabled="loading"
            class="w-full py-3 bg-primary-600 text-white rounded-lg font-semibold hover:bg-primary-700 disabled:opacity-50 transition-colors"
          >
            <span v-if="loading">{{ $t('common.loading') }}</span>
            <span v-else>{{ $t('auth.forgotPassword.submit') }}</span>
          </button>
        </form>

        <div v-else class="text-center py-4">
          <svg class="w-16 h-16 text-green-500 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <p class="text-gray-700 dark:text-gray-300">
            {{ $t('auth.forgotPassword.sent') }}
          </p>
        </div>

        <p class="mt-6 text-center text-sm text-gray-600 dark:text-gray-400">
          <NuxtLink to="/auth/login" class="text-primary-600 hover:underline">
            {{ $t('auth.forgotPassword.backToLogin') }}
          </NuxtLink>
        </p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  layout: false
})

const { t } = useI18n()

const email = ref('')
const loading = ref(false)
const error = ref('')
const submitted = ref(false)

const handleSubmit = async () => {
  error.value = ''
  loading.value = true

  try {
    const { apiBase } = useRuntimeConfig().public
    await $fetch(`${apiBase}/auth/forgot-password`, {
      method: 'POST',
      body: { email: email.value },
    })
    submitted.value = true
  } catch (e: any) {
    error.value = e?.data?.message || t('auth.forgotPassword.error')
  } finally {
    loading.value = false
  }
}

useHead({
  title: t('auth.forgotPassword.title') + ' - Azathoth',
})
</script>
