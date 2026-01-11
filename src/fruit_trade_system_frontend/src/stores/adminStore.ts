// stores/admin.ts
import { defineStore } from 'pinia'
import { ref } from 'vue'
import { authApi } from '@/apis/auth'
import type { AdminLoginResponse } from '@/types/authType'

export const useAdminStore = defineStore('admin', () => {
  // 状态
  const adminInfo = ref<any | null>(null)
  const adminToken = ref<string>('')
  const isAdminLoggedIn = ref<boolean>(false)

  // ==================== 本地存储初始化 ====================
  const initFromStorage = () => {
    const savedToken = localStorage.getItem('adminToken')
    const savedAdminInfo = localStorage.getItem('adminInfo')
    
    console.log('从本地存储初始化管理员状态')
    console.log('adminToken:', savedToken)
    console.log('adminInfo:', savedAdminInfo)
    
    if (savedToken && savedAdminInfo) {
      try {
        adminToken.value = savedToken
        const parsedInfo = JSON.parse(savedAdminInfo)
        adminInfo.value = parsedInfo
        isAdminLoggedIn.value = true
        console.log('管理员状态恢复成功:', parsedInfo)
      } catch (error) {
        console.error('解析管理员信息失败:', error)
        clearAdmin()
      }
    } else {
      console.log('本地存储中没有管理员信息')
    }
  }

  // ==================== 设置管理员信息 ====================
  const setAdmin = (adminData: any, token: string) => {
    console.log('设置管理员信息:', adminData)
    
    adminInfo.value = {
      username: adminData.username,
      token:token
    }
    
    adminToken.value = token
    isAdminLoggedIn.value = true
    
    // 保存到本地存储
    localStorage.setItem('adminToken', token)
    localStorage.setItem('adminInfo', JSON.stringify(adminInfo.value))
    
    console.log('管理员信息保存完成')
  }

  // ==================== 清除管理员信息 ====================
  const clearAdmin = () => {
    console.log('清除管理员信息')
    
    adminInfo.value = null
    adminToken.value = ''
    isAdminLoggedIn.value = false
    
    // 清除本地存储
    localStorage.removeItem('adminToken')
    localStorage.removeItem('adminInfo')
  }

  // ==================== 管理员登录 ====================
  const login = async (loginData: { account: string, password: string }) => {
    console.log('管理员登录请求:', loginData)
    
    try {
      // 调用后端管理员登录接口
      const response = await authApi.adminLogin(loginData)
      console.log('管理员登录响应:', response)
      
      if (response.code === 1 && response.data) {
        setAdmin(response.data, response.data.token)
      return { 
        success: true, 
        msg: response.msg || '管理员登录成功'
      }
      } else {
        return { 
          success: false, 
          msg: response.msg || '管理员登录失败'
        }
      }
    } catch (error: any) {
      console.error('管理员登录失败:', error)
      return { 
        success: false, 
        msg: error.message || '网络错误，请稍后重试'
      }
    }
  }

  // ==================== 验证管理员 Token ====================
  const validateAdminToken = async (): Promise<boolean> => {
    const storedToken = localStorage.getItem('adminToken')
    if (!storedToken) {
      console.log('未找到管理员 token')
      return false
    }
    
    console.log('验证管理员 token:', storedToken)
    
    
    // 暂时简单验证本地存储中是否有管理员信息
    const savedAdminInfo = localStorage.getItem('adminInfo')
    if (!savedAdminInfo) {
      console.log('未找到管理员信息')
      return false
    }
    
    try {
      const adminInfo = JSON.parse(savedAdminInfo)
      // 可以添加额外的验证逻辑，比如检查token过期时间
      // const isExpired = false // 添加过期检查逻辑
      
      // if (isExpired) {
      //   console.log('管理员 token 已过期')
      //   clearAdmin()
      //   return false
      // }
      
      // 恢复状态
      adminToken.value = storedToken
      adminInfo.value = adminInfo
      isAdminLoggedIn.value = true
      
      console.log('管理员 token 验证成功')
      return true
    } catch (error) {
      console.error('验证管理员 token 失败:', error)
      clearAdmin()
      return false
    }
  }


  // ==================== 登出 ====================
  const logout = async () => {
    console.log('管理员登出')
    
    // 登出接口
    try {
      const token = localStorage.getItem('adminToken')
      if (token) {
        // await fetch('/api/admin/logout', {
        //   method: 'POST',
        //   headers: {
        //     'Authorization': `Bearer ${token}`
        //   }
        // })
      }
    } catch (error) {
      console.error('管理员登出API调用失败:', error)
    } finally {
      clearAdmin()
    }
  }

  // ==================== 管理员信息同步 ====================
  const fetchAdminInfo = async (): Promise<boolean> => {
    try {
      // 如果有获取管理员信息的接口
      // const response = await authApi.getAdminInfo()
      // if (response.code === 1 && response.data) {
      //   adminInfo.value = response.data
      //   localStorage.setItem('adminInfo', JSON.stringify(response.data))
      //   return true
      // }
      // return false
      
      // 暂时从本地存储读取
      const savedAdminInfo = localStorage.getItem('adminInfo')
      if (savedAdminInfo) {
        adminInfo.value = JSON.parse(savedAdminInfo)
        return true
      }
      return false
    } catch (error) {
      console.error('获取管理员信息失败:', error)
      return false
    }
  }

  // 初始化
  initFromStorage()

  return {
    // 状态
    adminInfo,
    adminToken,
    isAdminLoggedIn,
    
    // 方法
    login,
    logout,
    clearAdmin,
    validateAdminToken,
    initFromStorage,
    fetchAdminInfo,
    setAdmin
  }
})