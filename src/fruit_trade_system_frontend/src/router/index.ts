import { createRouter, createWebHashHistory } from 'vue-router'
import { setupRouterGuard } from './guard'

// 根据构建类型导入不同的路由
const routes = import.meta.env.VITE_APP_TYPE === 'admin' 
  ? (await import('./admin-routes')).default
  : (await import('./user-routes')).default

const router = createRouter({
  history: createWebHashHistory(),
  routes
})

setupRouterGuard(router)

export default router