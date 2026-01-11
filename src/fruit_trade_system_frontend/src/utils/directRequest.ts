// axios实例 用于直连
import axios from 'axios'

// 创建一个专门的RAG请求实例（直连，不经过CDN）
export const directRequest = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || 'https://v4.fruitrade.cn', // 使用直连域名
  timeout: 120000, // 120秒超时
  headers: {
    'Content-Type': 'application/json',
    'X-Request-Source': 'web-client-direct', // 标记为直连请求
    'X-Request-Timestamp': Date.now().toString()
  }
})

// 原有拦截器配置
directRequest.interceptors.request.use(
  async (config: any) => {
    // 不需要去重、缓存等复杂逻辑
    const url = config.url || ''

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
        
    // 添加必要的认证头
    if (!url.includes('/auth/')) {
      const token = localStorage.getItem('token')
      if (token) {
        config.headers.token = token
      }
      
      const userId = localStorage.getItem('userId')
      if (userId) {
        config.headers.userId = userId
      }
    }
    
    return config
  },
  (error) => Promise.reject(error)
)

directRequest.interceptors.response.use(
  (response) => response.data,
  async (error) => {
    // 简化错误处理
    const status = error.response?.status
    
    if (status === 401) {
      // 401处理逻辑
      localStorage.removeItem('token')
      localStorage.removeItem('userInfo')
      localStorage.removeItem('userId')
      
      setTimeout(() => {
        window.location.href = '/#/login'
      }, 300)
    }
    
    return Promise.reject(error)
  }
)