import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import type { 
  OrderItem, 
  OrderSummary, 
  PaymentMethod,
  SettlementData,
  OrderDetail,
  OrderListResponse
} from '@/types/orderType'
import { orderApi } from '@/apis/order'
import { useCartStore } from './cartStore'
import { useAddressStore } from './addressStore'
import { useCouponStore } from './couponStore'
import { useAuthStore } from './authStore'
import { requestUtils } from '@/utils/request'

export const useOrderStore = defineStore('order', () => {
  // 状态
  const loading = ref(false)
  const error = ref('')
  
  // 结算相关状态
  const settlementData = ref<SettlementData | null>(null)
  const selectedPaymentMethod = ref<number>(1) // 默认支付宝
  const selectedCoupon = ref<any>(null)
  const selectedCouponForSellerId = ref<number | null>(null) // 优惠券应用的商家ID
  
  // 订单相关状态
  const currentOrder = ref<any>(null)
  const orderList = ref<OrderListResponse[]>([])
  const orderDetail = ref<OrderDetail | null>(null)

  // 支付方式列表
  const paymentMethods = ref<PaymentMethod[]>([
    { id: 1, name: '支付宝', icon: 'alipay', description: '推荐使用' },
    { id: 2, name: '微信支付', icon: 'wechat', description: '便捷支付' },
    { id: 3, name: '余额支付', icon: 'balance', description: '账户余额' }
  ])

  // Store 实例
  const cartStore = useCartStore()
  const addressStore = useAddressStore()
  const couponStore = useCouponStore()
  const authStore = useAuthStore()

  // 计算属性
  const orderItems = computed(() => {
    if (!settlementData.value?.sellerGroups) return []
    return settlementData.value.sellerGroups.flatMap(group => group.items)
  })
  
  const orderSummary = computed((): OrderSummary => {
    const baseSubtotal = orderItems.value.reduce((sum, item) => 
      sum + (item.price * item.quantity), 0
    )
    
    // 计算优惠券折扣
    const couponDiscount = selectedCoupon.value ? 
      calculateCouponDiscount(selectedCoupon.value, baseSubtotal, selectedCouponForSellerId.value) : 0
    
    const shipping = settlementData.value?.shippingFee || 0
    const discount = (settlementData.value?.discountAmount || 0) + couponDiscount
    const total = baseSubtotal + shipping - discount

    return {
      subtotal: baseSubtotal,
      shipping,
      discount,
      total,
      itemCount: orderItems.value.reduce((sum, item) => sum + item.quantity, 0)
    }
  })

  // 方法
  const clearError = () => {
    error.value = ''
  }

  // 初始化结算数据
  const initSettlement = async (productIds: number[]): Promise<boolean> => {
    loading.value = true
    clearError()
    
    try {
      // 调用购物车结算接口
      console.log('调用购物车结算接口')
      const response = await cartStore.fetchSettlement(productIds)
      if (response.code === 1 && response.data) {
        settlementData.value = response.data
      } else {
        throw new Error(response.msg || '获取结算信息失败')
      }
      
      // 并行加载地址和优惠券
      await Promise.all([
        addressStore.fetchAddressList(),
        couponStore.fetchCoupons(1) // 加载未使用优惠券
      ])
      
      return true
    } catch (err: any) {
      error.value = err.response?.data?.msg || err.message || '初始化结算失败'
      return false
    } finally {
      loading.value = false
    }
  }

  // 选择支付方式
  const selectPaymentMethod = (methodId: number) => {
    selectedPaymentMethod.value = methodId
  }

  // 选择优惠券
  const selectCoupon = (coupon: any) => {
    selectedCoupon.value = coupon
  }

  // 设置优惠券应用的商家ID
  const setCouponForSellerId = (sellerId: number | null) => {
    selectedCouponForSellerId.value = sellerId
  }

  const resetSettlement = () => {
    settlementData.value = null
    selectedPaymentMethod.value = 1
    selectedCoupon.value = null
    selectedCouponForSellerId.value = null
    currentOrder.value = null
    clearError()
    
    console.log('订单结算状态已重置')
  }
  //修复计算逻辑
  const calculateCouponDiscount = (coupon: any, orderAmount: number, sellerId: number | null): number => {
    if (!coupon) return 0
    
    let sellerOrderAmount = orderAmount
    let sellerGroup = null
    
    // 如果有指定商家，使用该商家的订单金额
    if (sellerId && settlementData.value?.sellerGroups) {
      sellerGroup = settlementData.value.sellerGroups.find(group => group.sellerId === sellerId)
      if (sellerGroup) {
        sellerOrderAmount = sellerGroup.subtotal
      } else {
        return 0 // 商家不存在
      }
    }
  
  // 检查是否满足最低使用金额
  if (sellerOrderAmount < coupon.minAmount) return 0
  
  if (coupon.type === 1) {
    // 满减券
    return coupon.discountAmount || 0
  } else if (coupon.type === 2) {
    // 折扣券 - 注意：discountPercent应该是0-1的小数（如0.9表示9折）
    const discountPercent = coupon.discountPercent || 0
    const discount = sellerOrderAmount * (1 - discountPercent)
    if (coupon.maxDiscountAmount) {
      return Math.min(discount, coupon.maxDiscountAmount)
    }
    return discount
  }
  return 0
  }

  // 获取订单列表
  const fetchOrderList = async (aspect:number, status?: number): Promise<boolean> => {
    loading.value = true
    clearError()
    if(aspect===0)
    {
      try {
      const userId = authStore.userInfo?.id || 1
      
      const response=await orderApi.getOrderList(userId, status)
      if (response.code === 1 && response.data) {
        orderList.value = response.data
        
        return true
      } else {
        error.value = response.msg || '获取订单列表失败'
        return false
      }
    } catch (err: any) {
      error.value = err.response?.data?.msg || err.message || '网络错误'
      return false
    } finally {
      loading.value = false
    }
  }
    else {
      try {
        const userId = authStore.userInfo?.id || 1
        const response=await orderApi.getOrderSellerList(userId, status)
        if (response.code === 1 && response.data) {
          orderList.value = response.data
          return true
        } else {
          error.value = response.msg || '获取订单列表失败'
          return false
        }
      } catch (err: any) {
        error.value = err.response?.data?.msg || err.message || '网络错误'
        return false
      } finally {
        loading.value = false
      }
    }
  }

  // 计算优惠券分摊最大可退金额
const calculateItemRefundAmount = (order: any, itemId: number, quantity?: number): number => {
  const item = order.items.find((i: any) => i.id === itemId);
  if (!item) return 0;
  
  const refundQuantity = quantity || item.quantity;
  const itemTotal = item.price * refundQuantity;
  
  // 计算订单总原价
  const orderTotal = order.items.reduce((sum: number, i: any) => {
    return sum + (i.price * i.quantity);
  }, 0);
  
  // 按比例分摊优惠券
  const itemDiscount = (itemTotal / orderTotal) * (order.discountAmount || 0);
  
  return Math.max(0, itemTotal - itemDiscount);
}

  // 直接购买创建订单
  const createDirectOrder = async (data: {
    productId: number;
    quantity: number;
    receiverName: string;
    receiverPhone: string;
    receiverAddress: string;
    buyerMessage?: string;
    userCouponId?: number;
    couponForSellerId?: number; // 优惠券应用的商家ID
  }): Promise<{ 
    success: boolean; 
    message: string;
    orderNo?: string;
  }> => {
    loading.value = true
    clearError()
    
    try {
      // 调用直接购买接口
      const response = await orderApi.createDirectOrder({
        userId: authStore.userInfo?.id || 1,
        ...data
      })
      
      if (response.code === 1) {
        const orderNo = response.data
        return { 
          success: true, 
          message: '订单创建成功',
          orderNo
        }
      } else {
        return { success: false, message: response.msg || '创建订单失败' }
      }
    } catch (err: any) {
      const message = err.response?.data?.msg || err.message || '创建订单失败'
      error.value = message
      return { success: false, message }
    } finally {
      loading.value = false
    }
  }

  // 创建订单（购物车购买）
  const createOrder = async (params?: { 
    couponId?: number, 
    couponForSellerId?: number, // 优惠券应用的商家ID
    buyerMessage?: string, 
    payWay?: number
  }): Promise<{ 
    success: boolean; 
    message: string;
    orderNos?: string[];
    orderDetails?: any[];
  }> => {
    loading.value = true
    clearError()
    
    try {
      // 获取默认地址
      const defaultAddress = addressStore.getTransformedDefaultAddress()
      if (!defaultAddress) {
        return { success: false, message: '请选择收货地址' }
      }

      // 检查是否使用优惠券
      if (params?.couponId && !params?.couponForSellerId) {
        return { success: false, message: '请选择优惠券应用的订单' }
      }

      // 构建订单数据
      const orderData: any = {
        userId: authStore.userInfo?.id || 1,
        productIds: orderItems.value.map(item => item.productId),
        receiverName: defaultAddress.name,
        receiverPhone: defaultAddress.phone,
        receiverAddress: `${defaultAddress.region} ${defaultAddress.detail}`,
        buyerMessage: params?.buyerMessage || ''
      }

      // 如果使用优惠券，添加到请求数据中
      if (params?.couponId && params?.couponForSellerId) {
        orderData.userCouponId = params.couponId
        orderData.couponForSellerId = params.couponForSellerId
      }

      // 调用创建订单API
      const response = await orderApi.createOrder(orderData)
      
      if (response.code === 1) {
        currentOrder.value = response.data
        
        // 解析返回的订单号
        let orderNos: string[] = []
        if (typeof response.data === 'string') {
          orderNos = response.data.split(',')
        } else if (Array.isArray(response.data)) {
          orderNos = response.data
        } else if (response.data.orderNo) {
          orderNos = [response.data.orderNo]
        } else if (response.data.orderNos) {
          orderNos = response.data.orderNos
        }
        
        // 获取每个订单的详情
        const orderDetails = await Promise.all(
          orderNos.map(orderNo => orderApi.getOrderDetail(orderNo))
        )
        
        return { 
          success: true, 
          message: '订单创建成功',
          orderNos,
          orderDetails: orderDetails.map(res => res.data)
        }
      } else {
        return { success: false, message: response.msg || '创建订单失败' }
      }
    } catch (err: any) {
      const message = err.response?.data?.msg || err.message || '创建订单失败'
      error.value = message
      return { success: false, message }
    } finally {
      loading.value = false
    }
  }

  // 获取订单详情
  const fetchOrderDetail = async (orderNo: string): Promise<boolean> => {
    loading.value = true
    clearError()
    
    try {
      const response = await orderApi.getOrderDetail(orderNo)
      if (response.code === 1 && response.data) {
        orderDetail.value = response.data
        return true
      } else {
        error.value = response.msg || '获取订单详情失败'
        return false
      }
    } catch (err: any) {
      error.value = err.response?.data?.msg || err.message || '网络错误'
      return false
    } finally {
      loading.value = false
    }
  }

  // 取消订单
  const cancelOrder = async (orderNo: string, reason: string): Promise<{ 
    success: boolean; 
    message: string 
  }> => {
    clearError()
    
    try {
      const userId = authStore.userInfo?.id || 1
      const response = await orderApi.cancelOrder(orderNo, userId, reason)
      if (response.code === 1) {
        // 更新本地订单状态
        const order = orderList.value.find(o => o.orderNo === orderNo)
        if (order) {
          order.orderStatus = 6 // 已取消
        }
        return { success: true, message: '取消订单成功' }
      } else {
        return { success: false, message: response.msg || '取消订单失败' }
      }
    } catch (err: any) {
      const message = err.response?.data?.msg || err.message || '取消订单失败'
      return { success: false, message }
    }
  }

  const deliverOrder = async (
    orderNo: string, 
    sellerId: string | number, 
    deliveryCompany: string, 
    deliveryNo: string
  ): Promise<{ 
    success: boolean; 
    message: string;
    data?: any;
  }> => {
    loading.value = true
    clearError()
    
    console.log('📦 开始发货流程，参数:', {
      orderNo,
      sellerId,
      deliveryCompany,
      deliveryNo,
      sellerIdType: typeof sellerId,
      sellerIdValue: sellerId
    })
    
    try {
      console.log('🔄 调用 orderApi.deliverOrder')
      const response = await orderApi.deliverOrder(orderNo, sellerId, deliveryCompany, deliveryNo)
      
      console.log('✅ API 响应:', response)
      
      if (response.code === 1) {
        // 更新本地订单状态为"待收货"(3)
        const order = orderList.value.find(o => o.orderNo === orderNo)
        if (order) {
          order.orderStatus = 3 // 待收货
        }
        
        // 如果当前查看的订单详情是发货的订单，也更新其状态
        if (orderDetail.value && orderDetail.value.orderNo === orderNo) {
          orderDetail.value.orderStatus = 3
        }
        
        return { 
          success: true, 
          message: response.msg || '发货成功',
          data: response.data
        }
      } else {
        console.warn('❌ API 返回失败:', response)
        return { 
          success: false, 
          message: response.msg || '发货失败'
        }
      }
    } catch (err: any) {
      console.error('🚨 deliverOrder 异常:', {
        error: err,
        message: err.message,
        stack: err.stack,
        response: err.response
      })
      
      const message = err.response?.data?.msg || err.message || '网络错误'
      error.value = message
      return { 
        success: false, 
        message
      }
    } finally {
      loading.value = false
    }
  }
  
  // 确认收货
  const confirmReceipt = async (orderNo: string): Promise<{ 
    success: boolean; 
    message: string 
  }> => {
    clearError()
    
    try {
      const userId = authStore.userInfo?.id || 1
      const response = await orderApi.confirmReceipt(orderNo, userId)
      if (response.code === 1) {
        // 更新本地订单状态
        const order = orderList.value.find(o => o.orderNo === orderNo)
        if (order) {
          order.orderStatus = 4 // 待评价
        }
        return { success: true, message: '确认收货成功' }
      } else {
        return { success: false, message: response.msg || '确认收货失败' }
      }
    } catch (err: any) {
      const message = err.response?.data?.msg || err.message || '确认收货失败'
      return { success: false, message }
    }
  }

  // 获取订单状态记录
  const fetchOrderStatusLogs = async (orderNo: string): Promise<any> => {
    loading.value = true
    clearError()
    
    try {
      const response = await orderApi.getOrderStatusLogs(orderNo)
      if (response.code === 1) {
        return response.data
      } else {
        error.value = response.msg || '获取订单状态记录失败'
        return null
      }
    } catch (err: any) {
      error.value = err.response?.data?.msg || err.message || '网络错误'
      return null
    } finally {
      loading.value = false
    }
  }


  // 根据状态码获取状态文本
  const getOrderStatusText = (status: number): string => {
    const statusMap: { [key: number]: string } = {
      1: '待付款',
      2: '待发货',
      3: '待收货',
      4: '待评价',
      5: '已完成',
      6: '已取消',
      7: '售后中'
    }
    return statusMap[status] || '未知状态'
  }

  return {
    // 状态
    loading,
    error,
    settlementData,
    selectedPaymentMethod,
    selectedCoupon,
    selectedCouponForSellerId,
    currentOrder,
    orderList,
    orderDetail,
    paymentMethods,
    
    // 计算属性
    orderItems,
    orderSummary,
    
    // 方法
    clearError,
    initSettlement,
    selectPaymentMethod,
    selectCoupon,
    setCouponForSellerId,
    createOrder,
    createDirectOrder,
    fetchOrderList,
    fetchOrderDetail,
    cancelOrder,
    confirmReceipt,
    fetchOrderStatusLogs,
    resetSettlement,
    getOrderStatusText,
    deliverOrder,
    calculateCouponDiscount,
    calculateItemRefundAmount
  }
})