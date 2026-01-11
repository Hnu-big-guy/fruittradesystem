import { getEnvironmentConfig } from './envConfig'

/**
 * 域名重定向管理器
 */
export class DomainRedirectManager {
  private static instance: DomainRedirectManager
  private config: ReturnType<typeof getEnvironmentConfig>

  private constructor() {
    this.config = getEnvironmentConfig()
  }

  static getInstance(): DomainRedirectManager {
    if (!DomainRedirectManager.instance) {
      DomainRedirectManager.instance = new DomainRedirectManager()
    }
    return DomainRedirectManager.instance
  }

  /**
   * 检查是否需要重定向
   */
  shouldRedirectToAdmin(path: string): boolean {
    const adminPaths = ['/admin', '/manage', '/dashboard', '/system']
    const isAdminPath = adminPaths.some(adminPath => path.startsWith(adminPath))
    
    // 如果是管理员路径但在用户域名，需要重定向
    return isAdminPath && !this.config.isAdmin && this.config.autoRedirect
  }

  /**
   * 检查是否需要重定向到用户域名
   */
  shouldRedirectToUser(path: string): boolean {
    const userOnlyPaths = ['/home', '/shop', '/product', '/user']
    const isUserOnlyPath = userOnlyPaths.some(userPath => path.startsWith(userPath))
    
    // 如果是用户专用路径但在管理员域名，需要重定向
    return isUserOnlyPath && this.config.isAdmin && this.config.autoRedirect
  }

  /**
   * 执行重定向
   */
  redirectToAdmin(path: string = '/admin') {
    const targetUrl = `${this.config.adminBaseUrl}${path.startsWith('/') ? '' : '/'}${path}`
    console.log(`[域名重定向] 跳转到管理后台: ${targetUrl}`)
    window.location.href = targetUrl
  }

  /**
   * 重定向到用户端
   */
  redirectToUser(path: string = '/') {
    const targetUrl = `${this.config.userBaseUrl}${path.startsWith('/') ? '' : '/'}${path}`
    console.log(`[域名重定向] 跳转到用户端: ${targetUrl}`)
    window.location.href = targetUrl
  }

  /**
   * 获取正确的API前缀
   */
  getApiPrefix(): string {
    if (this.config.isDevelopment) {
      return ''
    }
    return this.config.isAdmin ? '/admin-api' : '/api'
  }

  /**
   * 检查当前是否在正确的域名
   */
  isInCorrectDomain(): boolean {
    const currentPath = window.location.pathname || window.location.hash.replace('#', '')
    
    if (this.shouldRedirectToAdmin(currentPath)) {
      return false
    }
    
    if (this.shouldRedirectToUser(currentPath)) {
      return false
    }
    
    return true
  }
}

// 快捷访问方法
export const useDomainRedirect = () => DomainRedirectManager.getInstance()