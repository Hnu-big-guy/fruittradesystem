import type { Router } from 'vue-router'
import { useAuthStore } from '@/stores/authStore'
import { useAdminStore } from '@/stores/adminStore'
import { useDomainRedirect } from '@/utils/domainRedirect'

// 白名单 - 不需要登录就可以访问的路由
const whiteList = ['/', '/register', '/login', '/admin-login']

export function setupRouterGuard(router: Router) {
  const domainRedirect = useDomainRedirect()
  
  // 全局前置守卫
  router.beforeEach(async (to, from, next) => {
    const authStore = useAuthStore()
    const adminStore = useAdminStore()
    
    console.log('路由守卫: 从', from.path, '到', to.path)
    console.log('用户登录状态:', authStore.isLoggedIn)
    console.log('管理员登录状态:', adminStore.isAdminLoggedIn)
    console.log('路由元信息:', to.meta)

    // ==================== 域名重定向检查 ====================
    // 1. 检查是否在正确的域名访问当前路径
    if (import.meta.env.PROD) {
      // 生产环境严格检查域名
      if (domainRedirect.shouldRedirectToAdmin(to.path)) {
        console.log('域名重定向: 用户域名访问管理员路径，跳转到管理后台')
        domainRedirect.redirectToAdmin(to.fullPath)
        return
      }
      
      if (domainRedirect.shouldRedirectToUser(to.path)) {
        console.log('域名重定向: 管理域名访问用户路径，跳转到用户端')
        domainRedirect.redirectToUser(to.fullPath)
        return
      }
    } else {
      // 开发环境：检查端口是否匹配
      const config = getEnvironmentConfig()
      const isAdminPath = to.path.startsWith('/admin')
      
      if (isAdminPath && !config.isAdmin && config.autoRedirect) {
        console.log('开发环境重定向: 用户端口访问管理路径，跳转到管理端口')
        domainRedirect.redirectToAdmin(to.fullPath)
        return
      }
      
      // 如果是管理端口访问非管理路径，可以选择跳回用户端口
      if (config.isAdmin && !isAdminPath && 
          !to.path.startsWith('/admin-login') && config.autoRedirect) {
        console.log('开发环境重定向: 管理端口访问用户路径，建议跳转到用户端口')
        // 这里可以选择跳转或只是警告
        // domainRedirect.redirectToUser(to.fullPath)
        // return
      }
    }

    // ==================== 管理员路由检查 ====================
    if (to.meta.requiresAdmin) {
      console.log('检查管理员权限...')
      
      // 开发环境特殊处理：如果不是管理员端口，先重定向
      if (import.meta.env.DEV && !getEnvironmentConfig().isAdmin) {
        console.log('开发环境：非管理员端口访问管理员路由，先重定向')
        domainRedirect.redirectToAdmin(to.fullPath)
        return
      }
      
      const adminToken = localStorage.getItem('adminToken')
      // 1. 检查是否有管理员token
      if (!adminToken) {
        console.log('未找到管理员token，跳转到登录页')
        next({
          path: '/admin-login',
          query: { 
            redirect: to.fullPath,
            admin: 'true'  // 标记为管理员登录
          }
        })
        return
      }
      
      // 2. 有token但store中未登录（可能是页面刷新）
      if (!adminStore.isAdminLoggedIn) {
        try {
          console.log('检测到管理员token但未登录，正在验证...')
          
          // 直接检查localStorage中是否有adminInfo
          const adminInfoStr = localStorage.getItem('adminInfo')
          if (adminInfoStr) {
            try {
              const adminInfo = JSON.parse(adminInfoStr)
              adminStore.setAdmin(adminInfo, adminToken)
              console.log('管理员信息恢复成功')
            } catch (error) {
              console.error('解析管理员信息失败:', error)
              adminStore.clearAdmin()
              next({
                path: '/admin-login',
                query: { 
                  redirect: to.fullPath,
                  admin: 'true'
                }
              })
              return
            }
          } else {
            // 没有管理员信息，需要重新登录
            adminStore.clearAdmin()
            next({
              path: '/admin-login',
              query: { 
                redirect: to.fullPath,
                admin: 'true'
              }
            })
            return
          }
        } catch (error) {
          console.error('管理员token验证异常:', error)
          adminStore.clearAdmin()
          next({
            path: '/admin-login',
            query: { 
              redirect: to.fullPath,
              admin: 'true'
            }
          })
          return
        }
      }
      
      // 3. 已经验证过，直接放行
      console.log('管理员权限验证通过，放行')
      next()
      return
    }

    // ==================== 普通用户路由检查 ====================
    if (to.meta.requiresAuth) {
      console.log('检查普通用户权限...')
      
      const token = localStorage.getItem('token')
      
      if (!token) {
        // 没有 token，跳转到登录页
        console.log('未找到用户token，跳转到登录页')
        next({
          path: '/login',
          query: { redirect: to.fullPath }
        })
        return
      }
      
      // 有 token，但前端登录状态为 false（可能是页面刷新）
      if (!authStore.isLoggedIn) {
        try {
          console.log('检测到用户token但未登录，正在验证token...')
          const isValid = await authStore.validateToken()
          
          if (isValid) {
            console.log('用户Token验证成功，放行')
            next()
            return
          } else {
            console.log('用户Token验证失败，跳转到登录页')
            next({
              path: '/login',
              query: { redirect: to.fullPath }
            })
            return
          }
        } catch (error) {
          console.error('用户Token验证异常:', error)
          next({
            path: '/login',
            query: { redirect: to.fullPath }
          })
          return
        }
      }
      
      // 已经验证过，直接放行
      console.log('用户已登录，放行')
      next()
      return
    }

    // ==================== 防止已登录用户访问登录页 ====================
    // 检查是否已登录（两种身份任一登录）
    const isUserLoggedIn = authStore.isLoggedIn
    const isAdminLoggedIn = adminStore.isAdminLoggedIn
    
    if ((isUserLoggedIn) && (to.path === '/login' || to.path === '/register')) {
      console.log('已登录用户尝试访问登录页，重定向到对应首页')
      
      // 根据当前域名跳转到正确首页
      if (getEnvironmentConfig().isAdmin) {
        next('/admin')
      } else {
        next('/welcome')
      }
      return
    } else if ((isAdminLoggedIn) && (to.path === '/admin-login')) {
      console.log('已登录管理员尝试访问登录页，重定向到对应首页')
      next('/admin')
      return
    }

    // ==================== 其他情况直接放行 ====================
    next()
  })

  // 全局后置钩子 - 可用于页面标题设置等
  router.afterEach((to) => {
    // 设置页面标题
    if (to.meta.title) {
      document.title = to.meta.title as string
    } else {
      // 根据当前域名显示不同标题
      const config = getEnvironmentConfig()
      document.title = config.isAdmin ? 
        '水果交易系统(管理后台)' : 
        '水果交易系统'
    }
  })
}

// 需要导入的函数
import { getEnvironmentConfig } from '@/utils/envConfig'