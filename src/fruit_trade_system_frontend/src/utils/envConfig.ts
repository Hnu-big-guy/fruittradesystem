/**
 * 获取环境配置
 */
export const getEnvironmentConfig = () => {
  const { hostname, port, protocol, href } = window.location
  
  // 开发环境检测
  const isLocalhost = hostname === 'localhost' || hostname === '127.0.0.1' || hostname === '0.0.0.0'
  const isDevelopment = import.meta.env.DEV || isLocalhost || hostname.includes('local')
  
  // 获取当前端口
  const currentPort = port || (protocol === 'https:' ? '443' : '80')
  
  if (isDevelopment) {
    // 开发环境：通过端口区分
    const isAdminPort = currentPort === '3001' || currentPort === '8081'
    
    return {
      isDevelopment: true,
      isAdmin: isAdminPort,
      userBaseUrl: 'http://localhost:3000',
      adminBaseUrl: 'http://localhost:3001',
      apiBase: 'http://localhost:8081',
      currentDomain: `${protocol}//${hostname}:${currentPort}`,
      currentPort: currentPort,
      appType: isAdminPort ? 'admin' : 'user' as 'admin' | 'user',
      // 开发环境自动重定向
      autoRedirect: true
    }
  }
  
  // 生产环境：通过域名判断
  const isAdminDomain = hostname === 'admin.example.com' || 
                       hostname.includes('admin.') ||
                       hostname.includes('manage.')
  
  // 从环境变量获取域名，如果没有则使用默认值
  const userDomain = import.meta.env.VITE_USER_DOMAIN || 'https://www.example.com'
  const adminDomain = import.meta.env.VITE_ADMIN_DOMAIN || 'https://admin.example.com'
  
  return {
    isDevelopment: false,
    isAdmin: isAdminDomain,
    userBaseUrl: userDomain,
    adminBaseUrl: adminDomain,
    apiBase: import.meta.env.VITE_API_BASE_URL || '/',
    currentDomain: `${protocol}//${hostname}`,
    currentPort: currentPort,
    appType: isAdminDomain ? 'admin' : 'user' as 'admin' | 'user',
    // 生产环境也开启自动重定向
    autoRedirect: true
  }
}

/**
 * 获取构建时配置
 */
export const getBuildConfig = () => {
  return {
    appType: import.meta.env.VITE_APP_TYPE || 'user',
    isAdminBuild: import.meta.env.VITE_APP_TYPE === 'admin',
    title: import.meta.env.VITE_APP_TITLE || '智能水果交易系统',
    apiBaseUrl: import.meta.env.VITE_API_BASE_URL || '/',
    debug: import.meta.env.VITE_DEBUG === 'true',
    userDomain: import.meta.env.VITE_USER_DOMAIN,
    adminDomain: import.meta.env.VITE_ADMIN_DOMAIN
  }
}

/**
 * 判断是否是管理员路径
 */
export const isAdminPath = (path: string): boolean => {
  const adminPaths = [
    '/admin',
    '/admin-login',
    '/manage',
    '/dashboard',
    '/system',
    '/control'
  ]
  
  return adminPaths.some(adminPath => 
    path.startsWith(adminPath) || 
    path.includes(adminPath + '/')
  )
}