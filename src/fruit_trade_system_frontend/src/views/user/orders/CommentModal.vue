<template>
  <div class="modal-overlay" :class="{ active: show }" @click="handleOutsideClick">
    <div class="modal-content" style="max-width: 800px;">
      <div class="modal-header">
        <div class="modal-title">评价订单</div>
        <button class="close-btn" @click="close">
          <i class="fas fa-times"></i>
        </button>
      </div>
      <div class="modal-body">
        <!-- 订单信息 -->
        <div class="order-info">
          <div class="info-item">
            <span class="label">订单号：</span>
            <span class="value">{{ order?.orderNo }}</span>
          </div>
          <div class="info-item">
            <span class="label">卖家：</span>
            <span class="value">{{ order?.sellerName }}</span>
          </div>
          <div class="info-item">
            <span class="label">下单时间：</span>
            <span class="value">{{ formatDate(order?.createdAt) }}</span>
          </div>
        </div>

        <!-- 商品列表 -->
        <div class="product-comment-list">
          <div 
            v-for="item in orderItems" 
            :key="item.id"
            class="product-comment-item"
            :class="{ 'disabled': item.reviewStatus === 1 }"
          >
            <div class="product-info">
              <div class="product-img">
                <img 
                  :src="item.productImage" 
                  :alt="item.productName"
                  @error="handleImageError"
                >
              </div>
              <div class="product-details">
                <div class="product-name">{{ item.productName }}</div>
                <div class="product-spec">
                  <span class="price">¥{{ item.price.toFixed(2) }}</span>
                  <span class="quantity">×{{ item.quantity }}</span>
                </div>
                <div v-if="item.reviewStatus === 1" class="review-status">
                  <i class="fas fa-check-circle"></i>
                  <span>已评价</span>
                </div>
              </div>
            </div>

            <!-- 评论区域 -->
            <div v-if="item.reviewStatus === 0" class="comment-area">
              <div class="form-group">
                <div class="rating-section" v-if="item.reviewStatus === 0">
                  <label>商品评分（1-5星）</label>
                  <div class="rating-stars">
                    <el-rate
                      v-model="tempRatings[item.productId]"
                      :max="5"
                      :disabled="itemLoading[item.productId]"
                      allow-half
                      show-score
                      text-color="#ff9900"
                      score-template="{value}分"
                      @change="handleRatingChange(item.productId)"
                    />
                  </div>
                </div>
                <label>评价内容</label>
                <div class="comment-hint">
                </div>
                <textarea 
                  v-model="tempComments[item.productId]"
                  :placeholder="`评价 ${item.productName}...`"
                  :rows="3"
                  :disabled="itemLoading[item.productId]"
                ></textarea>
              </div>
              
              <div class="action-buttons">
                <button 
                  class="action-btn submit-btn"
                  :disabled="itemLoading[item.productId]"
                  @click="submitProductComment(item.productId)"
                >
                  <span v-if="itemLoading[item.productId]">
                    <i class="fas fa-spinner fa-spin"></i> 提交中...
                  </span>
                  <span v-else>
                    <i class="fas fa-check"></i> 提交评价
                  </span>
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <div class="modal-footer-info" v-if="hasPendingComments">
          还有 {{ pendingCommentCount }} 个商品等待评价
        </div>
        <button 
          class="modal-btn confirm-btn" 
          @click="close"
          
        >
          {{ '关闭' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, nextTick } from 'vue'
import { useCommentStore } from '@/stores/commentStore'
import { ElMessage } from 'element-plus'
import { requestUtils } from '@/utils/request'
import { ElRate } from 'element-plus'
import { fruitApi } from '@/apis/fruit'

const props = defineProps({
  show: {
    type: Boolean,
    default: false
  },
  order: {
    type: Object,
    default: () => ({})
  }
})

const emit = defineEmits(['close', 'refresh'])

const tempRatings = ref({})
const commentStore = useCommentStore()
const tempComments = ref({})
const itemLoading = ref({})

// 计算属性
const orderItems = computed(() => {
  return props.order?.items || []
})
// 获取提交按钮文本
const getSubmitButtonText = computed(() => (productId) => {
  const hasComment = tempComments.value[productId]?.trim()
  const hasRating = tempRatings.value[productId] > 0
  
  if (hasRating && hasComment) return '提交评价'
  if (hasRating && !hasComment) return '提交评分'
  if (!hasRating && hasComment) return '提交评论'
  return '提交'
})
const hasPendingComments = computed(() => {
  return orderItems.value.some(item => item.reviewStatus === 0)
})

const pendingCommentCount = computed(() => {
  return orderItems.value.filter(item => item.reviewStatus === 0).length
})

// 监听订单变化，初始化临时评论
watch(() => props.order, (newOrder) => {
  if (newOrder) {
    tempComments.value = {}
    itemLoading.value = {}
    // 为每个待评价商品初始化空评论
    newOrder.items.forEach(item => {
      if (item.reviewStatus === 0) {
        tempComments.value[item.productId] = ''
      }
    })
  }
}, { immediate: true })

// 方法
const formatDate = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit'
  })
}

const handleImageError = (event) => {
  event.target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg'
}

const handleOutsideClick = (event) => {
  if (event.target.classList.contains('modal-overlay')) {
    close()
  }
}

const close = () => {
  emit('close')
}

const submitProductComment = async (productId) => {
  const comment = tempComments.value[productId]?.trim() || ''
  const rating = tempRatings.value[productId] || 0
  
  // 如果没有评分，则提示用户
  if (rating <= 0) {
    ElMessage.warning('请为商品评分')
    return
  }
  
  // 设置当前商品的加载状态
  itemLoading.value[productId] = true
  try {
    // 并行执行评论和评分
    const promises = []
    
    // 提交评论（如果有评论或允许空评论）
    if (comment !== '' || true) { // 根据您的业务逻辑调整
      promises.push(
        commentStore.submitComment(
          props.order.orderNo,
          productId,
          comment,
          props.order.customerId,
          props.order.sellerId
        )
      )
    }
    
    // 提交评分
    promises.push(
      fruitApi.evaluateFruit({
        id: productId,
        rating: rating
      })
    )
    
    // 等待所有请求完成
    const results = await Promise.allSettled(promises)
    
    // 检查结果
    const commentSuccess = results[0]?.status === 'fulfilled' ? results[0].value : false
    const ratingSuccess = results[1]?.status === 'fulfilled' 
      ? results[1].value?.code === 1 
      : false
    
    if (commentSuccess || ratingSuccess) {
      // 找到对应的商品项，更新状态为已评价
      const itemIndex = orderItems.value.findIndex(item => item.productId === productId)
      if (itemIndex !== -1) {
        orderItems.value[itemIndex].reviewStatus = 1
      }
      
      // 移除临时评论和评分
      delete tempComments.value[productId]
      delete tempRatings.value[productId]
      
      // 显示成功消息
      let successMsg = ''
      if (commentSuccess && ratingSuccess) {
        successMsg = '评价和评分提交成功'
      } else if (ratingSuccess) {
        successMsg = '评分提交成功'
      } else if (commentSuccess) {
        successMsg = '评价提交成功'
      }
      
      ElMessage.success(successMsg)
      
      // 检查是否所有商品都已评价
      if (!hasPendingComments.value) {
        // 所有商品都已评价，自动关闭模态框并刷新订单列表
        setTimeout(() => {
          close()
          requestUtils.clearCacheForUrl(`/order/user/list`)
          emit('refresh')
        }, 1500)
      }
    } else {
      // 处理失败情况
      let errorMsg = '提交失败，请重试'
      if (results[0]?.status === 'rejected') {
        errorMsg = '评论提交失败: ' + (results[0].reason?.message || '未知错误')
      } else if (results[1]?.status === 'rejected') {
        errorMsg = '评分提交失败: ' + (results[1].reason?.message || '未知错误')
      }
      ElMessage.error(errorMsg)
    }
  } catch (err) {
    ElMessage.error(err.message || '提交失败，请重试')
  } finally {
    // 移除加载状态
    delete itemLoading.value[productId]
  }
}
// 检查评分是否为空
const isRatingEmpty = (productId) => {
  return !tempRatings.value[productId] || tempRatings.value[productId] <= 0
}

// 处理评分变化
const handleRatingChange = (productId) => {
  const rating = tempRatings.value[productId]
  if (rating && (rating < 0 || rating > 5)) {
    ElMessage.warning('评分必须在0-5分之间')
    tempRatings.value[productId] = 0
  }
}
// 监听show变化，当模态框关闭时重置状态
watch(() => props.show, (newVal) => {
  if (!newVal) {
    // 重置状态
    tempComments.value = {}
    tempRatings.value = {}
    itemLoading.value = {}
  }
})
watch(() => props.order, (newOrder) => {
  if (newOrder) {
    tempComments.value = {}
    tempRatings.value = {}
    itemLoading.value = {}
    // 为每个待评价商品初始化空评论和评分
    newOrder.items.forEach(item => {
      if (item.reviewStatus === 0) {
        tempComments.value[item.productId] = ''
        tempRatings.value[item.productId] = 0
      }
    })
  }
}, { immediate: true })
</script>

<style scoped>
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

.modal-content {
  background-color: var(--bg-card);
  border-radius: 12px;
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
  transform: translateY(-20px);
  transition: transform 0.3s ease;
}

.modal-overlay.active .modal-content {
  transform: translateY(0);
}

.modal-header {
  padding: 20px 25px;
  border-bottom: 1px solid #eaeaea;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.modal-title {
  font-size: 1.3rem;
  font-weight: bold;
  color: var(--text-primary);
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
  padding: 25px;
}

/* 订单信息样式 */
.order-info {
  background: #f9f9f9;
  border-radius: 8px;
  padding: 15px;
  margin-bottom: 20px;
  border: 1px solid var(--bd-card);
}

.info-item {
  display: flex;
  margin-bottom: 8px;
  font-size: 14px;
}

.info-item .label {
  color: #666;
  min-width: 80px;
}

.info-item .value {
  color: #333;
  font-weight: 500;
}

/* 商品评论项样式 */
.product-comment-list {
  max-height: 400px;
  overflow-y: auto;
}

.product-comment-item {
  background: var(--bg-third);
  border-radius: 8px;
  padding: 15px;
  margin-bottom: 15px;
  border: 1px solid var(--bd-card);
}

.product-comment-item.disabled {
  opacity: 0.7;
  background: #f5f5f5;
}

.product-info {
  display: flex;
  gap: 15px;
  margin-bottom: 15px;
}

.product-img {
  width: 60px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  flex-shrink: 0;
}

.product-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-details {
  flex: 1;
}

.product-name {
  font-weight: 600;
  margin-bottom: 5px;
}

.product-spec {
  display: flex;
  gap: 15px;
  color: #666;
  font-size: 14px;
}
.price{
  color:#e60012;
  font-weight: bold;
}
.review-status {
  margin-top: 5px;
  color: #5EB69C;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 5px;
}

.review-status i {
  font-size: 16px;
}

/* 评论区域样式 */
.comment-area {
  border-top: 1px solid #eee;
  padding-top: 15px;
}

.comment-area .form-group {
  margin-bottom: 15px;
}

.comment-hint {
  margin-bottom: 8px;
  color: #666;
  font-size: 12px;
}

.comment-area textarea {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  resize: vertical;
  font-family: inherit;
}

.comment-area textarea:focus {
  transition: all 0.5s;
  outline: none;
  border-color: #5EB69C;
  box-shadow: 0 0 0 2px rgba(94, 182, 156, 0.2);
}

.comment-area textarea:disabled {
  background: #f5f5f5;
  cursor: not-allowed;
}

/* 操作按钮样式 */
.action-buttons {
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

.action-btn {
  padding: 8px 16px;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 5px;
  border: none;
  transition: all 0.3s ease;
}

.action-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.submit-btn {
  background: #5EB69C;
  color: white;
}

.submit-btn:hover:not(:disabled) {
  background: #4CAF89;
}

/* 模态框底部信息 */
.modal-footer-info {
  flex: 1;
  color: #666;
  font-size: 14px;
}

.modal-footer {
  padding: 15px 25px;
  border-top: 1px solid #eaeaea;
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

.modal-btn {
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.confirm-btn {
  background-color: var(--bg-secondary);
  color: var(--text-primary);
  border: 1px solid var(--bd-card)
}

.confirm-btn:hover {
  background: #e9ecef;
}


/* 加载状态 */
.loading-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(255, 255, 255, 0.8);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 10;
}
</style>