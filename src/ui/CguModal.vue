<script setup lang="ts">
import { computed, ref } from 'vue'
import { t } from '@/i18n'
import { state } from '@/shared'

const STORAGE_KEY = 'cguAccepted'

const checked = ref(false)
const accepted = ref(localStorage.getItem(STORAGE_KEY) === 'true')
const cgus = computed(() => state.config.cgus)
const url = computed(
  () => cgus.value?.lang[state.lang3] ?? cgus.value?.lang.default
)
const visible = computed(
  () =>
    !!cgus.value &&
    !accepted.value &&
    !cgus.value.excludedUrls?.some(excluded =>
      window.location.pathname.startsWith(excluded)
    )
)

function accept() {
  localStorage.setItem(STORAGE_KEY, 'true')
  accepted.value = true
}
</script>
<template>
  <div
    v-if="visible"
    class="fixed inset-0 flex items-center justify-center bg-black/50 z-[2000]"
    role="dialog"
    aria-modal="true"
    aria-labelledby="cgu-title"
  >
    <div class="bg-white rounded-2xl shadow-lg w-[90%] max-w-lg p-6">
      <h2 id="cgu-title" class="text-xl font-bold mb-4 text-center">
        {{ t('cgu.terms') }}
      </h2>
      <p class="mb-4 text-gray-600">
        {{ t('cgu.thanks') }}
        <a
          :href="url"
          target="_blank"
          rel="noopener noreferrer"
          class="text-primary underline"
          >{{ t('cgu.cgu') }}</a
        >
        {{ t('cgu.continue') }}
      </p>
      <label class="flex items-center space-x-2 mb-4">
        <input type="checkbox" v-model="checked" class="h-4 w-4" />
        <span>{{ t('cgu.read') }}</span>
      </label>
      <div class="flex justify-end">
        <button
          class="btn disabled:opacity-50 disabled:pointer-events-none"
          :disabled="!checked"
          @click="accept"
        >
          {{ t('cgu.validate') }}
        </button>
      </div>
    </div>
  </div>
</template>
