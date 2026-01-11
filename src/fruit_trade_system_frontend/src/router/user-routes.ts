import type { RouteRecordRaw } from 'vue-router'
// 管理员系统的路由前缀（用于判断是否属于管理员系统）
const ADMIN_ROUTES = [
  '/admin',
  '/admin-login',
  '/admin/',
  '/admin/users',
  '/admin/aftersales',
  '/admin/shop-apply'
]
const userRoutes: RouteRecordRaw[] = [
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/auth/Register.vue'),
    meta: { title: '注册' },
  },
  {
    path: '/page/cart',
    name: 'Cart',
    component: () => import('../views/cart/Cart.vue'),
    meta: { title: '购物车', requiresAuth: true },
  },
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/auth/Login.vue'),
    meta: { title: '登录' },
  },
  {
    path: '/reset-password',
    name: 'Reset-password',
    component: () => import('../views/auth/ResetPassword.vue'),
    meta: { title: '找回密码' },
  },
  {
    path: '/',
    name: 'RecordDescription',
    component: () => import('../views/welcome/RecordDescription.vue'),
    meta: { title: '学习成果展示' },
  },
  {
    path: '/welcome',
    name: 'Welcome',
    component: () => import('../views/welcome/Welcome.vue'),
    meta: { title: '欢迎~~~' },
  },
  {
    path: '/ai-services',
    name: 'ai-services',
    component: () => import('@/views/ai/AIServicesView.vue')
  },
  {
    path: '/search',
    name: 'Search',
    component: () => import('@/views/search/SearchPage.vue'),
    meta: {title: '商品搜索',requiresAuth: true}
  },
  {
    path: '/chart',
    name: 'Chart',
    component: () => import('../views/sell/Chart.vue'),
    meta: { title: '数据分析',requiresAuth: true },
  },
  {
    path: '/settle',
    name: '/Settle',
    component: () => import('../views/pay/SettlePage.vue'),
    meta: { title: '支付', requiresAuth: true },
  },
  {
    path: '/shop/:id',
    name: 'Shop',
    component: () => import('../views/shop/Shop.vue'),
    meta: { title: '店铺', requiresAuth: true },
  },
  {
    path: '/rank',
    name: 'Rank',
    component: () => import('../views/rank/Rank.vue'),
    meta: { title: '排行榜', requiresAuth: true },
  },
  {
    path: '/classify',
    name: '/Classify',
    component: () => import('../views/product/categories/ClassifyPage.vue'),
    meta: { title: '分类', requiresAuth: true },
  },
  {
    path: '/home',
    name: 'Home',
    component: () => import('../views/home/Index.vue'),
    meta: { title: '水果驿站、新鲜、优质、极速',requiresAuth: true }
  },
  {
    path: '/sell',
    name: 'Sell',
    component: () => import('@/views/sell/Sell.vue'),
    meta: { title: '出售', requiresAuth: true },
  },
  {
    path: '/detail/:id',
    name: 'Detail',
    component: () => import('@/views/product/Detail.vue'),
    meta: { title: '商品详情', requiresAuth: true },
  },
  {
    path:'/knowledge',
    name:'Knowledge',
    component:()=>import('../views/knowledge/Knowledge.vue'),
    meta: { title: '每日知识', requiresAuth: true },
  },
  {
    path: '/page/order',
    name: 'Order',
    component: () => import('@/views/user/orders/Order.vue'),
    meta: { title: '订单', requiresAuth: true },
  },
  {
    path: '/page/ai',
    name: 'AI',
    component: () => import('@/views/ai/Index.vue'),
    meta: {
      requiresAuth: true,
      title: '果宝AI助手'
    }
  },
  {
    path:'/my',
    name:'My',
    component:()=>import('../views/user/Mylayout.vue'),
    meta: { 
      title: '个人中心', 
      requiresAuth: true 
    },
    children:[
      {
        path: 'info',
        name: 'Myinfo',
        component: () => import('@/views/user/infor/Myinfo.vue')
      },
      {
        path: 'discount',
        name: 'Mydiscount',
        component: () => import('@/views/user/discount/Mydiscount.vue')
      },
      {
        path: 'psw',
        name: 'Mypsw',
        component: () => import('@/views/user/mypsw/Mypsw.vue')
      },
      {
        path: 'shop',
        name: 'Myshop',
        component: () => import('@/views/user/shop/Myshop.vue')
      },
      {
        path: 'sale-after',
        name: 'Myafter',
        component: () => import('@/views/user/after-sale/Myafter.vue')
      },
      {
        path:'comment',
        name:'Mycomment',
        component:()=>import('@/views/user/comments/Mycomment.vue')
      },
      {
        path:'follow',
        name:'Myfollow',
        component:()=>import('@/views/user/follow/Myfollow.vue')
      },
      {
        path:'favorite',
        name:'Myfavorites',
        component:()=>import('@/views/user/favorites/MyFavorites.vue')
      },
      {
        path:'address',
        name:'Myaddress',
        component:()=>import('@/views/user/address/Myaddress.vue')
      }
    ]
  },
  {
    path:'/inventory',
    name:'Myinventory',
    component:()=>import('@/views/user/inventory/Myinventory.vue'),
    meta: { title: '库存', requiresAuth: true },
  },
  {
    path: '/payment',
    name: 'Payment',
    component: () => import('@/views/pay/PaymentPage.vue'),
    meta: {title: '支付',requiresAuth: true}
  },
  {
    path: '/payment/:orderNo',
    name: 'PaymentDetail',
    component: () => import('@/views/pay/PaymentPage.vue'),
    meta: { requiresAuth: true }
  },
  // 用户端不包含管理员路由，如果访问则跳转到管理员域名
  {
    path: '/:pathMatch(.*)*',
    name: 'UserNotFound',
    component: () => import('../views/errors/UserNotFound.vue'),
    meta: { title: '页面未找到' }
  }
]
// 判断路径是否属于管理员系统
export function isAdminRoute(path: string): boolean {
  return ADMIN_ROUTES.some(adminPath => 
    adminPath === path || path.startsWith(adminPath + '/')
  )
}

export default userRoutes