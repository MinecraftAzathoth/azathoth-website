import { defineContentConfig, defineCollection } from '@nuxt/content'

export default defineContentConfig({
  collections: {
    docs: defineCollection({
      type: 'page',
      source: 'docs/**',
    }),
    wiki: defineCollection({
      type: 'page',
      source: 'wiki/**',
    }),
  },
})
