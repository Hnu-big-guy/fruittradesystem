export interface CreatePaymentRequest {
  userId: number;
  orderNos: string[];  // 改为数组
  payWay: number;
}

export interface PaymentResponse {
  paymentNo: string;
  orderNos: string[];  // 返回所有订单号
  payWay: number;
  payWayText: string;
  amount: number;      // 总金额
  qrCode?: string;
  payUrl?: string;
  status: number;
  paymentTime: string | null;
  expireTime: string;
  remainingSeconds: number;
  expired: boolean;
}

export interface MockCallbackResponse {
  code: number
  msg: string
  data?: any
}