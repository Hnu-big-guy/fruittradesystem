import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { UserInfo } from '../types/authType'
import { authApi } from '../apis/auth'
import { setGlobalUserId, clearGlobalUserId } from '@/utils/globalUserId'
import { requestUtils } from '@/utils/request'
export const useAuthStore = defineStore('auth', () => {
  const userInfo = ref<UserInfo | null>(null)
  const token = ref<string>('')
  const isLoggedIn = ref<boolean>(false)
  // 添加标志位：是否已显示低库存提醒
  const lowStockAlertShown = ref<boolean>(false)

 //改进的 token 验证
const validateToken = async (): Promise<boolean> => {
  const storedToken = localStorage.getItem('token')
  if (!storedToken) {
    console.log('未找到存储的 token')
    return false
  }
  
  // 更新 store 中的 token
  token.value = storedToken
  
  try {
    console.log('正在验证 token...')
    const response = await authApi.getUserInfo()    
    if (response.code === 1 && response.data) {
      // token 有效，更新用户信息
      userInfo.value = response.data
      isLoggedIn.value = true
      localStorage.setItem('userInfo', JSON.stringify(response.data))
      if (response.data.id) {
        setGlobalUserId(response.data.id)
      }
      console.log('Token 验证成功')
      return true
    } else {
      // token 无效
      console.log('Token 验证失败，服务器返回:', response)
      clearUser()
      return false
    }
  } catch (error: any) {
    // 请求失败，token 无效
    console.error('Token 验证请求异常:', error)
    if (error.response?.status === 401) {
      console.log('Token 已过期或无效')
      clearUser()
    }
    return false
  }
}
  // 从 localStorage 恢复状态
  const initFromStorage = async() => {
    const savedToken = localStorage.getItem('token')
    const savedUserInfo = localStorage.getItem('userInfo')
    const savedLowStockAlertShown = localStorage.getItem('lowStockAlertShown')
    
    if (savedToken) {
      token.value = savedToken
      isLoggedIn.value = true
    }
    
    if (savedUserInfo) {
      try {
        userInfo.value = JSON.parse(savedUserInfo)
        // 关键修改：恢复时也更新全局用户ID管理器
        if (userInfo.value?.id) {
          setGlobalUserId(userInfo.value.id)
        }
      } catch (error) {
        console.error('解析 userInfo 失败:', error)
      }
    }
    
    if (savedLowStockAlertShown) {
      lowStockAlertShown.value = JSON.parse(savedLowStockAlertShown)
    }
  }

 // 设置用户信息和 token
const setUser = (userData: UserInfo, userToken: string) => {
  userInfo.value = userData
  token.value = userToken
  isLoggedIn.value = true
  
  // 保存到 localStorage
  localStorage.setItem('token', userToken)
  localStorage.setItem('userInfo', JSON.stringify(userData))
  
  // 关键修复：确保 userId 也被设置
  if (userData.id) {
    localStorage.setItem('id', userData.id.toString())
    localStorage.setItem('userId', userData.id.toString()) // 新增：设置 userId
  }
  setGlobalUserId(userData.id)
}

// 清除用户信息
const clearUser = () => {
  userInfo.value = null
  token.value = ''
  isLoggedIn.value = false
  // 清除低库存提醒标志位
  lowStockAlertShown.value = false
  
  // 清除 localStorage 中的所有相关项
  localStorage.removeItem('token')
  localStorage.removeItem('userInfo')
  localStorage.removeItem('id')
  localStorage.removeItem('userId') // 确保清除 userId
  localStorage.removeItem('previousLicenseStatus')
  localStorage.removeItem('lowStockAlertShown') // 清除标志位
  clearGlobalUserId()
  
  // 调用 requestUtils 清理缓存（需要先导入）
  import('@/utils/request').then(({ requestUtils }) => {
    requestUtils.clearAllCache()
  })
}

  // 注册 - 不自动登录
const register = async (registerData: any) => {
  try {
    const response = await authApi.register(registerData)
    
    if (response.code === 1) {
      // 注册成功，但不要自动登录
      // 只返回成功信息，不调用 setUser
      return { 
        success: true, 
        data: response.data,
        msg: response.msg || '注册成功' 
      }
    } else {
      return { 
        success: false, 
        msg: response.msg || '注册失败' 
      }
    }
  } catch (error: any) {
    console.error('注册请求失败:', error)
    const msg = error.response?.data?.msg || '注册失败，请稍后重试'
    return { 
      success: false, 
      msg 
    }
  }
}
   // 登录方法
   const login = async (loginData: any) => {
    try {
      const response = await authApi.login(loginData)
      if (response.code === 1 && response.data) {
        setUser(response.data, response.data.token)

        const userInfoResponse = await authApi.getUserInfo()
      if (userInfoResponse.code === 1 && userInfoResponse.data) {
        // 更新完整的用户信息
        userInfo.value = userInfoResponse.data
        localStorage.setItem('userInfo', JSON.stringify(userInfoResponse.data))
        setGlobalUserId(userInfoResponse.data.id)
      }
      
        return { success: true, data: response.data }
      } else {
        return { success: false, msg: response.msg }
      }
    } catch (error: any) {
      const msg = error.response?.data?.msg || '登录失败'
      return { success: false, msg }
    }
  }

  // 退出登录
  const logout = async () => {
    try {
      await authApi.logout()
    } catch (error) {
      console.error('退出登录失败:', error)
    } finally {
      clearUser()
    }
  }

  // 更新用户信息
  const updateUserInfo = async (updateData: any): Promise<{ success: boolean; msg: string }> => {
    // 在更新前验证 token 是否有效
    const tokenValid = await validateToken()
    if (!tokenValid) {
      return { 
        success: false, 
        msg: '登录已过期，请重新登录' 
      }
    }
    
    try {
      // 确保包含当前用户ID
    if (!updateData.id && userInfo.value?.id) {
      updateData.id = userInfo.value.id
    }
      console.log('发送更新数据:', updateData)

      const response = await authApi.updateUserInfo(updateData)
      
      if (response.code === 1) {
        // 更新成功后，重新获取用户信息以确保数据一致
        requestUtils.clearCacheForUrl(`/user/info`)
        await fetchUserInfo()
        return { success: true, msg: '更新成功' }
      } else {
        return { success: false, msg: response.msg || '更新失败' }
      }
    } catch (error: any) {
      const msg = error.response?.data?.msg || '更新失败'
      console.error('更新用户信息失败:', error)
      return { success: false, msg }
    }
  }

  // 获取用户信息的方法
  const fetchUserInfo = async (): Promise<boolean> => {
    try {
      const response = await authApi.getUserInfo()
      if (response.code === 1 && response.data) {
        userInfo.value = response.data
        localStorage.setItem('userInfo', JSON.stringify(response.data))
        setGlobalUserId(response.data.id)
        return true
      }
      return false
    } catch (error) {
      console.error('获取用户信息失败:', error)
      return false
    }
  }
  
  // 设置低库存提醒已显示
  const setLowStockAlertShown = () => {
    lowStockAlertShown.value = true
    localStorage.setItem('lowStockAlertShown', JSON.stringify(true))
  }
  
  // 重置低库存提醒标志位
  const resetLowStockAlertShown = () => {
    lowStockAlertShown.value = false
    localStorage.removeItem('lowStockAlertShown')
  }
  
  // 初始化
  initFromStorage()

  return {
    userInfo,
    token,
    isLoggedIn,
    lowStockAlertShown,
    register,
    login,
    logout,
    clearUser,
    validateToken,
    initFromStorage,
    updateUserInfo,
    fetchUserInfo,
    setLowStockAlertShown,
    resetLowStockAlertShown
  }
})