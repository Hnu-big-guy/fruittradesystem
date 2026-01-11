export const appConfig = {
  title: import.meta.env.VITE_APP_TITLE || '智能水果交易系统',
  apiBaseUrl: import.meta.env.VITE_API_BASE_URL || '/',
  isDebug: import.meta.env.VITE_DEBUG === 'true',
}