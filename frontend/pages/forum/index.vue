<template>
  <div class="container mx-auto px-4 py-8">
    <div class="flex gap-8">
      <!-- Sidebar -->
      <aside class="hidden lg:block w-64 flex-shrink-0">
        <div class="bg-white dark:bg-gray-800 rounded-lg shadow p-4 sticky top-24">
          <h2 class="font-semibold text-gray-900 dark:text-white mb-4">
            {{ $t('forum.categories') }}
          </h2>
          <nav class="space-y-1">
            <NuxtLink
              to="/forum"
              :class="[
                'block px-3 py-2 rounded-lg transition-colors',
                !route.query.category
                  ? 'bg-primary-50 dark:bg-primary-900/20 text-primary-600'
                  : 'text-gray-600 dark:text-gray-400 hover:bg-gray-50 dark:hover:bg-gray-700'
              ]"
            >
              {{ $t('forum.all') }}
            </NuxtLink>
            <NuxtLink
              v-for="category in categories"
              :key="category.categoryId"
              :to="`/forum?category=${category.categoryId}`"
              :class="[
                'block px-3 py-2 rounded-lg transition-colors',
                route.query.category === category.categoryId
                  ? 'bg-primary-50 dark:bg-primary-900/20 text-primary-600'
                  : 'text-gray-600 dark:text-gray-400 hover:bg-gray-50 dark:hover:bg-gray-700'
              ]"
            >
              {{ category.name }}
            </NuxtLink>
          </nav>
        </div>
      </aside>

      <!-- Main Content -->
      <div class="flex-1">
        <div class="flex items-center justify-between mb-6">
          <h1 class="text-2xl font-bold text-gray-900 dark:text-white">
            {{ $t('forum.title') }}
          </h1>
          <NuxtLink
            v-if="authStore.isAuthenticated"
            to="/forum/new"
            class="px-4 py-2 bg-primary-600 text-white rounded-lg hover:bg-primary-700 transition-colors"
          >
            {{ $t('forum.newPost') }}
          </NuxtLink>
        </div>

        <!-- Sort Tabs -->
        <div class="flex gap-2 mb-6">
          <button
            v-for="sort in sortOptions"
            :key="sort.value"
            @click="currentSort = sort.value"
            :class="[
              'px-4 py-2 rounded-lg text-sm font-medium transition-colors',
              currentSort === sort.value
                ? 'bg-primary-600 text-white'
                : 'bg-white dark:bg-gray-800 text-gray-600 dark:text-gray-400 hover:bg-gray-50 dark:hover:bg-gray-700'
            ]"
          >
            {{ sort.label }}
          </button>
        </div>

        <!-- Posts List -->
        <div class="space-y-4">
          <NuxtLink
            v-for="post in posts"
            :key="post.postId"
            :to="`/forum/${post.postId}`"
            class="block bg-white dark:bg-gray-800 rounded-lg shadow hover:shadow-md transition-shadow p-4"
          >
            <div class="flex items-start gap-4">
              <img
                :src="post.authorAvatar || '/default-avatar.png'"
                :alt="post.authorName"
                class="w-10 h-10 rounded-full"
              />
              <div class="flex-1 min-w-0">
                <div class="flex items-center gap-2 mb-1">
                  <span v-if="post.isPinned" class="px-2 py-0.5 bg-red-100 dark:bg-red-900/20 text-red-600 text-xs rounded">
                    {{ $t('forum.post.pinned') }}
                  </span>
                  <span v-if="post.isFeatured" class="px-2 py-0.5 bg-yellow-100 dark:bg-yellow-900/20 text-yellow-600 text-xs rounded">
                    {{ $t('forum.post.featured') }}
                  </span>
                  <h2 class="font-semibold text-gray-900 dark:text-white truncate">
                    {{ post.title }}
                  </h2>
                </div>
                <div class="flex items-center gap-4 text-sm text-gray-500">
                  <span>{{ post.authorName }}</span>
                  <span>{{ formatDate(post.createdAt) }}</span>
                  <span class="flex items-center">
                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                    {{ post.viewCount }}
                  </span>
                  <span class="flex items-center">
                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
                    </svg>
                    {{ post.replyCount }}
                  </span>
                </div>
              </div>
            </div>
          </NuxtLink>
        </div>

        <!-- Empty State -->
        <div v-if="!posts.length" class="text-center py-20">
          <p class="text-gray-500 dark:text-gray-400">{{ $t('forum.noPosts') }}</p>
        </div>

        <!-- Pagination -->
        <div v-if="totalPages > 1" class="mt-8 flex justify-center">
          <nav class="flex items-center space-x-2">
            <button
              :disabled="currentPage === 1"
              @click="currentPage--"
              class="px-3 py-2 rounded-lg bg-white dark:bg-gray-800 border border-gray-300 dark:border-gray-600 disabled:opacity-50"
            >
              {{ $t('common.previous') }}
            </button>
            <span class="px-4 py-2 text-gray-600 dark:text-gray-300">
              {{ currentPage }} / {{ totalPages }}
            </span>
            <button
              :disabled="currentPage === totalPages"
              @click="currentPage++"
              class="px-3 py-2 rounded-lg bg-white dark:bg-gray-800 border border-gray-300 dark:border-gray-600 disabled:opacity-50"
            >
              {{ $t('common.next') }}
            </button>
          </nav>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ForumCategory, ForumPost } from '~/types'

const { t } = useI18n()
const route = useRoute()
const authStore = useAuthStore()

const currentSort = ref('LATEST')
const currentPage = ref(1)
const totalPages = ref(1)
const loading = ref(true)

const sortOptions = [
  { value: 'LATEST', label: t('forum.latestPosts') },
  { value: 'HOT', label: t('forum.hotPosts') },
]

const categories = ref<ForumCategory[]>([])
const posts = ref<ForumPost[]>([])

const fetchCategories = async () => {
  try {
    const { apiBase } = useRuntimeConfig().public
    const result = await $fetch<{
      success: boolean
      categories: ForumCategory[]
    }>(`${apiBase}/forum/categories`)

    if (result.success) {
      categories.value = result.categories
    }
  } catch (error) {
    console.error('Failed to fetch categories:', error)
  }
}

const fetchPosts = async () => {
  loading.value = true
  try {
    const { apiBase } = useRuntimeConfig().public
    const params = new URLSearchParams()
    params.set('page', currentPage.value.toString())
    params.set('sort', currentSort.value)
    if (route.query.category) {
      params.set('category', route.query.category as string)
    }

    const result = await $fetch<{
      success: boolean
      posts: ForumPost[]
      pagination: { totalPages: number }
    }>(`${apiBase}/forum/posts?${params}`)

    if (result.success) {
      posts.value = result.posts
      totalPages.value = result.pagination.totalPages
    }
  } catch (error) {
    console.error('Failed to fetch posts:', error)
  } finally {
    loading.value = false
  }
}

watch([currentSort, currentPage, () => route.query.category], () => {
  fetchPosts()
})

onMounted(async () => {
  await Promise.all([fetchCategories(), fetchPosts()])
})

const formatDate = (dateStr: string) => {
  const date = new Date(dateStr)
  const now = new Date()
  const diff = now.getTime() - date.getTime()
  const days = Math.floor(diff / (1000 * 60 * 60 * 24))

  if (days === 0) return t('forum.time.today')
  if (days === 1) return t('forum.time.yesterday')
  if (days < 7) return t('forum.time.daysAgo', { days })
  return date.toLocaleDateString()
}

useHead({
  title: t('forum.title') + ' - Azathoth',
})
</script>
