// 以下接口均面向买卖双方，管理员审核请查看admin.ts
import request from "@/utils/request";
import type{
  createAS,
  baseRes,
  createRes,
  customerASListRes,
  ASDetailRes,
  sellerHandleAS
}
from '@/types/afterSaleType'
export const afterSaleApi={
  // 检查是否可以申请售后
  checKApply:(orderItemId:number):Promise<baseRes>=>{
    return request.get(`/after-sale/can-apply/${orderItemId}`)
  },

  // 创建售后申请
  createAS:(data:createAS):Promise<createRes>=>{
    return request.post(`/after-sale/create`,data)
  },

  // 获取买家的售后列表 status不传则查询所有
  getCustomerASList: (userId: number, status?: number): Promise<customerASListRes> => {
    const params: any = { userId }
    if (status !== undefined) {
      params.status = status
    }
    return request.get('/after-sale/customer/list', { params })
  },

  // 获取售后详情
  getASDetail:(afterSaleNo:number):Promise<ASDetailRes>=>{
    return request.get(`/after-sale/detail/${afterSaleNo}`)
  },

  // 取消售后申请 只能在状态为1或2时取消
  cancelAS:(afterSaleNo:number,userId:number):Promise<createRes>=>{
    return request.put(`/after-sale/cancel/${afterSaleNo}?userId=${userId}`)
  },

  // 获取卖家的售后列表
  getSellerASList: (sellerId: number, status?: number): Promise<any> => {
    const params: any = { sellerId }
    if (status !== undefined) {
      params.status = status
    }
    return request.get('/after-sale/seller/list', { params })
  },

  // 商家处理售后
  sellerHandleAS:(data:sellerHandleAS):Promise<any>=>{
    return request.post(`/after-sale/seller/handle`,data)
  },

}