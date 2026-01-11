// 管理员功能模块：1.用户管理 2.售后处理

import request from '@/utils/request'
import type{
  customerASListRes
}
from '@/types/afterSaleType'

import type{
  adminHandleData,
  adminHandleRes,
  allUsersRes,
  userDetailRes,
  statisRes,
  LicenseListRes,
  handleLicense
}
from '@/types/adminType'

// =====售后处理=====

export const adminApi = {
  // 获取所有待管理员审核的售后申请（status=2）
  getAllAS:():Promise<customerASListRes>=>{
    return request.get(`/admin/after-sale/pending`)
  },

  // 获取所有售后列表（按状态筛选，无状态则所有）
  getCustomerASList: (status?: number): Promise<customerASListRes> => {
    const params: any = {}
    if (status !== undefined) {
      params.status = status
    }
    return request.get('/admin/after-sale/list', { params })
  },

  // 管理员审核售后
  handleAS:(data:adminHandleData):Promise<adminHandleRes>=>{
    return request.post(`/admin/after-sale/audit`,data)
  },

  // =====用户管理=====

  // 获取系统中所有用户的列表信息
  getAllUsers:():Promise<allUsersRes>=>{
    return request.get(`/admin/users`)
  },

  // 根据用户ID查询用户详细信息
  getUserDetail:(id:number):Promise<userDetailRes>=>{
    return request.get(`/admin/user/${id}`)
  },

  // 删除指定ID的用户
  deleteUser:(id:number):Promise<any>=>{
    return request.delete(`/admin/user/${id}`)
  },

  // 解封指定ID的用户，将status设置为1（正常状态）
  unBanUser:(id:number):Promise<any>=>{
    return request.put(`/admin/user/${id}/unban`)
  },

  // 封禁指定ID的用户，将status设置为0（禁用状态）
  banUser:(id:number):Promise<any>=>{
    return request.put(`/admin/user/${id}/ban`)
  },

  // 获取统计数据
  getData:():Promise<statisRes>=>{
    return request.get(`/admin/all`)
  },

  // =====店铺申请=====

  // 获取所有状态为”审核中”的营业执照申请
  getPendingLicense:():Promise<LicenseListRes>=>{
    return request.get(`/admin/license/pending`)
  },

  // 根据审核状态查询营业执照列表，不传参数则返回所有有执照信息的用户
  getLicenseList:(licenseStatus?:number):Promise<LicenseListRes>=>{
    const params: any = {}
    if (licenseStatus !== undefined) {
      params.licenseStatus = licenseStatus //0-未提交，1-审核中，2-审核通过，3-审核拒绝
    }
    return request.get(`/admin/license/list`,{params})
  },

  // 管理员审核用户提交的营业执照
  handleLicense:(data:handleLicense):Promise<any>=>{
    return request.post(`/admin/license/audit`,data)
  },

}