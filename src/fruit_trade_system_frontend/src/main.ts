// 添加开发环境重定向
import { createApp } from 'vue'
import { createPinia } from 'pinia'
import App from './App.vue'
import router from './router'
import ElementPlus from 'element-plus'

// 开发环境重定向逻辑
if (import.meta.env.DEV) {
  // 获取当前路径（注意：哈希路由需要从hash获取）
  const currentPath = window.location.hash ? 
    window.location.hash.substring(1) : 
    window.location.pathname
  
  const isAdminPath = currentPath.startsWith('/admin') || 
                     currentPath === '/admin-login'
  
  // 如果访问管理路径但在用户端口，重定向到管理端口
  if (isAdminPath && window.location.port === '3000') {
    console.log('开发环境：用户端口访问管理页面，跳转到管理端口')
    // 注意：哈希路由必须保留 # 符号
    const hashPath = window.location.hash ? window.location.hash : '#/admin-login'
    window.location.href = `http://localhost:3001${hashPath}`
    // 阻止继续执行
    throw new Error('Redirecting to admin port')
  }
  
  // 如果访问用户路径但在管理端口，重定向到用户端口
  if (!isAdminPath && window.location.port === '3001' && currentPath !== '/') {
    console.log('开发环境：管理端口访问用户页面，跳转到用户端口')
    const hashPath = window.location.hash ? window.location.hash : '#/'
    window.location.href = `http://localhost:3000${hashPath}`
    throw new Error('Redirecting to user port')
  }
}

const app = createApp(App)
const pinia = createPinia()

app.use(pinia)
app.use(router)
app.use(ElementPlus)

//样式
import 'element-plus/dist/index.css'
import '@/assets/css/theme.css'
import '@fortawesome/fontawesome-free/css/all.css'
import '@/assets/css/base.css'
app.mount('#app')