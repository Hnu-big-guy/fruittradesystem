import request from '../utils/request'
import type {
  OrderCreate,
  OrderListResponse,
  OrderDetail,
  deliveryCompany,
  DirectBuyRequest
} from '@/types/orderType'

export const orderApi = {
  // 创建订单
  createOrder: (data: any): Promise<any> => {
    return request.post('/order/create', data)
  },

  // 直接购买
  createDirectOrder: (data: any): Promise<any> => {
    return request.post('/order/directbuy', data)
  },

  // 买家获取订单列表
  getOrderList: (userId: number, orderStatus?: number): Promise<any> => {
    const params: any = { userId }
    if (orderStatus !== undefined) {
      params.orderStatus = orderStatus
    }
    return request.get('/order/user/list', { params })
  },
  // 卖家获取订单列表
  getOrderSellerList: (sellerId: number, orderStatus?: number): Promise<any> => {
    const params: any = { sellerId }
    if (orderStatus !== undefined) {
      params.orderStatus = orderStatus
    }
    return request.get('/order/seller/list', { params })
  },

  // 获取订单详情
  getOrderDetail: (orderNo: string): Promise<any> => {
    return request.get(`/order/detail/${orderNo}`)
  },

  // 取消订单
  cancelOrder: (orderNo: string, userId: number, cancelReason: string): Promise<any> => {
    return request.put(`/order/cancel/${orderNo}`, null, {
      params: { userId, cancelReason }
    })
  },
  // 发货接口使用 params 对象确保正确编码
  deliverOrder: (orderNo: string, sellerId: string | number, deliveryCompany: string, deliveryNo: string): Promise<any> => {
    console.log('📤 发送发货请求:', {
      url: `/order/deliver/${orderNo}`,
      sellerId,
      deliveryCompany,
      deliveryNo
    })
    
    return request.put(`/order/deliver/${orderNo}`, null, {
      params: { 
        sellerId: String(sellerId), // 确保转换为字符串
        deliveryCompany, 
        deliveryNo 
      }
    })
  },
  
  // 确认收货
  confirmReceipt: (orderNo: string, userId: number): Promise<any> => {
    return request.put(`/order/receive/${orderNo}`, null, {
      params: { userId }
    })
  },

  // 获取订单状态记录
  getOrderStatusLogs: (orderNo: string): Promise<any> => {
    return request.get(`/order/status-logs/${orderNo}`)
  },
}