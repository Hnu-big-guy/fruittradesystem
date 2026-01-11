<template>
  <div class="modal-overlay" :class="{ active: show }" @click="handleModalClick">
    <div class="modal-content">
      <div class="modal-header">
        <div class="modal-title">选择售后商品</div>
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
            <span class="label">下单时间：</span>
            <span class="value">{{ formatDate(order?.createdAt) }}</span>
          </div>
          <div class="order-tip">
            <i class="fas fa-info-circle"></i>
            请选择需要申请售后的商品
          </div>
          <div class="order-discount" v-if="order.discountAmount>0">
            <i class="fas fa-info-circle"></i>
            优惠券折扣：￥{{ order.discountAmount }}
          </div>
        </div>
        
        <!-- 商品列表 -->
        <div class="product-list">
          <div 
            v-for="item in order?.items" 
            :key="item.id" 
            class="product-item"
            :class="{ 
              'has-after-sale': item.afterSaleStatus && item.afterSaleStatus !== 3,
              'access-sale':item.afterSaleStatus===3,
              'can-apply': canApplyItem(item)
            }"
          >
            <div class="product-img">
              <img 
                :src="item.productImage" 
                :alt="item.productName"
                @error="handleImageError"
              >
            </div>
            
            <div class="product-details">
              <h4 class="product-name">{{ item.productName }}</h4>
              <div class="product-spec">
                <span class="price">¥{{ item.price.toFixed(2) }}</span>
                <span class="quantity">×{{ item.quantity }}</span>
                <span class="total">最大可退: ¥{{ calculateMaxRefund(item,order) }}</span>
              </div>
              
              <!-- 售后状态 -->
              <div v-if="item.afterSaleStatus && item.afterSaleStatus !== 3" class="after-sale-status">
                <span :class="getStatusClass(item.afterSaleStatus)">
                  {{ item.afterSaleStatusText }}
                </span>
                <span v-if="item.afterSaleStatus === 1" class="status-tip">(等待商家审核)</span>
                <span v-if="item.afterSaleStatus === 2" class="status-tip">(等待管理员仲裁)</span>
              </div>
              
              <!-- 可申请售后提示 -->
              <div v-else-if="canApplyItem(item)" class="can-apply-tip">
                <i class="fas fa-check-circle"></i>
                可申请售后
              </div>
              
              <!-- 不可申请售后提示 -->
              <div v-else class="access-tip">
                <i class="fas fa-check"></i>
                申请通过
              </div>
            </div>
            
            <!-- 操作按钮 -->
            <div class="product-actions">
              <!-- 状态1或2：显示取消申请按钮 -->
              <div 
                v-if="item.afterSaleStatus === 1 || item.afterSaleStatus === 2"
                class="status-hint"
              >
                <i class="fas fa-info-circle"></i>
                取消售后请到"我的售后"页面操作
              </div>
              
              <!-- 可申请售后：显示申请按钮 -->
              <button 
                v-else-if="canApplyItem(item)"
                class="action-btn apply-btn"
                @click="selectItem(item)"
                :disabled="checkingApplyStatus[item.id]"
              >
                <template v-if="checkingApplyStatus[item.id]">
                  <i class="fas fa-spinner fa-spin"></i>
                  检查中...
                </template>
                <template v-else>
                  申请售后
                </template>
              </button>
              
              <!-- 拒绝通过：重新申请 -->
               <!-- TODO：暂时无法判断 -->
              <button 
                v-else-if="item.afterSaleStatus === 0"
                class="action-btn reapply-btn"
                @click="selectItem(item)"
                :disabled="checkingApplyStatus[item.id]"
              >
                重新申请
              </button>
              
              <!-- 其他状态 -->
              <div v-else class="view-detail">
                <button class="action-btn detail-btn" @click="viewAfterSaleDetail(item)" v-if="item.afterSaleStatus">
                  申请通过
                </button>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 售后说明 -->
        <div class="after-sale-instructions">
          <div class="instructions-header">
            <i class="fas fa-lightbulb"></i>
            <span>售后说明</span>
          </div>
          <ul class="instructions-list">
            <li>每个商品同时只能有一个进行中的售后申请</li>
            <li>状态为"待商家审核"或"待管理员仲裁"时，可以取消售后申请</li>
            <li>取消后可以重新申请售后</li>
          </ul>
        </div>
      </div>
      
      <div class="modal-footer">
        <button 
          class="modal-btn cancel-btn" 
          @click="close"
          type="button"
        >
          关闭
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useAfterSaleStore } from '@/stores/afterSaleStore'
import { useAuthStore } from '@/stores/authStore'

interface Props {
  show: boolean
  order: any // 订单信息
}

interface Emits {
  (e: 'close'): void
  (e: 'select-item', item: any): void
  (e: 'cancel-success'): void // 取消成功事件
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

const afterSaleStore = useAfterSaleStore()
const authStore = useAuthStore()
const checkingApplyStatus = ref<Record<number, boolean>>({})
const cancellingStatus = ref<Record<number, boolean>>({})

// 方法
const handleModalClick = (event: MouseEvent) => {
  if ((event.target as HTMLElement).classList.contains('modal-overlay')) {
    close()
  }
}

const close = () => {
  emit('close')
}

const formatDate = (dateString: string) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const handleImageError = (event: Event) => {
  const target = event.target as HTMLImageElement
  target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg'
}

// 判断商品是否可以申请售后
const canApplyItem = (item: any) => {
  // 没有售后状态的商品可以申请
  return !item.afterSaleStatus
}

// 获取售后状态文本
const getStatusText = (status: number) => {
  const statusMap: Record<number, string> = {
    1: '待审核',
    2: '待商家处理',
    3: '处理中',
    4: '商家拒绝',
    5: '审核拒绝',
    6: '已完成',
    7: '已取消'
  }
  return statusMap[status] || ''
}

// 获取售后状态样式类
const getStatusClass = (status: number) => {
  const classMap: Record<number, string> = {
    1: 'pending',
    2: 'pending',
    3: 'processing',
    4: 'rejected',
    5: 'rejected',
    6: 'completed',
    7: 'cancelled'
  }
  return classMap[status] || ''
}

// 选择商品申请售后
const selectItem = async (item: any) => {
  checkingApplyStatus.value[item.id] = true
  try {
    // 检查是否可以申请售后
    const canApply = await afterSaleStore.checkCanApply(item.id)
    console.log(canApply);
    
    if (canApply) {
      emit('select-item', item)
    } else {
      ElMessage.warning('该商品当前无法申请售后')
    }
  } catch (error) {
    ElMessage.error('检查申请资格失败')
  } finally {
    checkingApplyStatus.value[item.id] = false
  }
}
const calculateMaxRefund = (item: any, order: any) => {
  // 计算商品原价总金额
  const itemTotal = item.price * item.quantity;
  
  // 计算订单总原价
  const orderTotal = order.items.reduce((sum: number, i: any) => {
    return sum + (i.price * i.quantity);
  }, 0);
  
  // 计算该商品分摊的优惠券金额（按比例）
  const itemDiscount = (itemTotal / orderTotal) * (order.discountAmount || 0);
  
  // 最大可退款金额 = 商品原价总金额 - 分摊的优惠券金额
  const maxRefund = itemTotal - itemDiscount;
  
  return maxRefund > 0 ? maxRefund.toFixed(2) : '0.00';
}
// 查看售后详情（暂时简单处理）
const viewAfterSaleDetail = (item: any) => {
  // ElMessage.info('售后详情功能暂未实现')
}
</script>

<style scoped>
/* 模态框基础样式 */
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
  max-width: 800px;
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
  background: #f8f9ff;
  align-items: center;
  justify-content: center;
  border: none;
  color: #999;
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

.modal-footer {
  padding: 15px 25px;
  border-top: 1px solid #eaeaea;
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

/* 订单信息样式 - 与评价模态框一致 */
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

.order-tip,
.order-discount {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #5EB69C;
  font-weight: 500;
  padding: 8px;
  background: rgba(94, 182, 156, 0.1);
  border-radius: 6px;
  margin-top: 8px;
}

.order-tip i,
.order-discount i {
  font-size: 16px;
}
.order-discount {
  color: rgb(245, 179, 57);
  background: rgba(182, 166, 94, 0.1);
}
/* 商品列表样式 */
.product-list {
  max-height: 400px;
  overflow-y: auto;
  margin-bottom: 20px;
  padding-right: 5px;
}

.product-item {
  display: flex;
  padding: 15px;
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  margin-bottom: 10px;
  background: var(--bg-card);
  transition: all 0.3s ease;
  align-items: center;
}

.product-item:hover {
  border-color: #5EB69C;
  box-shadow: 0 2px 8px rgba(94, 182, 156, 0.1);
}

.product-item.has-after-sale {
  background: rgba(230, 162, 60, 0.05);
}

.product-item.can-apply {
  background: rgba(23, 1, 145, 0.05);
}

.product-img {
  width: 80px;
  height: 80px;
  border-radius: 6px;
  overflow: hidden;
  flex-shrink: 0;
  margin-right: 15px;
}

.product-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-details {
  flex: 1;
  min-width: 0;
}

.product-name {
  margin: 0 0 8px 0;
  font-size: 16px;
  color: var(--text-primary);
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.product-spec {
  display: flex;
  gap: 15px;
  margin-bottom: 8px;
  font-size: 14px;
  color: var(--text-secondary);
}

.product-spec .price {
  color: #e60012;
  font-weight: 500;
}

.product-spec .total {
  color: #27ba9b;
  font-weight: 500;
}
.product-item.access-sale {
  background: rgba(2, 118, 49, 0.05);
}
.after-sale-status {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-top: 5px;
}

.after-sale-status span:first-child {
  padding: 3px 8px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.after-sale-status .pending {
  background-color: #fff8e6;
  color: #e67e22;
}

.after-sale-status .processing {
  background-color: #e8f6f1;
  color: #5EB69C;
}

.after-sale-status .rejected {
  background-color: #fdeaea;
  color: #e74c3c;
}

.after-sale-status .completed {
  background-color: #f0f9eb;
  color: #67c23a;
}

.after-sale-status .cancelled {
  background-color: #f4f4f5;
  color: #909399;
}

.status-tip {
  font-size: 12px;
  color: var(--text-secondary);
}

.can-apply-tip,
.access-tip {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-top: 5px;
  font-size: 13px;
  padding: 4px 8px;
  border-radius: 4px;
  width: fit-content;
}

.can-apply-tip {
  color: #5EB69C;
  background: rgba(94, 182, 156, 0.1);
}

.access-tip {
  color: #58e63c;
  background: rgba(83, 174, 150, 0.1);
}

/* 按钮样式 - 统一使用评价模态框的样式 */
.action-btn {
  padding: 8px 16px;
  border-radius: 6px;
  border: none;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  white-space: nowrap;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
}

.apply-btn {
  background: linear-gradient(135deg, #5EB69C 0%, #27ba9b 100%);
  color: white;
  box-shadow: 0 2px 6px rgba(94, 182, 156, 0.3);
}

.apply-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.4);
}

.reapply-btn {
  background: var(--bg-secondary);
  color: #5EB69C;
  border: 1px solid #5EB69C;
}

.reapply-btn:hover:not(:disabled) {
  background: #5EB69C;
  color: white;
}

.detail-btn {
  background: var(--bg-secondary);
  color: var(--text-primary);
  border: 1px solid var(--bd-card);
}

.detail-btn:hover {
  background: var(--bg-third);
}

.cancel-apply-btn {
  background: #f56c6c;
  color: white;
  border: 1px solid #f56c6c;
}

.cancel-apply-btn:hover:not(:disabled) {
  background: #e74c3c;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(245, 108, 108, 0.3);
}

.action-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none !important;
  box-shadow: none !important;
}

/* 操作按钮容器 */
.product-actions {
  flex-shrink: 0;
  margin-left: 15px;
  display: flex;
  flex-direction: column;
  gap: 8px;
  min-width: 120px;
}
.status-hint{
  color: #e67e22;
}
/* 售后说明 */
.after-sale-instructions {
  padding: 15px;
  background: var(--bg-third);
  border-radius: 8px;
  border: 1px solid var(--bd-card);
}

.instructions-header {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 10px;
  font-weight: 600;
  color: var(--text-primary);
}

.instructions-header i {
  color: #5EB69C;
}

.instructions-list {
  margin: 0;
  padding-left: 20px;
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 1.8;
}

.instructions-list li {
  margin-bottom: 5px;
}

/* 模态框按钮 */
.modal-btn {
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
}

.cancel-btn {
  background-color: var(--bg-secondary);
  color: var(--text-primary);
  border: 1px solid var(--bd-card);
}

.cancel-btn:hover {
  background: #e9ecef;
}

/* 滚动条样式 */
.product-list::-webkit-scrollbar {
  width: 6px;
}

.product-list::-webkit-scrollbar-track {
  background: var(--bg-third);
  border-radius: 3px;
}

.product-list::-webkit-scrollbar-thumb {
  background: #5EB69C;
  border-radius: 3px;
}

.product-list::-webkit-scrollbar-thumb:hover {
  background: #4CAF89;
}

.modal-content::-webkit-scrollbar {
  width: 8px;
}

.modal-content::-webkit-scrollbar-track {
  background: var(--bg-third);
  border-radius: 4px;
}

.modal-content::-webkit-scrollbar-thumb {
  background: #5EB69C;
  border-radius: 4px;
}

.modal-content::-webkit-scrollbar-thumb:hover {
  background: #4CAF89;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .modal-content {
    width: 95%;
  }
  
  .product-item {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .product-img {
    margin-right: 0;
    margin-bottom: 10px;
  }
  
  .product-actions {
    margin-left: 0;
    margin-top: 10px;
    width: 100%;
  }
  
  .action-btn {
    width: 100%;
  }
}
</style>