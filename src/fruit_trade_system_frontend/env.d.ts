/// <reference types="vite/client" />

declare module '*.vue' {
  import type { DefineComponent } from 'vue'
  const component: DefineComponent<{}, {}, any>
  export default component
}

interface ImportMetaEnv {
  readonly VITE_APP_TITLE: string
  readonly VITE_API_BASE_URL: string    // 原CDN域名（用于大多数API）
  readonly VITE_DIRECT_API_URL: string  // 直连域名（用于RAG等特殊接口）
  readonly VITE_DEBUG: string
  readonly VITE_ENABLE_SMART_ROUTING: string // 可选：是否启用智能路由
  readonly VITE_CDN_MONITOR_ENABLED: string  // 可选：是否启用CDN监控
}

interface ImportMeta {
  readonly env: ImportMetaEnv
}