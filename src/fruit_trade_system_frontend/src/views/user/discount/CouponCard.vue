<template>
  <div class="coupon-card" :class="couponCardClass" @click="showCouponDetail">
    <!-- 优惠券左侧内容 -->
    <div class="coupon-left">
      <div class="coupon-value">
        <span class="value-text" v-if="coupon.type === 1">
          ¥{{ coupon.discountAmount }}
        </span>
        <span class="value-text" v-else-if="coupon.type === 2">
          {{ (coupon.discountPercent * 10).toFixed(0) }}折
        </span>
      </div>
      <div class="coupon-type">
        {{ getCouponTypeText(coupon.type) }}
      </div>
    </div>

    <!-- 优惠券右侧内容 -->
    <div class="coupon-right">
      <div class="coupon-name">{{ coupon.name }}</div>
      <div class="coupon-condition">
        <span v-if="coupon.minAmount > 0">满{{ coupon.minAmount }}元可用</span>
        <span v-else>无门槛使用</span>
      </div>
      <div class="coupon-time">
        有效期至：{{ formatDate(coupon.expireTime) }}
      </div>
    </div>

    <!-- 使用状态标签 -->
    <div class="coupon-status" :class="getStatusClass(coupon)">
      {{ getStatusText(coupon) }}
    </div>
  </div>

  <!-- 优惠券详情模态框 -->
  <div class="modal-overlay" :class="{ active: showDetailModal }" @click="closeDetailModal">
    <div class="modal-content coupon-detail-modal" @click.stop>
      <div class="modal-header">
        <h3>优惠券详情</h3>
        <button class="close-btn" @click="closeDetailModal">
          <i class="fas fa-times"></i>
        </button>
      </div>

      <div class="modal-body">
        <!-- 优惠券基本信息 -->
        <div class="coupon-detail-header" :class="couponCardClass">
          <div class="detail-value">
            <span v-if="coupon.type === 1">
              ¥{{ coupon.discountAmount }}
            </span>
            <span v-else-if="coupon.type === 2">
              {{ (coupon.discountPercent * 10).toFixed(0) }}折
            </span>
          </div>
          <div class="detail-info">
            <div class="detail-name">{{ coupon.name }}</div>
            <div class="detail-condition">
              <span v-if="coupon.minAmount > 0">满{{ coupon.minAmount }}元可用</span>
              <span v-else>无门槛使用</span>
            </div>
          </div>
        </div>

        <!-- 详细规则 -->
        <div class="detail-rules">
          <div class="rule-item">
            <span class="rule-label">优惠券类型：</span>
            <span class="rule-value">{{ getCouponTypeText(coupon.type) }}</span>
          </div>
          
          <div class="rule-item" v-if="coupon.type === 2 && coupon.maxDiscountAmount">
            <span class="rule-label">最高优惠：</span>
            <span class="rule-value">¥{{ coupon.maxDiscountAmount }}</span>
          </div>

          <div class="rule-item">
            <span class="rule-label">使用范围：</span>
            <span class="rule-value">{{ getUseScopeText(coupon.useScope) }}</span>
          </div>

          <div class="rule-item">
            <span class="rule-label">有效期：</span>
            <span class="rule-value">
              至 {{ formatDateTime(coupon.expireTime) }}
            </span>
          </div>

          <div class="rule-item">
            <span class="rule-label">使用说明：</span>
            <span class="rule-value">{{ coupon.description || '暂无说明' }}</span>
          </div>

          <div class="rule-item">
            <span class="rule-label">领取时间：</span>
            <span class="rule-value">
              {{ formatDateTime(coupon.receivedTime) }}
            </span>
          </div>

          <div class="rule-item" v-if="coupon.usedTime">
            <span class="rule-label">使用时间：</span>
            <span class="rule-value">
              {{ formatDateTime(coupon.usedTime) }}
            </span>
          </div>
        </div>

        <!-- 使用按钮 -->
        <div class="detail-actions" v-if="isAvailable(coupon)">
          <button class="use-btn" @click="useCoupon">立即使用</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'

// 定义props
const props = defineProps({
  coupon: {
    type: Object,
    required: true,
    default: () => ({})
  }
})

// 响应式数据
const showDetailModal = ref(false)

// 计算优惠券卡片样式类
const couponCardClass = computed(() => {
  const status = getCouponStatus(props.coupon)
  return {
    'coupon-available': status === 'available',
    'coupon-used': status === 'used',
    'coupon-expired': status === 'expired'
  }
})

// 获取优惠券类型文本
const getCouponTypeText = (type) => {
  const typeMap = {
    1: '满减券',
    2: '折扣券'
  }
  return typeMap[type] || '未知类型'
}

// 获取使用范围文本
const getUseScopeText = (scope) => {
  const scopeMap = {
    1: '全场通用',
    2: '指定分类',
    3: '指定商品'
  }
  return scopeMap[scope] || '未知范围'
}

// 获取优惠券状态
const getCouponStatus = (coupon) => {
  const now = new Date()
  const expireTime = new Date(coupon.expireTime)
  
  if (coupon.status === 2) return 'used' // 已使用
  if (now > expireTime) return 'expired' // 已过期
  if (coupon.status === 1) return 'available' // 可使用
  return 'expired' // 默认已过期
}

// 获取状态文本
const getStatusText = (coupon) => {
  const statusMap = {
    available: '可使用',
    used: '已使用',
    expired: '已过期'
  }
  return statusMap[getCouponStatus(coupon)]
}

// 获取状态样式类
const getStatusClass = (coupon) => {
  return `status-${getCouponStatus(coupon)}`
}

// 检查是否可用
const isAvailable = (coupon) => {
  return getCouponStatus(coupon) === 'available'
}

// 日期格式化
const formatDate = (dateString) => {
  const date = new Date(dateString)
  return `${date.getFullYear()}.${date.getMonth() + 1}.${date.getDate()}`
}

const formatDateTime = (dateString) => {
  const date = new Date(dateString)
  return date.toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// 显示详情模态框
const showCouponDetail = () => {
  showDetailModal.value = true
}

// 关闭详情模态框
const closeDetailModal = () => {
  showDetailModal.value = false
}

// 使用优惠券
const useCoupon = () => {
  console.log('使用优惠券:', props.coupon)
  alert('使用优惠券功能开发中...')
  closeDetailModal()
}
</script>

<style scoped>
/* 样式保持不变，与之前相同 */
.coupon-card {
  position: relative;
  display: flex;
  height: 120px;
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  border-radius: 8px;
  margin-bottom: 15px;
  cursor: pointer;
  transition: all 0.3s ease;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.coupon-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
}

/* 不同状态的优惠券样式 */
.coupon-available {
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
}

.coupon-used {
  background: linear-gradient(135deg, #95a5a6, #7f8c8d);
}

.coupon-expired {
  background: linear-gradient(135deg, #bdc3c7, #95a5a6);
}

/* 左侧样式 */
.coupon-left {
  position: relative;
  width: 120px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  color: white;
  padding: 15px;
}

.coupon-left::after {
  content: '';
  position: absolute;
  right: -10px;
  top: 10px;
  bottom: 10px;
  width: 20px;
  background: 
    radial-gradient(circle at 0 10px, transparent 10px, var(--bg-third) 10px) 0 10px,
    radial-gradient(circle at 0 30px, transparent 10px, var(--bg-third) 10px) 0 30px,
    radial-gradient(circle at 0 50px, transparent 10px, var(--bg-third) 10px) 0 50px,
    radial-gradient(circle at 0 70px, transparent 10px, var(--bg-third) 10px) 0 70px,
    radial-gradient(circle at 0 90px, transparent 10px, var(--bg-third) 10px) 0 90px;
  background-size: 20px 20px;
  background-repeat: repeat-y;
}

.value-text {
  font-size: 28px;
  font-weight: bold;
  margin-bottom: 5px;
}

.coupon-type {
  font-size: 12px;
  opacity: 0.9;
}

/* 右侧样式 */
.coupon-right {
  flex: 1;
  padding: 15px;
  background: var(--bg-third);
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.coupon-name {
  font-size: 16px;
  font-weight: bold;
  color: var(--text-primary);
  margin-bottom: 8px;
}

.coupon-condition {
  font-size: 12px;
  color: #666;
  margin-bottom: 5px;
}

.coupon-time {
  font-size: 11px;
  color: #999;
}

/* 状态标签 */
.coupon-status {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 2px 8px;
  border-radius: 10px;
  font-size: 10px;
  color: white;
}

.status-available {
  background: rgba(255, 255, 255, 0.3);
}

.status-used {
  background: rgba(149, 165, 166, 0.8);
}

.status-expired {
  background: rgba(189, 195, 199, 0.8);
}

/* 模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  opacity: 0;
  visibility: hidden;
  transition: all 0.3s ease;
}

.modal-overlay.active {
  opacity: 1;
  visibility: visible;
}

.coupon-detail-modal {
  background-color: white;
  border-radius: 12px;
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
  transform: translateY(-20px);
  transition: transform 0.3s ease;
}

.modal-overlay.active .coupon-detail-modal {
  transform: translateY(0);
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
  width: 40px;
  height: 40px;
  border-radius: 50%;
  border: none;
  background: var(--bg-secondary, #f0f0f0);
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.close-btn:hover {
  background: var(--bg-main);
  transform: rotate(90deg);
}

.modal-body {
  padding: 0;
}

/* 详情头部 */
.coupon-detail-header {
  display: flex;
  align-items: center;
  padding: 25px;
  color: white;
  border-radius: 12px 12px 0 0;
}

.detail-value {
  font-size: 36px;
  font-weight: bold;
  margin-right: 20px;
}

.detail-info {
  flex: 1;
}

.detail-name {
  font-size: 18px;
  font-weight: bold;
  margin-bottom: 5px;
}

.detail-condition {
  font-size: 14px;
  opacity: 0.9;
}

/* 详情规则 */
.detail-rules {
  padding: 25px;
}

.rule-item {
  display: flex;
  margin-bottom: 15px;
  padding-bottom: 15px;
  border-bottom: 1px solid #f0f0f0;
}

.rule-item:last-child {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.rule-label {
  width: 80px;
  font-weight: 600;
  color: #666;
  font-size: 14px;
  flex-shrink: 0;
}

.rule-value {
  flex: 1;
  color: #333;
  font-size: 14px;
  line-height: 1.4;
}

/* 使用按钮 */
.detail-actions {
  padding: 0 25px 25px;
  text-align: center;
}

.use-btn {
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  color: white;
  border: none;
  padding: 12px 30px;
  border-radius: 25px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.use-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
}

/* 响应式设计 */
@media (max-width: 480px) {
  .coupon-card {
    height: 100px;
  }
  
  .value-text {
    font-size: 24px;
  }
  
  .coupon-left {
    width: 100px;
  }
  
  .coupon-name {
    font-size: 14px;
  }
  
  .detail-value {
    font-size: 28px;
  }
  
  .rule-item {
    flex-direction: column;
    gap: 5px;
  }
  
  .rule-label {
    width: auto;
  }
}
</style>