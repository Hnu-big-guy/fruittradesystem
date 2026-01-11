<template>
  <div class="modal-overlay" v-if="visible" @click="handleClose">
    <div class="modal-content payment-modal" @click.stop>
      <div class="modal-header">
        <h3>订单支付</h3>
        <button class="close-btn" @click="handleCancel">
          <i class="fas fa-times"></i>
        </button>
      </div>

      <div class="modal-body">
        <!-- 订单信息 -->
        <div class="order-info">
          <div v-if="orderNos && orderNos.length > 1">
            <div class="order-count">共{{ orderNos.length }}个订单</div>
            <div class="order-list" v-if="orderNos.length <= 5">
              <div v-for="(orderNo, index) in orderNos" :key="orderNo" class="order-item">
                订单{{ index + 1 }}：{{ orderNo }}
              </div>
            </div>
            <div v-else class="order-summary">
              {{ orderNos.length }}个订单，首个订单号：{{ orderNos[0] }}
            </div>
          </div>
          <div v-else>
            <div class="order-no">订单号：{{ orderNo }}</div>
          </div>
          <div class="pay-amount">支付金额：<span class="amount">¥{{ actualPayAmount.toFixed(2) }}</span></div>
        </div>

        <!-- 支付方式 -->
        <div class="payment-method">
          <div class="method-label">支付方式：</div>
          <div class="method-name">{{ getPaymentMethodText(paymentMethod) }}</div>
        </div>

        <!-- 二维码区域 -->
        <div class="qrcode-section">
          <div class="qrcode-container">
            <!-- 真实二维码 -->
            <div v-if="qrCodeLoading" class="qrcode-loading">
              <i class="fas fa-spinner fa-spin"></i>
              <p>生成二维码中...</p>
            </div>
            
            <img 
              v-else-if="realQrCodeUrl" 
              :src="realQrCodeUrl" 
              class="real-qrcode" 
              alt="支付二维码"
              @error="onQrCodeError"
            />
            
            <!-- 仿真二维码（备选） -->
            <div v-else class="simulated-qrcode">
              <div class="qrcode-grid">
                <div class="qrcode-row" v-for="row in qrSize" :key="row">
                  <div 
                    class="qrcode-cell" 
                    v-for="col in qrSize" :key="col"
                    :class="{ 
                      'qrcode-black': isBlackCell(row, col),
                      'qrcode-finder': isFinderPattern(row, col),
                      'qrcode-timing': isTimingPattern(row, col)
                    }"
                  ></div>
                </div>
              </div>
              
              <!-- 仿真二维码中间logo -->
              <div class="qrcode-logo" v-if="showLogo">
                <div class="logo-icon">
                  <i class="fas" :class="paymentMethod === 1 ? 'fa-alipay' : 'fa-weixin'"></i>
                </div>
              </div>
            </div>
          </div>
          <div class="qrcode-tips">
            <p>请使用{{ paymentMethod === 1 ? '支付宝' : '微信' }}扫描二维码完成支付</p>
            <p class="expire-time">二维码有效时间：<span class="time">{{ formattedTime }}</span></p>
            <p class="qr-hint" v-if="showQrHint">扫描后显示：{{ qrContentHint }}</p>
          </div>
        </div>

        <!-- 支付状态 -->
        <div class="payment-status" :class="statusClass">
          <i class="fas" :class="statusIcon"></i>
          <span>{{ statusText }}</span>
        </div>
      </div>

      <div class="modal-footer">
        <button class="btn-cancel" @click="handleCancel" :disabled="processing">
          {{ processing ? '处理中...' : '取消支付' }}
        </button>
        <button 
              class="btn-mock-success" 
              @click="handleMockPayment()"
              :disabled="processing || !actualPaymentNo"
            >
              <i class="fas fa-check-circle"></i>
              模拟支付成功
            </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted, onUnmounted } from 'vue'
import { ElMessage } from 'element-plus'
import { paymentApi } from '@/apis/payment'
import { requestUtils } from '@/utils/request'

// Props
const props = defineProps({
  visible: {
    type: Boolean,
    default: false
  },
  orderNo: {
    type: String,
    default: ''
  },
  orderNos: {
    type: Array,
    default: () => []
  },
  payAmount: {
    type: Number,
    default: 0
  },
  paymentMethod: {
    type: Number,
    default: 1
  },
  paymentData: {
    type: Object,
    default: null
  },
  paymentNo: {
    type: String,
    default: ''
  },
  // 是否显示模拟支付按钮
  showMockPayment: {
    type: Boolean,
    default: process.env.NODE_ENV === 'development' // 开发环境默认显示
  }
})

// Emits
const emit = defineEmits(['update:visible', 'payment-success', 'payment-cancel'])

// 状态
const processing = ref(false)
const paymentStatus = ref('pending')
const realQrCodeUrl = ref('')
const qrCodeLoading = ref(false)
const remainingTime = ref(1800) // 30分钟，单位秒
const countdownTimer = ref(null)
const showQrHint = ref(true) // 显示二维码内容提示
const qrContentHint = ref('')

// 仿真二维码相关
const qrSize = ref(21) // 二维码版本1的大小
const qrData = ref([]) // 存储二维码数据矩阵
const qrCodeError = ref(false) // 二维码加载错误标记

// 计算属性
const formattedTime = computed(() => {
  const minutes = Math.floor(remainingTime.value / 60)
  const seconds = remainingTime.value % 60
  return `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`
})

const actualPayAmount = computed(() => {
  return props.paymentData?.amount || props.payAmount || 0
})

const actualPaymentNo = computed(() => {
  return props.paymentNo || props.paymentData?.paymentNo || ''
})

const showLogo = computed(() => {
  // 金额较大时显示logo
  return actualPayAmount.value > 100
})

const statusClass = computed(() => `status-${paymentStatus.value}`)
const statusIcon = computed(() => {
  const icons = {
    pending: 'fa-clock',
    success: 'fa-check-circle',
    failed: 'fa-times-circle'
  }
  return icons[paymentStatus.value] || 'fa-clock'
})
const statusText = computed(() => {
  const texts = {
    pending: '等待支付',
    success: '支付成功',
    failed: '支付失败'
  }
  return texts[paymentStatus.value] || '等待支付'
})

// 方法：生成二维码内容（可根据需要调整）
const generateQRContent = () => {
  const timestamp = Date.now()
  const randomId = Math.random().toString(36).substring(2, 10)
  
  // 几种不同类型的二维码内容
  const qrTypes = [
    // 类型1：模拟支付宝/微信支付链接
    () => {
      const domain = props.paymentMethod === 1 ? 'alipay' : 'weixin'
      qrContentHint.value = '模拟支付链接（仅供测试）'
      return `${domain}://qr/${props.orderNo}?amount=${actualPayAmount.value}&t=${timestamp}&sign=${randomId}`
    },
    
    // 类型2：包含支付号的回调链接
    () => {
      qrContentHint.value = '支付回调测试链接'
      return actualPaymentNo.value ? 
        `https://api.example.com/payment/callback/${actualPaymentNo.value}?status=pending&order=${props.orderNo}` :
        `https://api.example.com/mock/pay?order=${props.orderNo}&amount=${actualPayAmount.value}`
    },
    
    // 类型3：纯文本信息
    () => {
      qrContentHint.value = '订单支付信息文本'
      return `订单支付信息
订单号：${props.orderNo}
金额：¥${actualPayAmount.value.toFixed(2)}
时间：${new Date().toLocaleString()}
状态：待支付
验证码：${randomId.toUpperCase()}`
    },
    
    // 类型4：特定提示页面
    () => {
      qrContentHint.value = '支付成功提示页面'
      return `https://www.example.com/payment/mock-success?order=${props.orderNo}&amount=${actualPayAmount.value}&ref=MOCK_${timestamp}`
    },
    
    // 类型5：生成一个无效的支付协议URL
    () => {
      qrContentHint.value = '无效支付协议（仅供演示）'
      return `mock-payment://pay?order=${props.orderNo}&amount=${actualPayAmount.value}&expire=${Date.now() + 1800000}&nonce=${randomId}`
    },
    
    // 类型6：二维码内容为base64编码的JSON
    () => {
      qrContentHint.value = 'JSON格式支付数据'
      const paymentData = {
        type: 'mock_payment',
        orderNo: props.orderNo,
        amount: actualPayAmount.value,
        timestamp: timestamp,
        method: props.paymentMethod === 1 ? 'alipay' : 'wechat',
        nonce: randomId
      }
      return `data:application/json;base64,${btoa(JSON.stringify(paymentData))}`
    }
  ]
  
  // 随机选择一种类型（或根据特定条件选择）
  const typeIndex = Math.floor(Math.random() * qrTypes.length)
  // 或者固定使用第一种：const typeIndex = 0
  return qrTypes[typeIndex]()
}

// 方法：使用在线API生成二维码
const generateQRCodeWithAPI = async () => {
  qrCodeLoading.value = true
  qrCodeError.value = false
  realQrCodeUrl.value = ''
  
  try {
    const qrContent = generateQRContent()
    console.log('生成的二维码内容:', qrContent)
    
    // 方案1：使用quickchart.io（推荐，支持跨域）
    const quickchartUrl = `https://quickchart.io/qr?text=${encodeURIComponent(qrContent)}&size=200&margin=2&ecLevel=H&dark=000000&light=FFFFFF`
    
    // 方案2：使用goQR.me（备选）
    const goQrUrl = `https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=${encodeURIComponent(qrContent)}&format=png&margin=2&color=000&bgcolor=FFF&ecc=H`
    
    // 方案3：使用QRCode Tiger（备选）
    const qrTigerUrl = `https://qrtiger.com/api/qr/static?text=${encodeURIComponent(qrContent)}&size=200&color=000000&bgColor=FFFFFF`
    
    // 使用第一个服务，如果失败可以尝试其他
    const apiUrls = [quickchartUrl, goQrUrl, qrTigerUrl]
    
    // 测试URL可用性
    for (let i = 0; i < apiUrls.length; i++) {
      try {
        const testResponse = await fetch(apiUrls[i], { method: 'HEAD', mode: 'no-cors' })
        // 如果HEAD请求成功，使用该URL
        realQrCodeUrl.value = apiUrls[i]
        break
      } catch (e) {
        console.log(`API ${i} 不可用，尝试下一个`)
        continue
      }
    }
    
    // 如果所有API都失败，使用quickchart作为默认
    if (!realQrCodeUrl.value) {
      realQrCodeUrl.value = quickchartUrl
    }
    
    console.log('生成的二维码URL:', realQrCodeUrl.value)
    
    // 预加载图片以确保显示正常
    await new Promise((resolve, reject) => {
      const img = new Image()
      img.onload = resolve
      img.onerror = reject
      img.src = realQrCodeUrl.value
    })
    
  } catch (error) {
    console.error('生成二维码失败:', error)
    qrCodeError.value = true
    realQrCodeUrl.value = ''
    generateSimulatedQRCode()
    ElMessage.warning('二维码生成失败，已切换到仿真模式')
  } finally {
    qrCodeLoading.value = false
  }
}

// 方法：生成仿真二维码数据
const generateSimulatedQRCode = () => {
  const size = qrSize.value
  const data = []
  
  // 初始化所有单元格为白色
  for (let i = 0; i < size; i++) {
    data[i] = []
    for (let j = 0; j < size; j++) {
      data[i][j] = 0 // 0表示白色，1表示黑色
    }
  }
  
  // 添加定位图案（三个角的方块）
  addFinderPattern(data, 0, 0)
  addFinderPattern(data, size - 7, 0)
  addFinderPattern(data, 0, size - 7)
  
  // 添加时序图案
  addTimingPattern(data)
  
  // 添加数据区域（随机生成，但保持一定的模式）
  addDataPattern(data)
  
  // 添加格式信息
  addFormatInfo(data)
  
  qrData.value = data
}
// 计算实际显示的订单号
const displayOrderNo = computed(() => {
  if (props.orderNos && props.orderNos.length > 0) {
    return props.orderNos[0]
  }
  return props.orderNo
})
// 辅助方法：添加定位图案
const addFinderPattern = (data, x, y) => {
  // 7x7的定位图案
  for (let i = 0; i < 7; i++) {
    for (let j = 0; j < 7; j++) {
      if (i === 0 || i === 6 || j === 0 || j === 6 || 
          (i >= 2 && i <= 4 && j >= 2 && j <= 4)) {
        data[x + i][y + j] = 1
      }
    }
  }
}

// 辅助方法：添加时序图案
const addTimingPattern = (data) => {
  const size = data.length
  // 水平时序图案
  for (let i = 8; i < size - 8; i++) {
    data[i][6] = i % 2 === 0 ? 1 : 0
  }
  // 垂直时序图案
  for (let i = 8; i < size - 8; i++) {
    data[6][i] = i % 2 === 0 ? 1 : 0
  }
}

// 辅助方法：添加数据区域
const addDataPattern = (data) => {
  const size = data.length
  // 使用伪随机生成数据，但避开特殊区域
  for (let i = 0; i < size; i++) {
    for (let j = 0; j < size; j++) {
      // 跳过定位图案和时序图案区域
      if (!isSpecialCell(i, j)) {
        // 使用更真实的随机分布（增加黑色概率）
        const rand = Math.random()
        data[i][j] = rand < 0.55 ? 1 : 0 // 增加黑色单元格比例
      }
    }
  }
}

// 辅助方法：添加格式信息
const addFormatInfo = (data) => {
  // 简化的格式信息（实际上二维码有复杂的格式信息）
  const size = data.length
  // 在定位图案周围添加一些固定模式
  for (let i = 0; i < 8; i++) {
    if (i !== 6) { // 避开时序图案
      data[8][i] = i % 2 === 0 ? 1 : 0
      data[i][8] = i % 2 === 0 ? 1 : 0
    }
  }
}

// 计算属性：判断单元格是否为黑色（用于仿真二维码）
const isBlackCell = (row, col) => {
  if (!qrData.value[row - 1] || !qrData.value[row - 1][col - 1]) return false
  return qrData.value[row - 1][col - 1] === 1
}

// 计算属性：判断是否为定位图案
const isFinderPattern = (row, col) => {
  const r = row - 1
  const c = col - 1
  const size = qrSize.value
  
  // 检查三个角的定位图案区域
  const isTopLeft = (r < 7 && c < 7)
  const isTopRight = (r < 7 && c >= size - 7)
  const isBottomLeft = (r >= size - 7 && c < 7)
  
  return isTopLeft || isTopRight || isBottomLeft
}

// 计算属性：判断是否为时序图案
const isTimingPattern = (row, col) => {
  const r = row - 1
  const c = col - 1
  return (r === 6 && c >= 8 && c < qrSize.value - 8) || 
         (c === 6 && r >= 8 && r < qrSize.value - 8)
}

// 辅助方法：判断是否为特殊单元格（定位图案、时序图案等）
const isSpecialCell = (row, col) => {
  const size = qrSize.value
  
  // 定位图案区域
  if ((row < 7 && col < 7) || 
      (row < 7 && col >= size - 7) || 
      (row >= size - 7 && col < 7)) {
    return true
  }
  
  // 时序图案区域
  if (row === 6 || col === 6) {
    return true
  }
  
  // 格式信息区域
  if ((row === 8 && col < 9) || (col === 8 && row < 9)) {
    return true
  }
  
  return false
}

// 二维码图片加载错误处理
const onQrCodeError = () => {
  console.error('二维码图片加载失败')
  qrCodeError.value = true
  realQrCodeUrl.value = ''
  generateSimulatedQRCode()
}

// 刷新二维码
const refreshQRCode = () => {
  if (qrCodeLoading.value || processing.value) return
  generateQRCodeWithAPI()
  startCountdown()
  ElMessage.success('已刷新二维码')
}

// 倒计时方法
const startCountdown = () => {
  if (countdownTimer.value) clearInterval(countdownTimer.value)
  
  remainingTime.value = 900 // 重置为30分钟
  
  countdownTimer.value = setInterval(() => {
    if (remainingTime.value > 0) {
      remainingTime.value--
    } else {
      clearInterval(countdownTimer.value)
      // 二维码过期处理
      paymentStatus.value = 'failed'
      ElMessage.warning('二维码已过期，请刷新后重新生成')
    }
  }, 1000)
}

const stopCountdown = () => {
  if (countdownTimer.value) {
    clearInterval(countdownTimer.value)
    countdownTimer.value = null
  }
}

// 其他方法
const getPaymentMethodText = (method) => {
  const methodMap = {
    1: '支付宝',
    2: '微信支付',
    3: '余额支付'
  }
  return methodMap[method] || '未知支付方式'
}

const handleClose = () => {
  if (!processing.value) {
    stopCountdown()
    emit('update:visible', false)
    emit('payment-cancel')
  }
}

const handleCancel = async () => {
  if (processing.value) return
  
  processing.value = true
  try {
    stopCountdown()
    emit('update:visible', false)
    emit('payment-cancel',actualPaymentNo.value)
  } catch (error) {
    console.error('取消支付失败:', error)
    ElMessage.error('取消支付失败')
  } finally {
    processing.value = false
  }
}

// 模拟支付
const handleMockPayment = async () => {
  if (processing.value) return
  
  if (!actualPaymentNo.value) {
    ElMessage.error('支付信息不完整，缺少支付号')
    return
  }
  
  processing.value = true
  paymentStatus.value = 'pending'
  
  try {
    console.log(`支付号:`, actualPaymentNo.value)
    
    const response = await paymentApi.mockCallback(actualPaymentNo.value)
    
    if (response.code === 1 || response.code === 200) {
        paymentStatus.value = 'success'
        stopCountdown()
        requestUtils.clearCacheForUrl(`/order/user/list`)
        
        // 自动关闭模态框并跳转
        setTimeout(() => {
          emit('update:visible', false)
          emit('payment-success', props.orderNo)
        }, 1500)
    } else {
      paymentStatus.value = 'failed'
      ElMessage.error(response.msg || '模拟支付失败')
    }
  } catch (error) {
    console.error('模拟支付失败:', error)
    paymentStatus.value = 'failed'
    ElMessage.error('模拟支付失败，请重试')
  } finally {
    processing.value = false
  }
}

// 监听visible变化
watch(() => props.visible, (newVal) => {
  if (newVal) {
    // 重置状态
    processing.value = false
    paymentStatus.value = 'pending'
    qrCodeError.value = false
    
    // 生成二维码
    generateQRCodeWithAPI()
    
    // 开始倒计时
    startCountdown()
    
    console.log('支付模态框数据:', {
      orderNo: props.orderNo,
      payAmount: props.payAmount,
      actualPayAmount: actualPayAmount.value,
      paymentMethod: props.paymentMethod,
      paymentData: props.paymentData,
      paymentNo: actualPaymentNo.value
    })
  } else {
    stopCountdown()
  }
})

// 生命周期
onMounted(() => {
  // 初始化仿真二维码数据
  generateSimulatedQRCode()
})

onUnmounted(() => {
  stopCountdown()
})
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 2000;
}

.payment-modal {
  background: white;
  border-radius: 12px;
  width: 90%;
  max-width: 450px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

.modal-header {
  padding: 20px 25px;
  border-bottom: 1px solid #eaeaea;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.modal-header h3 {
  margin: 0;
  font-size: 1.3rem;
  font-weight: bold;
  color: #333;
}

.close-btn {
  background: none;
  border: none;
  font-size: 1.2rem;
  color: #777;
  cursor: pointer;
  transition: color 0.3s;
}

.close-btn:hover {
  color: #333;
}

.modal-body {
  padding: 25px;
}

/* 订单信息 */
.order-info {
  background: #f8f9fa;
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 20px;
}

.order-no {
  font-size: 14px;
  color: #666;
  margin-bottom: 8px;
}

.pay-amount {
  font-size: 16px;
  color: #333;
}

.amount {
  color: #e60012;
  font-weight: bold;
  font-size: 18px;
}

/* 支付方式 */
.payment-method {
  display: flex;
  align-items: center;
  margin-bottom: 25px;
  padding: 12px 15px;
  background: #f8f9fa;
  border-radius: 6px;
}

.method-label {
  font-weight: 600;
  color: #666;
  margin-right: 10px;
}

.method-name {
  color: #333;
  font-weight: 500;
}

/* 二维码区域 */
.qrcode-section {
  text-align: center;
  margin-bottom: 25px;
}

.qrcode-container {
  display: inline-block;
  padding: 20px;
  background: white;
  border: 1px solid #eaeaea;
  border-radius: 8px;
  margin-bottom: 15px;
  min-height: 240px;
  min-width: 240px;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 真实二维码样式 */
.real-qrcode {
  width: 200px;
  height: 200px;
  display: block;
  border: 1px solid #eee;
}

/* 仿真二维码样式 */
.simulated-qrcode {
  width: 200px;
  height: 200px;
  background: white;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  border: 1px solid #eee;
}

.qrcode-grid {
  display: flex;
  flex-direction: column;
  gap: 1px;
  background-color: #fff;
}

.qrcode-row {
  display: flex;
  gap: 1px;
}

.qrcode-cell {
  width: 8px;
  height: 8px;
  background: white;
  transition: background 0.3s;
}

.qrcode-cell.qrcode-black {
  background: #000;
}

.qrcode-cell.qrcode-finder {
  background: #000;
}

.qrcode-cell.qrcode-timing {
  background: #000;
}

/* 仿真二维码中间logo */
.qrcode-logo {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 40px;
  height: 40px;
  background: white;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  border: 2px solid #000;
}

.logo-icon {
  font-size: 24px;
  color: #1677ff; /* 支付宝蓝 */
}

/* 支付宝样式 */
.logo-icon .fa-alipay {
  color: #1677ff;
}

/* 微信样式 */
.logo-icon .fa-weixin {
  color: #07c160;
}

.qrcode-tips {
  color: #666;
  font-size: 14px;
}

.expire-time {
  margin-top: 5px;
  color: #e60012;
}

.time {
  font-weight: bold;
}

.qr-hint {
  margin-top: 8px;
  font-size: 12px;
  color: #888;
  background: #f5f5f5;
  padding: 5px 10px;
  border-radius: 4px;
  display: inline-block;
}

/* 二维码加载中 */
.qrcode-loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 200px;
  width: 200px;
}

.qrcode-loading i {
  font-size: 40px;
  color: #27ba9b;
  margin-bottom: 15px;
}

.qrcode-loading p {
  color: #666;
  font-size: 14px;
}

/* 支付状态 */
.payment-status {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 12px;
  border-radius: 6px;
  margin-bottom: 20px;
  font-weight: 500;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
  border: 1px solid #ffeaa7;
}

.status-success {
  background: #d1edff;
  color: #0c5460;
  border: 1px solid #bee5eb;
}

.status-failed {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

.payment-status i {
  margin-right: 8px;
}

/* 模态框底部 */
.modal-footer {
  padding: 20px 25px;
  border-top: 1px solid #eaeaea;
  display: flex;
  gap: 15px;
  flex-wrap: wrap;
}

.btn-cancel {
  flex: 1;
  min-width: 120px;
  background: #f5f5f5;
  color: #666;
  border: 1px solid #ddd;
  padding: 12px;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 500;
  transition: all 0.3s;
}

.btn-cancel:hover:not(:disabled) {
  background: #e8e8e8;
}

.btn-cancel:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn-confirm {
  flex: 1;
  min-width: 120px;
  background: #27ba9b;
  color: white;
  border: none;
  padding: 12px;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 500;
  transition: all 0.3s;
}

.btn-confirm:hover:not(:disabled) {
  background: #1e9e85;
  transform: translateY(-1px);
}

.btn-confirm:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}


.btn-mock-success{
  flex: 1;
  padding: 12px;
  border-radius: 6px;
  border: none;
  cursor: pointer;
  font-weight: 500;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: all 0.3s;
}

.btn-mock-success {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.btn-mock-success:hover:not(:disabled) {
  background: #c3e6cb;
  transform: translateY(-1px);
}

.btn-mock-success:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.mock-tips {
  text-align: center;
  font-size: 12px;
  color: #888;
  background: #f9f9f9;
  padding: 8px;
  border-radius: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
}

.mock-tips i {
  color: #ffc107;
}

/* 响应式设计 - 新增部分 */
@media (max-width: 480px) {
  .mock-buttons {
    flex-direction: column;
  }
  
  .btn-mock-success, .btn-mock-failed {
    width: 100%;
  }
  .payment-modal {
    width: 95%;
    margin: 20px;
  }
  
  .modal-body {
    padding: 20px 15px;
  }
  
  .real-qrcode, .simulated-qrcode {
    width: 150px;
    height: 150px;
  }
  
  .qrcode-cell {
    width: 6px;
    height: 6px;
  }
  
  .qrcode-logo {
    width: 30px;
    height: 30px;
  }
  
  .logo-icon {
    font-size: 18px;
  }
  
  .qrcode-loading {
    height: 150px;
    width: 150px;
  }
  
  .qrcode-loading i {
    font-size: 30px;
  }
  
  .modal-footer {
    flex-direction: column;
  }
  
  .btn-cancel, .btn-confirm, .btn-refresh {
    min-width: 100%;
  }
}
</style>