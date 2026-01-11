<template>
  <div class="my-after-sale">
    <h3>我的售后</h3>

    <!-- 售后类型选项卡 -->
    <div class="after-sale-tabs">
      <div 
        class="after-sale-tab" 
        :class="{ active: activeTab === 'order' }"
        @click="switchTab('order')"
      >
        订单售后
      </div>
      <div 
        class="after-sale-tab" 
        :class="{ active: activeTab === 'stock' }"
        @click="switchTab('stock')"
      >
        库存售后
      </div>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-state">
      <span class="loading-text">加载中...</span>
    </div>

    <!-- 错误提示 -->
    <div v-if="error" class="error-state">
      <span class="error-text">{{ error }}</span>
      <button @click="clearError" class="error-btn">关闭</button>
    </div>

    <!-- 订单售后列表（买家视角） -->
    <div v-if="activeTab === 'order' && !loading" class="after-sale-list">
      <div 
        v-for="item in orderAfterSales" 
        :key="item.id"
        class="after-sale-item"
      >
        <div class="after-sale-header">
          <div>
            <span class="after-sale-id">订单号: {{ item.orderNo }}</span>&nbsp;
            <span class="after-sale-id">售后单号: {{ item.afterSaleNo }}</span>
            <span class="after-sale-type" :class="getTypeClass(item.afterSaleType)">
              {{ item.afterSaleTypeText }}
            </span>
            <span class="after-sale-status" :class="getStatusClass(item.status)">
              {{ item.statusText }}
            </span>
          </div>
        </div>
        <div class="product-info">
          <div class="product-img">
            <img :src="item.productImage" :alt="item.productName" @error="handleImageError">
          </div>
          <div class="product-details">
            <div class="product-name">{{ item.productName }}</div>
            <div class="product-quantity">数量: {{ item.quantity }}</div>
            <div class="product-price">¥{{ item.refundAmount }}</div>
          </div>
        </div>
        <div class="after-sale-actions">
          <span class="after-sale-time">申请时间：{{ formatTime(item.createdAt) }}</span>
          <button 
            v-if="item.status === 1 || item.status === 2" 
            class="action-btn btn-danger" 
            @click="cancelAfterSale(item.afterSaleNo)"
            :disabled="loading"
          >
            撤销申请
          </button>
          <button 
            v-else
            class="action-btn btn-secondary" 
            @click="viewDetails(item.afterSaleNo)"
          >
            查看详情
          </button>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-if="orderAfterSales.length === 0 && !loading" class="empty-state">
        <span class="iconfont icon-after-sale"></span>
        <h4>暂无订单售后记录</h4>
        <p>您还没有提交过任何订单售后申请</p>
      </div>
    </div>

    <!-- 库存售后列表（卖家视角） -->
    <div v-if="activeTab === 'stock' && !loading" class="after-sale-list">
      <div 
        v-for="item in stockAfterSales" 
        :key="item.id"
        class="after-sale-item"
      >
        <div class="after-sale-header">
          <div>
            <span class="after-sale-id">售后单号: {{ item.afterSaleNo }}</span>
            <span class="after-sale-type" :class="getTypeClass(item.afterSaleType)">
              {{ item.afterSaleTypeText }}
            </span>
            <span class="after-sale-status" :class="getStatusClass(item.status)">
              {{ item.statusText }}
            </span>
          </div>
        </div>
        <div class="product-info">
          <div class="product-img">
            <img :src="item.productImage" :alt="item.productName" @error="handleImageError">
          </div>
          <div class="product-details">
            <div class="product-name">{{ item.productName }}</div>
            <div class="product-quantity">数量: {{ item.quantity }}</div>
            <div class="product-price">¥{{ item.refundAmount }}</div>
          </div>
        </div>
        <div class="after-sale-actions">
          <span class="after-sale-time">申请时间：{{ formatTime(item.createdAt) }}</span>
          <template v-if="item.status === 1">
            <button 
              class="action-btn btn-primary" 
              @click="handleAfterSale(item.id, true)"
              :disabled="loading"
            >
              同意处理
            </button>
            <button 
              class="action-btn btn-danger" 
              @click="handleAfterSale(item.id, false)"
              :disabled="loading"
            >
              拒绝处理
            </button>
          </template>
          <button 
            v-else 
            class="action-btn btn-secondary" 
            @click="viewDetails(item.afterSaleNo)"
          >
            查看详情
          </button>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-if="stockAfterSales.length === 0 && !loading" class="empty-state">
        <span class="iconfont icon-after-sale"></span>
        <h4>暂无库存售后记录</h4>
        <p>您还没有需要处理的库存售后申请</p>
      </div>
    </div>

    <!-- 详情模态框 -->
    <el-dialog
      v-model="detailDialogVisible"
      :title="detailTitle"
      width="600px"
      :close-on-click-modal="false"
      :close-on-press-escape="false"
      @closed="handleDialogClosed"
    >
      <div v-if="detailLoading" class="detail-loading">
        <span class="loading-text">加载详情中...</span>
      </div>
      <div v-else-if="currentDetail" class="detail-content">
        <div class="detail-section">
          <h4>基础信息</h4>
          <div class="detail-grid">
            <div class="detail-item">
              <span class="detail-label">售后单号：</span>
              <span class="detail-value">{{ currentDetail.afterSaleNo }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">订单号：</span>
              <span class="detail-value">{{ currentDetail.orderNo }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">售后类型：</span>
              <span class="detail-value">{{ currentDetail.afterSaleTypeText }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">状态：</span>
              <span class="detail-value status-badge" :class="getStatusClass(currentDetail.status)">
                {{ currentDetail.statusText }}
              </span>
            </div>
            <div class="detail-item">
              <span class="detail-label">申请时间：</span>
              <span class="detail-value">{{ formatTime(currentDetail.createdAt) }}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">退款金额：</span>
              <span class="detail-value price-text">¥{{ currentDetail.refundAmount }}</span>
            </div>
          </div>
        </div>

        <div class="detail-section">
          <h4>商品信息</h4>
          <div class="product-detail">
            <div class="product-img">
              <img :src="currentDetail.productImage" :alt="currentDetail.productName" @error="handleDetailImageError">
            </div>
            <div class="product-info">
              <div class="product-name">{{ currentDetail.productName }}</div>
              <div class="product-spec">
                <span>数量：{{ currentDetail.quantity }}</span>
                <span class="product-price">¥{{ currentDetail.refundAmount }}</span>
              </div>
            </div>
          </div>
        </div>

        <div class="detail-section">
          <h4>申请详情</h4>
          <div class="detail-grid">
            <div class="detail-item full-width">
              <span class="detail-label">申请原因：</span>
              <span class="detail-value reason-text">{{ currentDetail.reason }}</span>
            </div>
            <div class="detail-item full-width">
              <span class="detail-label">问题描述：</span>
              <span class="detail-value">{{ currentDetail.description }}</span>
            </div>
          </div>
        </div>

        <div v-if="currentDetail.sellerRemark" class="detail-section">
          <h4>商家备注</h4>
          <div class="remark-content">
            {{ currentDetail.sellerRemark }}
          </div>
        </div>

        <div v-if="currentDetail.adminRemark" class="detail-section">
          <h4>管理员备注</h4>
          <div class="remark-content">
            {{ currentDetail.adminRemark }}
          </div>
        </div>

        <div v-if="currentDetail.adminAuditTime" class="detail-section">
          <h4>审核信息</h4>
          <div class="detail-grid">
            <div class="detail-item">
              <span class="detail-label">审核时间：</span>
              <span class="detail-value">{{ formatTime(currentDetail.adminAuditTime) }}</span>
            </div>
            <div v-if="currentDetail.adminAuditResult" class="detail-item">
              <span class="detail-label">审核结果：</span>
              <span class="detail-value">{{ currentDetail.adminAuditResult }}</span>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="detail-empty">
        <span>暂无详情数据</span>
      </div>
      
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="detailDialogVisible = false">关闭</el-button>
          <el-button 
            v-if="currentDetail && (currentDetail.status === 1 || currentDetail.status === 2)" 
            type="danger" 
            @click="handleCancelFromDetail"
            :loading="loading"
          >
            撤销申请
          </el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useAfterSaleStore } from '@/stores/afterSaleStore'
import { ElMessageBox, ElMessage } from 'element-plus'

const afterSaleStore = useAfterSaleStore()
const activeTab = ref('order')
const loading = ref(false)
const detailDialogVisible = ref(false)
const detailLoading = ref(false)
const currentDetail = ref(null)

// 从本地存储获取用户信息
const userInfo = JSON.parse(localStorage.getItem('userInfo') || '{}')
const userId = userInfo.id || 0

// 计算属性获取售后列表
const orderAfterSales = computed(() => 
  afterSaleStore.afterSaleList.filter(item => item.status !== 7)
)
const stockAfterSales = computed(() => 
  afterSaleStore.afterSaleList.filter(item => item.status !== 7)
)

// 计算属性获取加载状态和错误信息
const error = computed(() => afterSaleStore.error)
const isLoading = computed(() => afterSaleStore.loading)

// 模态框标题
const detailTitle = computed(() => {
  if (!currentDetail.value) return '售后详情'
  return `售后详情 - ${currentDetail.value.afterSaleNo}`
})

// 切换选项卡
const switchTab = async (tab) => {
  activeTab.value = tab
  loading.value = true
  try {
    if (tab === 'order') {
      await afterSaleStore.fetchCustomerList(userId)
    } else {
      await afterSaleStore.fetchSellerList(userId)
    }
  } finally {
    loading.value = false
  }
}

// 格式化时间
const formatTime = (timeString) => {
  if (!timeString) return ''
  const date = new Date(timeString)
  return date.toLocaleString('zh-CN')
}

// 图片加载失败处理
const handleImageError = (event) => {
  event.target.src = 'https://via.placeholder.com/80x80?text=商品图片'
}

const handleDetailImageError = (event) => {
  event.target.src = 'https://via.placeholder.com/100x100?text=商品图片'
}

// 根据售后类型获取CSS类名
const getTypeClass = (type) => {
  const typeClassMap = {
    1: 'type-refund',
    2: 'type-refund-return',
    3: 'type-exchange'
  }
  return typeClassMap[type] || 'type-refund'
}

// 根据售后状态获取CSS类名
const getStatusClass = (status) => {
  const statusClassMap = {
    1: 'status-pending',      // 待审核
    2: 'status-processing',   // 待商家处理
    3: 'status-agreed',       // 商家同意
    4: 'status-rejected',     // 商家拒绝
    5: 'status-rejected',     // 管理员拒绝
    6: 'status-completed',    // 已完成
    7: 'status-cancelled'     // 已取消
  }
  return statusClassMap[status] || 'status-pending'
}

// 撤销售后申请
const cancelAfterSale = async (afterSaleNo) => {
  try {
    await ElMessageBox.confirm('确定撤销申请吗？', '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })
    
    loading.value = true
    try {
      // 清除缓存（如果 requestUtils 可用）
      if (typeof window.requestUtils !== 'undefined') {
        window.requestUtils.clearCacheForUrl('/after-sale/')
      }
      
      const success = await afterSaleStore.cancelAfterSale(afterSaleNo, userId)
      if (success) {
        ElMessage.success('撤销申请成功')
        await afterSaleStore.fetchCustomerList(userId)
      }
    } finally {
      loading.value = false
    }
  } catch (error) {
    console.log('用户取消操作')
  }
}

// 商家处理售后
const handleAfterSale = async (afterSaleId, approved) => {
  try {
    const message = approved ? '确定同意处理这个售后申请吗？' : '确定拒绝处理这个售后申请吗？'
    await ElMessageBox.confirm(message, '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })
    
    loading.value = true
    try {
      // 清除缓存（如果 requestUtils 可用）
      if (typeof window.requestUtils !== 'undefined') {
        window.requestUtils.clearCacheForUrl('/after-sale/')
      }
      
      const data = {
        afterSaleId,
        sellerId: userId,
        approved,
        remark: approved ? '同意处理售后申请' : '拒绝处理售后申请'
      }
      const success = await afterSaleStore.sellerHandleAfterSale(data)
      if (success) {
        ElMessage.success('处理成功')
        await afterSaleStore.fetchSellerList(userId)
      }
    } finally {
      loading.value = false
    }
  } catch (error) {
    console.log('用户取消操作')
  }
}

// 查看售后详情
const viewDetails = async (afterSaleNo) => {
  detailDialogVisible.value = true
  detailLoading.value = true
  
  try {
    const success = await afterSaleStore.fetchAfterSaleDetail(afterSaleNo)
    if (success) {
      currentDetail.value = afterSaleStore.currentAfterSale
    } else {
      ElMessage.error('获取详情失败')
      detailDialogVisible.value = false
    }
  } finally {
    detailLoading.value = false
  }
}

// 从详情模态框中撤销申请
const handleCancelFromDetail = async () => {
  if (!currentDetail.value) return
  
  try {
    await ElMessageBox.confirm('确定撤销申请吗？', '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })
    
    loading.value = true
    try {
      // 清除缓存（如果 requestUtils 可用）
      if (typeof window.requestUtils !== 'undefined') {
        window.requestUtils.clearCacheForUrl('/after-sale/')
      }
      
      const success = await afterSaleStore.cancelAfterSale(currentDetail.value.afterSaleNo, userId)
      if (success) {
        ElMessage.success('撤销申请成功')
        detailDialogVisible.value = false
        await afterSaleStore.fetchCustomerList(userId)
      }
    } finally {
      loading.value = false
    }
  } catch (error) {
    console.log('用户取消操作')
  }
}

// 处理模态框关闭
const handleDialogClosed = () => {
  currentDetail.value = null
}

// 清除错误信息
const clearError = () => {
  afterSaleStore.clearError()
}

// 初始化加载订单售后列表
onMounted(async () => {
  if (userId) {
    loading.value = true
    try {
      await afterSaleStore.fetchCustomerList(userId)
    } finally {
      loading.value = false
    }
  }
})

// 监听用户ID变化
watch(() => userId, async (newUserId) => {
  if (newUserId) {
    loading.value = true
    try {
      await afterSaleStore.fetchCustomerList(newUserId)
    } finally {
      loading.value = false
    }
  }
})
</script>

<style scoped>
/* 售后页面右侧样式 */
.my-after-sale {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
  padding: 20px;
}

.my-after-sale h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}

/* 加载状态 */
.loading-state {
  text-align: center;
  padding: 40px;
  color: #666;
}

.loading-text {
  font-size: 16px;
}

/* 错误状态 */
.error-state {
  background: #f8d7da;
  color: #721c24;
  padding: 15px;
  border-radius: 4px;
  margin-bottom: 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.error-text {
  flex: 1;
}

.error-btn {
  background: transparent;
  border: 1px solid #721c24;
  color: #721c24;
  padding: 5px 10px;
  border-radius: 4px;
  cursor: pointer;
  margin-left: 10px;
}

.error-btn:hover {
  background: #721c24;
  color: white;
}

/* 售后类型选项卡 */
.after-sale-tabs {
  display: flex;
  border-bottom: 1px solid #e8e8e8;
  margin-bottom: 20px;
  flex-wrap: wrap;
}

.after-sale-tab {
  padding: 12px 20px;
  font-size: 15px;
  color: #666;
  cursor: pointer;
  position: relative;
  transition: all 0.3s;
}

.after-sale-tab:hover {
  color: #27ba9b;
}

.after-sale-tab.active {
  color: #27ba9b;
  font-weight: 500;
}

.after-sale-tab.active::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 2px;
  background-color: #27ba9b;
}

/* 售后列表样式 */
.after-sale-list {
  display: grid;
  grid-template-columns: 1fr;
  gap: 20px;
}

.after-sale-item {
  background: var(--bg-third);
  border: 1px solid var(--green-hover);
  border-radius: 8px;
  padding: 20px;
  transition: all 0.3s ease;
  position: relative;
}

.after-sale-item:hover {
  transform: translateY(-3px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
  border-color: #27ba9b;
}

/* 售后信息头部 */
.after-sale-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
  padding-bottom: 10px;
  border-bottom: 1px solid #f0f0f0;
}

.after-sale-id {
  font-size: 14px;
  color: #999;
}

.after-sale-type {
  font-size: 12px;
  padding: 4px 8px;
  border-radius: 4px;
  font-weight: 500;
  margin-left: 10px;
}

.type-refund {
  background: #fff3cd;
  color: #856404;
}

.type-refund-return {
  background: #d1ecf1;
  color: #0c5460;
}

.type-exchange {
  background: #d4edda;
  color: #155724;
}

.after-sale-status {
  font-size: 12px;
  padding: 4px 8px;
  border-radius: 4px;
  font-weight: 500;
  margin-left: 10px;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
}

.status-processing {
  background: #d1ecf1;
  color: #0c5460;
}

.status-completed {
  background: #e2e3e5;
  color: #383d41;
}

.status-agreed {
  background: #d4edda;
  color: #155724;
}

.status-rejected {
  background: #f8d7da;
  color: #721c24;
}

.status-cancelled {
  background: #e2e3e5;
  color: #6c757d;
}

/* 商品信息 */
.product-info {
  display: flex;
  margin-bottom: 15px;
}

.product-img {
  width: 80px;
  height: 80px;
  border-radius: 6px;
  overflow: hidden;
  margin-right: 15px;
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
  font-size: 16px;
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 8px;
  line-height: 1.3;
}

.product-quantity {
  font-size: 13px;
  color: #777;
  margin-bottom: 5px;
}

.product-price {
  font-size: 16px;
  color: #e60012;
  font-weight: bold;
}

/* 售后详情 */
.after-sale-details {
  background: var(--bg-third);
  border-radius: 6px;
  padding: 15px;
  margin-bottom: 15px;
}

.detail-row {
  display: flex;
  margin-bottom: 8px;
}

.detail-label {
  /* flex: 0 0 120px; */
  font-size: 14px;
  color: #666;
  font-weight: 500;
}

.detail-value {
  flex: 1;
  font-size: 14px;
  color: var(--text-primary);
  word-break: break-word;
}

.reason-text {
  font-style: italic;
  color: #777;
}

/* 售后操作 */
.after-sale-actions {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  margin-top: 15px;
  padding-top: 15px;
  border-top: 1px solid var(--bg-secondary);
}

.after-sale-time {
  font-size: 12px;
  color: #999;
  margin-right: auto;
}

.action-btn {
  padding: 8px 16px;
  border-radius: 4px;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.3s;
  border: none;
  margin-left: 10px;
}

.action-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn-primary {
  background: #27ba9b;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background: #1e9e85;
}

.btn-secondary {
  background: #f8f9fa;
  color: #666;
  border: 1px solid #ddd;
}

.btn-secondary:hover:not(:disabled) {
  background: #e9ecef;
}

.btn-danger {
  background: #fff1f0;
  color: #ff4d4f;
}

.btn-danger:hover:not(:disabled) {
  background: #ffccc7;
}

/* 空状态样式 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state .iconfont {
  font-size: 60px;
  margin-bottom: 15px;
  display: block;
}

.empty-state h4 {
  font-size: 18px;
  margin-bottom: 10px;
}

.empty-state p {
  font-size: 14px;
  margin-bottom: 20px;
}

/* 详情模态框样式 */
.detail-loading {
  text-align: center;
  padding: 40px;
  color: #666;
}

.detail-content {
  max-height: 60vh;
  overflow-y: auto;
  padding-right: 10px;
}

.detail-content::-webkit-scrollbar {
  width: 6px;
}

.detail-content::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.detail-content::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.detail-section {
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f0f0f0;
}

.detail-section:last-child {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

.detail-section h4 {
  font-size: 16px;
  font-weight: 600;
  color: #333;
  margin-bottom: 12px;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px 20px;
}

.detail-item {
  display: flex;
}

.detail-item.full-width {
  grid-column: 1 / -1;
}

.detail-label {
  font-size: 13px;
  color: #666;
  margin-bottom: 4px;
}

.detail-value {
  font-size: 14px;
  color: #333;
  word-break: break-word;
}

.status-badge {
  display: inline-block;
  padding: 2px 8px;
  max-width: 60px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
}

.price-text {
  color: #e60012;
  font-weight: bold;
  font-size: 16px;
}

.product-detail {
  display: flex;
  align-items: center;
  background: #f9f9f9;
  border-radius: 8px;
  padding: 12px;
}

.product-detail .product-img {
  width: 60px;
  height: 60px;
  margin-right: 12px;
}

.product-detail .product-info {
  flex: 1;
}

.product-detail .product-name {
  font-size: 14px;
  margin: 6px;
}

.product-detail .product-spec {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 13px;
  color: #666;
}

.product-detail .product-price {
  font-size: 14px;
  margin-left: 6px;
  color: #e60012;
  font-weight: bold;
}

.remark-content {
  background: #f9f9f9;
  border-radius: 6px;
  padding: 12px;
  font-size: 14px;
  color: #333;
  line-height: 1.5;
}

.detail-empty {
  text-align: center;
  padding: 40px;
  color: #999;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .after-sale-tabs {
    overflow-x: auto;
    white-space: nowrap;
  }

  .after-sale-tab {
    padding: 10px 15px;
  }

  .after-sale-header {
    flex-direction: column;
    align-items: flex-start;
  }

  .after-sale-type,
  .after-sale-status {
    margin-top: 5px;
    margin-left: 0;
  }

  .product-info {
    flex-direction: column;
  }

  .product-img {
    margin-right: 0;
    margin-bottom: 10px;
  }

  .after-sale-actions {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .my-after-sale h3 {
    display: none;
  }
  
  .after-sale-time {
    margin-bottom: 10px;
  }

  .action-btn {
    margin-left: 0;
    margin-right: 10px;
    margin-bottom: 5px;
  }

  .my-after-sale {
    padding: 15px;
  }

  .detail-row {
    flex-direction: column;
  }

  .detail-label {
    flex: none;
    margin-bottom: 5px;
  }

  .detail-grid {
    grid-template-columns: 1fr;
  }

  .detail-section {
    margin-bottom: 20px;
    padding-bottom: 12px;
  }

  .product-detail {
    flex-direction: column;
    align-items: flex-start;
  }

  .product-detail .product-img {
    margin-right: 0;
    margin-bottom: 10px;
  }
}
</style>