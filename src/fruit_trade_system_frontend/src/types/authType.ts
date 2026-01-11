// 注册请求参数 - 根据文档添加 email 字段
export interface RegisterRequest {
  username: string
  phone: string
  code: string
  password: string
  confirmPassword: string
  email: string  // 添加 email 字段
}
export interface UserInfo{
  id: number;
  // role:string;
  username: string;
  email?: string;
  phone: string;
  token: string;
  avatar?:string;
}
// 登录请求参数
export interface LoginRequest {
  account: string  // 注意：文档中是 account，不是 username
  password: string
}

// 注册响应数据
export interface RegisterResponseData {
  id: number;
  username: string;
  email?: string;
  phone: string;
  token: string;
}

// 注册响应
export interface RegisterResponse {
  code: number;
  msg: string;
  data?: RegisterResponseData;
}

// 登录响应数据
export interface LoginResponseData {
  id: number;  // 注意：文档中是 userId，不是 id
  username: string;
  phone: string;
  token: string;
}

// 登录响应
export interface LoginResponse {
  code: number;
  msg: string;
  data?: LoginResponseData;
}
//管理员
export interface AdminLoginRequest {
  account: string;
  password: string;
}

export interface AdminLoginResponse {
  code: number;
  msg: string;
  data?: {
    token: string;
    username:number
  }
}

export interface ResetPSW{
  phone:string;
  code:string;
  newPassword:string;
  confirmPassword:string
}
