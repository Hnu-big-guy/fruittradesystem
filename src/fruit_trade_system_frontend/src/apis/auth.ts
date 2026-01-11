import request from '../utils/request'
import type { 
  RegisterRequest, 
  RegisterResponse, 
  LoginRequest,
  LoginResponse,
  AdminLoginRequest, 
  AdminLoginResponse,
  ResetPSW
} from '../types/authType'
// 用户认证相关 API
export const authApi = {
  // 用户注册
  register: (data: RegisterRequest): Promise<RegisterResponse> => {
    return request.post('/auth/register', data)
  },
  // 用户登录
  login: (data: LoginRequest): Promise<LoginResponse> => {
    return request.post('/auth/login', data)
  },
  
  // 发送短信验证码
  sendSmsCode: (phone: string): Promise<any> => {
    return request.post('/auth/code/send', { phone })
  },
  resetPassword:(data:ResetPSW): Promise<any>=>{
    return request.post('/auth/password/reset',data)
  },
  // 获取用户信息
  getUserInfo: (): Promise<any> => {
    return request.get('/user/info')
  },

  // 更新用户信息
  updateUserInfo: (userData: any): Promise<any> => {
    return request.put('/user/update', userData)
  },
  // 添加管理员登录
  adminLogin: (data: AdminLoginRequest): Promise<AdminLoginResponse> => {
    return request.post('/admin/login', data)
  },
  // 退出登录
  logout: (): Promise<any> => {
    return request.post('/auth/logout')
  }
}