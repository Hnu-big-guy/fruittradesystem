import axios from 'axios'
import type{ AxiosResponse, InternalAxiosRequestConfig } from 'axios'
import { getEnvironmentConfig } from './envConfig'

// ==================== 类型定义 ====================
interface CacheItem {
  data: any
  timestamp: number
  expiry: number
}

interface PendingRequest {
  controller: AbortController
  timestamp: number
}

interface DedupeItem {
  timestamp: number
  promise: Promise<any>
}

interface PerformanceStats {
  totalRequests: number
  failedRequests: number
  averageResponseTime: number
  startTime: number
}
// ==================== 缓存排除配置 ====================
const NO_CACHE_URLS = [
  // 实时数据接口
  '/order/detail',
  '/admin',

  // 动态数据接口
  '/fruit/ranking',
  '/fruit/ranking/all',
  // 交易相关
  // '/api/order/status',
  
  // 搜索相关
  '/fruit/search',
  
  // 上传相关
  // '/upload',
  
  // 特定不需要缓存的接口
  '/rag/conversations',
  // 使用正则表达式模式
  /^\/order\/.*\/detail$/,
  /^\/api\/.*\/realtime$/,
  /^\/api\/.*\/live$/,
]

// 检查URL是否需要缓存
const shouldCacheRequest = (url: string): boolean => {
  // 如果配置了全局不缓存
  if (url.includes('nocache=true')) {
    return false
  }
  
  // 检查排除列表
  for (const pattern of NO_CACHE_URLS) {
    if (typeof pattern === 'string') {
      if (url.includes(pattern)) {
        return false
      }
    } else if (pattern instanceof RegExp) {
      if (pattern.test(url)) {
        return false
      }
    }
  }
  
  return true
}
// ==================== 全局配置 ====================
const MAX_RETRY_COUNT = 3
const RETRY_DELAY = 1000
const CACHE_DURATION = 60000 // 1分钟缓存

// ==================== 缓存系统 ====================
const responseCache = new Map<string, CacheItem>()

// ==================== 请求队列系统 ====================
const pendingRequests = new Map<string, PendingRequest>()

// ==================== 请求去重 ====================
const requestDeduplication = new Map<string, DedupeItem>()

// ==================== 性能监控 ====================
const performanceStats: PerformanceStats = {
  totalRequests: 0,
  failedRequests: 0,
  averageResponseTime: 0,
  startTime: Date.now()
}

// ==================== 创建 axios 实例 ====================
const request = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || '/',
  timeout: 120000,
  headers: {
    'Content-Type': 'application/json',
    'X-Request-Source': 'web-client',
    'X-Request-Timestamp': Date.now().toString()
  }
})
// 不需要认证的接口列表
const NO_AUTH_URLS = [
  '/auth/login',
  '/auth/register',
  '/auth/code/send', 
  '/auth/password/reset'
]
// ==================== 工具函数 ====================
// 生成请求唯一标识
const generateRequestKey = (config: InternalAxiosRequestConfig): string => {
  const { method, url, params, data } = config
  const sortedParams = params ? Object.keys(params).sort().map(key => `${key}=${params[key]}`).join('&') : ''
  const requestId = `${method?.toUpperCase()}:${url}?${sortedParams}`
  
  // 对于 POST/PUT/PATCH 请求，包含数据哈希
  if (data && ['POST', 'PUT', 'PATCH'].includes(method?.toUpperCase() || '')) {
    try {
      const dataStr = typeof data === 'string' ? data : JSON.stringify(data)
      return `${requestId}:${btoa(dataStr.substring(0, 100))}`
    } catch {
      return requestId
    }
  }
  
  return requestId
}

// 清理过期请求
const cleanupExpiredRequests = () => {
  const now = Date.now()
  for (const [key, value] of pendingRequests.entries()) {
    if (now - value.timestamp > 30000) { // 30秒过期
      pendingRequests.delete(key)
      value.controller.abort()
    }
  }
}

// 清理过期缓存
const cleanupExpiredCache = () => {
  const now = Date.now()
  for (const [key, value] of responseCache.entries()) {
    if (now > value.expiry) {
      responseCache.delete(key)
    }
  }
}
const cleanHeaderValue = (value: any): string => {
  if (value === null || value === undefined) return ''
  
  const str = String(value)
  
  // 检查是否包含非 ISO-8859-1 字符
  const hasNonISO88591 = /[^\x00-\xFF]/.test(str)
  
  if (hasNonISO88591) {
    console.warn('⚠️ 检测到非 ISO-8859-1 字符，正在清理:', str)
    
    // 移除非 ISO-8859-1 字符
    const cleaned = str.replace(/[^\x00-\xFF]/g, '')
    
    console.warn('✅ 清理后:', cleaned)
    return cleaned
  }
  
  return str
}
// 判断当前是否是管理员模式（优化版）
const isAdminMode = (): boolean => {
  // 1. 检查环境配置（最快）
  const config = getEnvironmentConfig()
  if (config.isAdmin) return true
  
  // 2. 检查 localStorage（次之）
  const adminToken = localStorage.getItem('adminToken')
  if (adminToken) return true
  
  // 3. 检查 URL（最慢，放在最后）
  const hash = window.location.hash
  if (hash && hash.includes('/admin')) return true
  
  return false
}

// 获取跳转 URL（带缓存）
const redirectUrlCache = new Map<string, string>()
const getRedirectUrl = (isAdmin: boolean): string => {
  const cacheKey = `redirect:${isAdmin}`
  
  if (redirectUrlCache.has(cacheKey)) {
    return redirectUrlCache.get(cacheKey)!
  }
  
  const config = getEnvironmentConfig()
  const currentHash = window.location.hash.replace('#', '') || (isAdmin ? '/admin' : '/')
  
  let url: string
  if (isAdmin) {
    const baseUrl = config.adminBaseUrl || window.location.origin
    url = `${baseUrl}/#/admin-login?redirect=${encodeURIComponent(currentHash)}&t=${Date.now()}`
  } else {
    const baseUrl = config.userBaseUrl || window.location.origin
    url = `${baseUrl}/#/login?redirect=${encodeURIComponent(currentHash)}&t=${Date.now()}`
  }
  
  redirectUrlCache.set(cacheKey, url)
  return url
}

// 延迟函数
const delay = (ms: number) => new Promise(resolve => setTimeout(resolve, ms))

// ==================== 请求拦截器 ====================
request.interceptors.request.use(
  async (config: InternalAxiosRequestConfig) => {
    const startTime = Date.now()
    const requestKey = generateRequestKey(config)
  
    // 性能统计
    performanceStats.totalRequests++
    
    // 定期清理
    cleanupExpiredRequests()
    cleanupExpiredCache()

    const url = config.url || ''
    const isNoCacheUrl = !shouldCacheRequest(url)
    const isNoAuthUrl = NO_AUTH_URLS.some(noAuthUrl => url.includes(noAuthUrl))
    
    // 1. 检查请求去重（防止重复请求）
    const lastRequest = requestDeduplication.get(requestKey)
    const now = Date.now()
    
    if (lastRequest && now - lastRequest.timestamp < 500) {
      console.log(`🔁 请求去重: ${requestKey}`)
      // 返回缓存的 Promise，而不是取消请求
      return Promise.resolve(lastRequest.promise)
        .then(response => {
          // 返回一个适配器，模拟响应
          return {
            ...config,
            adapter: () => Promise.resolve({
              data: response,
              status: 200,
              statusText: 'OK',
              headers: {},
              config
            })
          } as any
        })
        .catch(() => {
          // 如果缓存的 Promise 失败，继续发送新请求
          return config
        })
    }
    
    // 2. 检查缓存（仅对 GET 请求）
    if (config.method?.toUpperCase() === 'GET' && !isNoCacheUrl) {
      const cached = responseCache.get(requestKey)
      if (cached && Date.now() < cached.expiry) {
        console.log(`💾 缓存命中: ${requestKey}`)
        // 返回缓存数据
        return {
          ...config,
          adapter: () => Promise.resolve({
            data: cached.data,
            status: 200,
            statusText: 'OK',
            headers: {},
            config
          })
        }
      }
    }
    
    // 3. 创建 AbortController 用于取消请求
    const controller = new AbortController()
    config.signal = controller.signal
    
    // 4. 添加到待处理请求列表
    pendingRequests.set(requestKey, {
      controller,
      timestamp: Date.now()
    })
    
    // 5. 创建请求 Promise
    const requestPromise = new Promise<any>((resolve, reject) => {
      // 将在响应拦截器中处理
    })
    
    // 添加到去重列表
    requestDeduplication.set(requestKey, {
      timestamp: now,
      promise: requestPromise
    })
    
    // 6. 设置请求头
    if (!isNoAuthUrl) {
      const isAdmin = isAdminMode()
      
      if (isAdmin) {
        const adminToken = localStorage.getItem('adminToken')
        if (adminToken) {
          config.headers.token = cleanHeaderValue(adminToken)
          config.headers['X-Request-Type'] = 'admin'
        }
      } else {
        const token = localStorage.getItem('token')
        if (token) {
          config.headers.token = cleanHeaderValue(token)
        }
        
        // 添加用户ID到请求头
        const userId = localStorage.getItem('userId')
        if (userId) {
          config.headers.userId = cleanHeaderValue(userId)
        } else {
          // 兼容旧版本
          const userInfoStr = localStorage.getItem('userInfo')
          if (userInfoStr) {
            try {
              const userInfo = JSON.parse(userInfoStr)
              if (userInfo.id) {
                const cleanedUserId = cleanHeaderValue(userInfo.id)
                config.headers.userId = cleanedUserId
                localStorage.setItem('userId', cleanedUserId)
              }
            } catch (error) {
              console.error('解析 userInfo 失败:', error)
            }
          }
        }
      }
    } else {
      // 对于不需要认证的接口，清除可能的认证信息
      console.log(`🔄 不需要认证的接口，跳过添加token: ${url}`)
      delete config.headers.token
      delete config.headers.userId
      delete config.headers.Authorization
      delete config.headers['X-Request-Type']
    }
    
    // 7. 确保所有自定义请求头都是安全的
    const safeHeaders = [
      'X-Request-Source',
      'X-Request-Timestamp',
      'X-Request-Id',
      'X-Request-Start-Time'
    ]
    
    safeHeaders.forEach(header => {
      if (config.headers[header]) {
        config.headers[header] = cleanHeaderValue(config.headers[header])
      }
    })
    
    return config
  },
  (error) => {
    console.error('❌ 请求拦截器错误:', error)
    return Promise.reject(error)
  }
)

// ==================== 响应拦截器 ====================
request.interceptors.response.use(
  (response: AxiosResponse) => {
    const endTime = Date.now()
    const requestKey = generateRequestKey(response.config)
    const startTime = parseInt(response.config.headers['X-Request-Start-Time'] || '0')
    const duration = endTime - startTime
    const url = response.config.url || ''
    const isNoCacheUrl = !shouldCacheRequest(url)
 
    // 更新性能统计
    performanceStats.averageResponseTime = 
      (performanceStats.averageResponseTime * (performanceStats.totalRequests - 1) + duration) / 
      performanceStats.totalRequests
    
    // 清理请求记录
    pendingRequests.delete(requestKey)
    requestDeduplication.delete(requestKey)
    
    // 缓存 GET 响应
    if (response.config.method?.toUpperCase() === 'GET' && !isNoCacheUrl) {
      responseCache.set(requestKey, {
        data: response.data,
        timestamp: Date.now(),
        expiry: Date.now() + CACHE_DURATION
      })
    }
    
    console.log(`✅ 请求成功: ${response.config.url}`, {
      duration: `${duration}ms`,
      status: response.status,
      data: response.data
    })
    
    // 慢请求警告
    // if (duration > 3000) {
    //   console.warn(`⚠️ 慢请求警告: ${response.config.url} 耗时 ${duration}ms`)
    // }
    
    return response.data
  },
  async (error) => {
    const requestKey = error.config ? generateRequestKey(error.config) : 'unknown'
    
    // 清理请求记录
    pendingRequests.delete(requestKey)
    requestDeduplication.delete(requestKey)
    
    // 如果是取消的请求，直接返回
    if (axios.isCancel(error)) {
      console.log(`⏹️ 请求取消: ${requestKey}`)
      return Promise.reject(error)
    }
    
    // 更新失败统计
    performanceStats.failedRequests++
    
    const message = error.response?.data?.message || error.message || '请求失败'
    const status = error.response?.status
    
    console.error(`❌ 请求失败: ${requestKey}`, {
      status,
      message,
      url: error.config?.url
    })
    
    // ==================== 重试逻辑 ====================
    const config = error.config
    if (config && !config.__retryCount) {
      config.__retryCount = 0
    }
    
    // 只对特定错误重试
    const shouldRetry = (
      !status || // 网络错误
      status >= 500 || // 服务器错误
      status === 408 || // 请求超时
      status === 429 // 太多请求
    )
    
    if (config && shouldRetry && config.__retryCount < MAX_RETRY_COUNT) {
      config.__retryCount++
      
      console.log(`🔄 重试请求: ${config.url} (${config.__retryCount}/${MAX_RETRY_COUNT})`)
      
      // 指数退避延迟
      const delayTime = RETRY_DELAY * Math.pow(2, config.__retryCount - 1)
      await delay(delayTime)
      
      // 重试请求
      return request(config)
    }
    
    // ==================== 错误处理 ====================
    // 401 错误处理
    if (status === 401) {
      console.log('🔐 检测到 401 错误，处理登录状态')
      
      const isAdmin = isAdminMode()
      
      // 避免重复跳转
      const currentPath = window.location.hash
      if (currentPath.includes('/login') || currentPath.includes('/admin-login')) {
        console.log('已经在登录页，不再跳转')
        return Promise.reject(error)
      }
      
      // 清除对应的 token
      if (isAdmin) {
        console.log('清除管理员 token 和用户信息')
        localStorage.removeItem('adminToken')
        localStorage.removeItem('adminInfo')
        // 同时清除用户 token，避免混用
        localStorage.removeItem('token')
        localStorage.removeItem('userInfo')
        localStorage.removeItem('userId')
      } else {
        console.log('清除用户 token')
        localStorage.removeItem('token')
        localStorage.removeItem('userInfo')
        localStorage.removeItem('userId')
      }
      
      // 清除所有相关缓存
      responseCache.clear()
      redirectUrlCache.clear()
      pendingRequests.clear()
      requestDeduplication.clear()
      
      // 延迟跳转，避免请求中断
      setTimeout(() => {
        const redirectUrl = getRedirectUrl(isAdmin)
        console.log(`🔄 跳转到登录页: ${redirectUrl}`)
        window.location.href = redirectUrl
      }, 300)
      
      return Promise.reject(new Error('登录已过期，请重新登录'))
    }
    
    // 403 错误处理
    if (status === 403) {
      console.log('🚫 检测到 403 错误，权限不足')
      
      const isAdmin = isAdminMode()
      if (isAdmin) {
        // 管理员权限不足
        localStorage.removeItem('adminToken')
        localStorage.removeItem('adminInfo')
        
        setTimeout(() => {
          const redirectUrl = getRedirectUrl(true)
          window.location.href = redirectUrl
        }, 300)
      }
      
      return Promise.reject(new Error('权限不足，无法访问'))
    }
    
    // 网络错误处理
    if (!status) {
      console.error('🌐 网络错误，请检查网络连接')
      return Promise.reject(new Error('网络连接失败，请检查网络设置'))
    }
    
    // 其他错误
    return Promise.reject(error)
  }
)

// ==================== 导出扩展功能 ====================
export const requestUtils = {
  // 清除所有缓存
  clearAllCache: () => {
    responseCache.clear()
    redirectUrlCache.clear()
    console.log('🧹 所有缓存已清除')
  },
  
  // 清除指定 URL 的缓存
  clearCacheForUrl: (urlPattern: string | RegExp) => {
    for (const [key] of responseCache.entries()) {
      if (typeof urlPattern === 'string' && key.includes(urlPattern)) {
        responseCache.delete(key)
      } else if (urlPattern instanceof RegExp && urlPattern.test(key)) {
        responseCache.delete(key)
      }
    }
    console.log(`🧹 已清除匹配 ${urlPattern} 的缓存`)
  },
  
  // 获取性能统计
  getPerformanceStats: () => {
    const uptime = Date.now() - performanceStats.startTime
    const successRate = performanceStats.totalRequests > 0 
      ? ((performanceStats.totalRequests - performanceStats.failedRequests) / performanceStats.totalRequests * 100).toFixed(2) + '%'
      : '0.00%'
      
    return {
      ...performanceStats,
      uptime,
      successRate,
      uptimeFormatted: `${Math.floor(uptime / 3600000)}h ${Math.floor((uptime % 3600000) / 60000)}m`
    }
  },
  
  // 取消所有进行中的请求
  cancelAllPendingRequests: () => {
    let cancelledCount = 0
    for (const [key, { controller }] of pendingRequests.entries()) {
      controller.abort()
      pendingRequests.delete(key)
      requestDeduplication.delete(key)
      cancelledCount++
    }
    console.log(`⏹️ 已取消 ${cancelledCount} 个进行中的请求`)
  },
  
  // 预加载 URL
  preloadUrl: async (url: string, method = 'GET', data?: any) => {
    try {
      const requestKey = generateRequestKey({ method, url, data } as InternalAxiosRequestConfig)
      
      // 检查缓存
      const cached = responseCache.get(requestKey)
      if (cached && Date.now() < cached.expiry) {
        return cached.data
      }
      
      // 发送预加载请求（低优先级）
      const controller = new AbortController()
      const requestPromise = request({
        url,
        method,
        data,
        signal: controller.signal,
        headers: {
          'X-Preload': 'true'
        }
      })
      
      // 添加到缓存（即使还没完成）
      responseCache.set(requestKey, {
        data: null,
        timestamp: Date.now(),
        expiry: Date.now() + CACHE_DURATION
      })
      
      // 5秒后取消预加载
      setTimeout(() => controller.abort(), 5000)
      
      return await requestPromise
    } catch (error) {
      // 预加载失败是正常的
      return null
    }
  }
}

// ==================== 默认导出 ====================
export default request