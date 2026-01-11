<template>
  <div class="payment-page">
    <div class="container">
      <h1 class="page-title">
        <i class="fas fa-credit-card"></i>
        订单支付
        <span v-if="orderNos.length > 1" class="source-tag">(共{{ orderNos.length }}个订单)</span>
        <span v-if="isFromOrder" class="source-tag">(来自待付款订单)</span>
      </h1>

      <!-- 订单信息卡片 -->
      <div class="order-info-card">
        <!-- 显示订单数量 -->
        <div class="order-header">
          <span class="order-label">订单数量：</span>
          <span class="order-value">{{ orderNos.length }}个</span>
        </div>
        
        <!-- 显示每个订单简要信息 -->
        <div v-for="(orderNo, index) in orderNos" :key="orderNo" class="order-item">
          <div class="order-item-header">
            <span class="order-index">订单{{ index + 1 }}：</span>
            <span class="order-no">{{ orderNo }}</span>
            <span v-if="orderDetails[index]" class="order-amount">
              ¥{{ orderDetails[index].totalAmount || '0.00' }}
            </span>
          </div>
          <div v-if="orderDetails[index]" class="order-item-seller">
            商家：{{ orderDetails[index].sellerName || `卖家${orderDetails[index].sellerId}` }}
          </div>
        </div>
        
        <!-- 订单倒计时 -->
        <div v-if="orderRemainingSeconds > 0" class="order-countdown">
          <i class="fas fa-clock"></i>
          <span class="countdown-label">订单剩余时间：</span>
          <span class="countdown-time">{{ formatOrderCountdown }}</span>
          <span class="countdown-warning" v-if="orderRemainingSeconds < 300">
            （即将超时，请尽快支付）
          </span>
        </div>
        
        <!-- 总金额 -->
        <div class="order-amount total">
          <span class="amount-label">支付总金额：</span>
          <span class="amount-value">¥{{ totalAmount }}</span>
        </div>
      </div>

      <!-- 支付方式选择 -->
      <PaymentMethod 
        :methods="paymentMethods"
        :selected-method="selectedPaymentMethod"
        @select-method="selectPaymentMethod"
      />

      <!-- 支付按钮区域 -->
      <div class="payment-actions">
        <button 
          class="btn-cancel" 
          @click="handleCancel"
          :disabled="processing"
        >
          <i class="fas fa-times"></i>
          {{ orderNos.length > 1 ? '取消全部' : '取消支付' }}
        </button>
        <button 
          class="btn-pay" 
          @click="handlePayment"
          :disabled="processing || !selectedPaymentMethod || orderRemainingSeconds <= 0"
        >
          <i class="fas fa-lock"></i>
          {{ processing ? '处理中...' : `立即支付 (¥${totalAmount})` }}
        </button>
      </div>
    </div>

    <!-- 支付模态框 -->
    <PaymentModal
      v-model:visible="showPaymentModal"
      :order-no="orderNos.length > 1 ? orderNos[0] : orderNos[0]"
      :pay-amount="Number(totalAmount)"
      :payment-method="selectedPaymentMethod"
      :payment-no="paymentNo"
      :payment-data="paymentData"
      :show-mock-payment="true"
      @payment-success="handlePaymentSuccess"
      @payment-cancel="handlePaymentCancel"
    />
  </div>
</template>

<script setup>
  import { ref, onMounted, computed,onUnmounted } from 'vue'
  import { useRouter, useRoute } from 'vue-router'
  import { ElMessage, ElMessageBox } from 'element-plus'
  import PaymentMethod from '@/views/pay/PaymentMethod.vue'
  import PaymentModal from '@/views/pay/PaymentModal.vue'
  import { paymentApi } from '@/apis/payment'
  import { orderApi } from '@/apis/order'
  import { useAuthStore } from '@/stores/authStore'
  
  const router = useRouter()
  const route = useRoute()
  const authStore = useAuthStore()
  
  // 状态
  const orderNos = ref([])
  const totalAmount = ref('0.00')
  const paymentMethods = ref([
    { id: 1, name: '支付宝', icon: 'alipay', description: '推荐使用' },
    { id: 2, name: '微信支付', icon: 'wechat', description: '便捷支付' },
  ])
  const selectedPaymentMethod = ref(1)
  const processing = ref(false)
  const showPaymentModal = ref(false)
  const paymentNo = ref('')
  const paymentData = ref(null)
  const orderDetails = ref([])
  
  // 订单倒计时相关
  const orderRemainingSeconds = ref(1800) // 默认30分钟
  const orderCountdownTimer = ref(null)
  
  // 计算属性
  const isFromOrder = computed(() => {
    return route.query.from === 'order'
  })
  
  // 计算总金额
  const calculateTotalAmount = () => {
    const total = orderDetails.value.reduce((sum, order) => {
      return sum + (parseFloat(order.payAmount) || 0)
    }, 0)
    totalAmount.value = total.toFixed(2)
    return total
  }
  
  // 计算订单倒计时显示
  const formatOrderCountdown = computed(() => {
    const minutes = Math.floor(orderRemainingSeconds.value / 60)
    const seconds = orderRemainingSeconds.value % 60
    return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`
  })
  
  // 启动订单倒计时
  const startOrderCountdown = () => {
    if (orderCountdownTimer.value) clearInterval(orderCountdownTimer.value)
    
    // 找到所有订单中最小的剩余时间
    const minRemaining = orderDetails.value.reduce((min, order) => {
      const orderRemaining = order.remainingSeconds || 1800
      return Math.min(min, orderRemaining)
    }, 1800)
    
    orderRemainingSeconds.value = Math.max(minRemaining, 0)
    
    orderCountdownTimer.value = setInterval(() => {
      if (orderRemainingSeconds.value > 0) {
        orderRemainingSeconds.value--
      } else {
        clearInterval(orderCountdownTimer.value)
        // 订单超时处理
        handleOrderTimeout()
      }
    }, 1000)
  }
  
  // 停止订单倒计时
  const stopOrderCountdown = () => {
    if (orderCountdownTimer.value) {
      clearInterval(orderCountdownTimer.value)
      orderCountdownTimer.value = null
    }
  }
  
  // 订单超时处理
  const handleOrderTimeout = () => {
    ElMessage.warning('订单支付时间已过期，请重新下单')
    router.push('/home')
  }
  
  // 初始化
  onMounted(async () => {
    // 解析订单号
    const orderNosParam = route.query.orderNos
    if (orderNosParam) {
      try {
        orderNos.value = JSON.parse(orderNosParam)
      } catch (e) {
        // 如果是单个订单号
        orderNos.value = [route.query.orderNo || '']
      }
    } else if (route.query.orderNo) {
      // 兼容单个订单号
      orderNos.value = [route.query.orderNo]
    }
    
    if (!orderNos.value.length || orderNos.value.some(no => !no)) {
      ElMessage.error('订单信息缺失')
      router.push('/home')
      return
    }
    
    // 获取订单详情
    await loadOrderDetails()
  })
  
  // 加载订单详情
  const loadOrderDetails = async () => {
    try {
      const promises = orderNos.value.map(orderNo => 
        orderApi.getOrderDetail(orderNo)
      )
      
      const results = await Promise.all(promises)
      orderDetails.value = results.map(result => result.data)
      
      // 计算总金额
      calculateTotalAmount()
      
      // 启动订单倒计时
      startOrderCountdown()
      
      console.log('订单详情:', orderDetails.value)
    } catch (error) {
      console.error('获取订单详情失败:', error)
    }
  }
  
  // 选择支付方式
  const selectPaymentMethod = (methodId) => {
    selectedPaymentMethod.value = methodId
  }
  
  // 取消支付
  const handleCancel = () => {
    ElMessageBox.confirm(
      orderNos.value.length > 1 
        ? '确定要取消全部订单的支付吗？订单将保留在待付款列表中'
        : '确定要取消支付吗？订单将保留在待付款列表中',
      '取消支付',
      {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }
    ).then(() => {
      stopOrderCountdown()
      // 根据来源返回不同的页面
      if (isFromOrder.value) {
        router.go(-1)
      } else {
        router.push('/home')
      }
    }).catch(() => {
      // 用户取消操作
    })
  }
  
  // 处理支付
  const handlePayment = async () => {
    if (!selectedPaymentMethod.value) {
      ElMessage.warning('请选择支付方式')
      return
    }
  
    if (orderNos.value.length === 0) {
      ElMessage.error('订单信息缺失')
      return
    }
  
    processing.value = true
    try {
      // 调用支付接口，传递多个订单号
      const response = await paymentApi.createPayment({
        userId: authStore.userInfo?.id || 1,
        orderNos: orderNos.value,
        payWay: selectedPaymentMethod.value
      })
      
      console.log('支付创建响应:', response)
      
      if (response.code === 1) {
        paymentData.value = response.data
        paymentNo.value = response.data.paymentNo
        totalAmount.value = response.data.amount.toFixed(2)
        
        // 停止订单倒计时，开始支付倒计时（在支付模态框中）
        stopOrderCountdown()
        
        // 显示支付模态框
        showPaymentModal.value = true
      } else {
        ElMessage.error(response.msg || '创建支付记录失败')
      }
    } catch (error) {
      console.error('创建支付记录失败:', error)
      ElMessage.error('创建支付记录失败，请重试')
    } finally {
      processing.value = false
    }
  }
  
  // 支付成功处理
  const handlePaymentSuccess = async (orderNo) => {
    console.log('支付成功，订单号:', orderNo)
    
    ElMessage.success(orderNos.value.length > 1 ? '所有订单支付成功！' : '支付成功！')
    stopOrderCountdown()
    
    // 根据来源决定跳转到哪个页面
    setTimeout(() => {
      if (isFromOrder.value) {
        router.replace('/page/order')
      } else {
        router.replace('/home')
      }
    }, 1500)
  }
  
  // 支付取消处理
  const handlePaymentCancel = async(payNo) => {
    processing.value = true
    try {
      const response = await paymentApi.cancelpayment(payNo)
      
      if (response.code === 1) {
        paymentData.value = null
        paymentNo.value = ''
        
        // 隐藏支付模态框
        if(showPaymentModal.value){
          showPaymentModal.value = false
        }
        
        // 重新启动订单倒计时
        startOrderCountdown()
      } else {
        ElMessage.error(response.msg || '取消支付失败')
      }
    } catch (error) {
      console.error('取消支付失败:', error)
      ElMessage.error('取消支付失败，请重试')
    } finally {
      processing.value = false
    }
  
    ElMessage.info('支付已取消')
  }
  
  // 组件卸载时清理定时器
  onUnmounted(() => {
    stopOrderCountdown()
  })
  </script>
  
  <style scoped>
  /* 新增样式 */
  .order-item {
    padding: 12px 0;
    border-bottom: 1px solid #eee;
  }
  
  .order-item:last-child {
    border-bottom: none;
  }
  
  .order-item-header {
    display: flex;
    align-items: center;
    margin-bottom: 5px;
  }
  
  .order-index {
    font-weight: 600;
    color: #333;
    min-width: 60px;
  }
  
  .order-no {
    flex: 1;
    color: #666;
    font-family: 'Courier New', monospace;
  }
  
  .order-item-seller {
    color: #888;
    font-size: 13px;
    margin-left: 60px;
  }
  
  /* 原有样式保持不变 */
  .source-tag {
    font-size: 14px;
    color: #666;
    margin-left: 10px;
    background: #f0f0f0;
    padding: 2px 8px;
    border-radius: 4px;
    font-weight: normal;
  }
  
  .payment-page {
    background: var(--bg-main);
    color: var(--text-primary);
    line-height: 1.6;
    min-height: 100vh;
    padding: 20px 0;
  }
  
  .container {
    max-width: 600px;
    margin: 0 auto;
    padding: 0 20px;
  }
  
  .page-title {
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 30px;
    color: var(--text-primary);
    display: flex;
    align-items: center;
  }
  
  .page-title i {
    margin-right: 10px;
    color: #27ba9b;
  }
  
  .order-info-card {
    background: var(--bg-card);
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
    padding: 25px;
    margin-bottom: 20px;
    animation: fadeIn 0.5s ease;
  }
  
  .order-header {
    display: flex;
    align-items: center;
    margin-bottom: 15px;
  }
  
  .order-label {
    font-weight: 600;
    color: var(--text-secondary);
    margin-right: 10px;
  }
  
  .order-value {
    color: var(--text-primary);
    font-weight: 500;
    font-family: 'Courier New', monospace;
  }
  
  .order-amount.total {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-top: 15px;
    margin-top: 15px;
    border-top: 1px solid var(--bd-card);
  }
  
  .amount-label {
    font-weight: 600;
    color: var(--text-secondary);
  }
  
  .amount-value {
    color: #e60012;
    font-weight: bold;
    font-size: 24px;
  }
  
  .payment-actions {
    display: flex;
    gap: 20px;
    margin-top: 30px;
    padding: 25px;
    background: var(--bg-card);
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  }
  
  .btn-cancel, .btn-pay {
    flex: 1;
    padding: 15px;
    border-radius: 6px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
  }
  
  .btn-cancel {
    background: #f8f9fa;
    color: #666;
    border: 1px solid #ddd;
  }
  
  .btn-cancel:hover:not(:disabled) {
    background: #e9ecef;
  }
  
  .btn-pay {
    background: #27ba9b;
    color: white;
    border: none;
  }
  
  .btn-pay:hover:not(:disabled) {
    background: #1e9e85;
    transform: translateY(-1px);
  }
  
  .btn-cancel:disabled, .btn-pay:disabled {
    opacity: 0.6;
    cursor: not-allowed;
  }
  
  @keyframes fadeIn {
    from {
      opacity: 0;
      transform: translateY(10px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }
.order-countdown {
  margin-top: 15px;
  padding: 10px;
  background: #fff8e6;
  border: 1px solid #ffd700;
  border-radius: 6px;
  display: flex;
  align-items: center;
  font-size: 14px;
}

.order-countdown i {
  color: #ff9900;
  margin-right: 8px;
}

.countdown-label {
  color: #856404;
  margin-right: 5px;
}

.countdown-time {
  color: #e60012;
  font-weight: bold;
  font-family: 'Courier New', monospace;
  margin-right: 5px;
}

.countdown-warning {
  color: #e60012;
  font-weight: bold;
  font-size: 12px;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
.order-countdown {
  margin-top: 15px;
  padding: 12px;
  background: #fff8e6;
  border: 1px solid #ffd700;
  border-radius: 8px;
  display: flex;
  align-items: center;
  font-size: 14px;
}

.order-countdown i {
  color: #ff9900;
  margin-right: 10px;
  font-size: 16px;
}

.countdown-label {
  color: #856404;
  margin-right: 8px;
  font-weight: 600;
}

.countdown-time {
  color: #e60012;
  font-weight: bold;
  font-family: 'Courier New', monospace;
  font-size: 16px;
  margin-right: 10px;
  background: #fff;
  padding: 4px 8px;
  border-radius: 4px;
  border: 1px solid #ffd700;
  min-width: 70px;
  text-align: center;
}

.countdown-warning {
  color: #e60012;
  font-weight: bold;
  font-size: 12px;
  flex: 1;
  text-align: right;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .order-countdown {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }
  
  .countdown-warning {
    text-align: left;
  }
  
  .countdown-time {
    margin-right: 0;
  }

  .container {
    padding: 0 15px;
  }
  
  .payment-actions {
    flex-direction: column;
  }
  
  .btn-cancel, .btn-pay {
    width: 100%;
  }
}
</style>