import type { RouteRecordRaw } from 'vue-router'
// 用户系统的路由前缀（用于判断是否属于用户系统）
const USER_ROUTES = [
  '/register',
  '/login',
  '/home',
  '/cart',
  '/shop',
  '/detail',
  '/search',
  '/payment',
  '/my',
  '/ai-services',
  '/chart',
  '/settle',
  '/rank',
  '/classify',
  '/sell',
  '/knowledge',
  '/inventory',
  '/reset-password'
]
const adminRoutes: RouteRecordRaw[] = [
  // 根路径重定向到登录页
  {
    path: '/',
    name: 'AdminRoot',
    redirect: '/admin-login'
  },
  {
    path: '/admin-login',
    name: 'AdminLogin',
    component: () => import('../views/auth/AdminLogin.vue'),
    meta: {
      title: '管理员登录 - 水果驿站',
      layout: 'empty'
    }
  },
  {
    path: '/admin',
    name: 'Admin',
    component: () => import('../views/admin/AdminLayout.vue'),
    meta: { 
      title: '管理员控制台',
      requiresAdmin: true,
      layout: 'admin'
    },
    children: [
      {
        path: '',
        name: 'AdminWelcome',
        component: () => import('@/views/admin/AdminWelcome.vue'),
        meta: { title: '欢迎使用管理后台' }
      },
      {
        path: 'users',
        name: 'AdminUsers',
        component: () => import('@/views/admin/usermanage/AdminUserManagement.vue'),
        meta: { title: '用户管理' }
      },
      {
        path: 'aftersales',
        name: 'AdminAftesales',
        component: () => import('@/views/admin/aftersale/AfterSalesReview.vue'),
        meta: { title: '售后审核' }
      },
      {
        path:'shop-apply',
        name:'Shopapply',
        component:() => import('@/views/admin/shopapply/AdminShopApply.vue'),
        meta: {title: '店铺审核'}
      }
    ]
  },
  // 管理员端不包含用户路由，如果访问则跳转到用户域名
  {
    path: '/:pathMatch(.*)*',
    name: 'AdminNotFound',
    component: () => import('../views/errors/AdminNotFound.vue'),
    meta: { title: '页面未找到' }
  }
]
// 判断路径是否属于用户系统
export function isUserRoute(path: string): boolean {
  return USER_ROUTES.some(userPath => 
    userPath === path || path.startsWith(userPath + '/')
  )
}

export default adminRoutes