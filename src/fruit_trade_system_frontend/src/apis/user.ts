import request from '../utils/request'
import type { 
  updatePsw,
  verifyStatusRes
 } from '@/types/userType'
export const userApi={
  getUserInfoById:(id:number):Promise<any>=>{
    return request.get(`/user/${id}`)
  },

  updatePassword:(data:updatePsw):Promise<any>=>{
    return request.put(`/user/updatepassword`,data)
  },

  // 用户上传营业执照图片，提交审核 多张图片用逗号分隔
  //res:code:1;message:string;data:null
  updateLicense:(businessLicense:string):Promise<any>=>{
    return request.post(`/user/upload-license`,{businessLicense})
  },

  // 查询当前用户的认证状态和营业执照审核情况
  getVertifyStatus:():Promise<verifyStatusRes>=>{
    return request.get(`/user/verify-status`)
  },
}