import request from '../utils/request'
import type{ 
  CreatePaymentRequest,
  MockCallbackResponse,
  PaymentResponse
} from '@/types/paymantType';

export const paymentApi = {
  // 创建支付
  createPayment: (data: CreatePaymentRequest): Promise<{ code: number; msg: string; data: PaymentResponse }> => {
    return request.post('/payment/create', data)
  },

  // 模拟支付回调
  mockCallback: (paymentNo: string): Promise<MockCallbackResponse> => {
    return request.post(`/payment/mock-callback/${paymentNo}`)
  },

  // 获取支付状态
  getPaymentStatus: (orderNo: string): Promise<MockCallbackResponse> => {
    return request.get(`/payment/status/${orderNo}`)
  },

  // 取消支付
  cancelpayment: (payNo:string): Promise<any> => {
    return request.put(`/payment/cancel/${payNo}`)
  }
}