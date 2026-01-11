<template>
  <div class="after-sales-review">
    <!-- 页面标题和筛选 -->
    <div class="page-header">
      <div class="header-left">
        <h1>售后申请审核</h1>
        <div class="total-stats">
          <i class="fas fa-exchange-alt"></i>
          <span>申请总数: {{ afterSaleList.length }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-pending">待商家审核: {{ stats.sellerPending }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-pending">待管理员仲裁: {{ stats.adminPending }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-completed">已完成: {{ stats.completed }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-rejected">管理员驳回: {{ stats.rejected }}</span>
        </div>
      </div>
      <div class="header-right">
        <!-- 搜索和筛选 -->
        <div class="search-filter">
          <div class="search-box">
            <i class="fas fa-search"></i>
            <input 
              v-model="searchKeyword" 
              type="text" 
              placeholder="搜索售后单号、订单号、客户或商家ID..."
              @input="handleSearch"
            >
          </div>
          <select v-model="filterStatus" @change="handleStatusFilter" class="filter-select">
            <option value="">全部状态</option>
            <option value="1">待商家审核</option>
            <option value="2">待管理员仲裁</option>
            <option value="3">退款处理中</option>
            <option value="4">已完成</option>
            <option value="5">已驳回</option>
            <option value="6">已取消</option>
            <option value="7">强制执行中</option>
          </select>
        </div>
      </div>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-state">
      <div class="spinner"></div>
      <p>加载中...</p>
    </div>

    <!-- 错误提示 -->
    <div v-if="error" class="error-state">
      <span class="error-text">{{ error }}</span>
      <button @click="clearError" class="error-btn">关闭</button>
    </div>

    <!-- 售后申请表格 -->
    <div v-if="!loading" class="after-sales-table-container">
      <table class="after-sales-table">
        <thead>
          <tr>
            <th>售后单号</th>
            <th>商品信息</th>
            <th>订单信息</th>
            <th>售后类型</th>
            <th>申请状态</th>
            <th>申请时间</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="item in paginatedApplications" 
            :key="item.id"
            @click="handleRowClick(item)"
            @mouseenter="hoveredRow = item.id"
            @mouseleave="hoveredRow = null"
          >
            <td>
              <div class="sale-no-cell">
                <span class="sale-id">{{ item.afterSaleNo }}</span>
                <div class="order-no">{{ item.orderNo }}</div>
              </div>
            </td>
            <td>
              <div class="product-info-cell">
                <div class="product-image-preview-small">
                  <img 
                    :src="item.productImage || defaultImage" 
                    :alt="item.productName"
                    @error="handleImageError"
                  >
                </div>
                <div class="product-details">
                  <div class="product-name">{{ item.productName }}</div>
                  <div class="product-quantity">数量: {{ item.quantity }}</div>
                  <div class="product-refund">退款金额: ¥{{ item.refundAmount }}</div>
                </div>
              </div>
            </td>
            <td>
              <div class="order-info-cell">
                <div class="customer-info">
                  <span class="info-label">客户ID:</span>
                  <span>{{ item.customerId }}</span>
                </div>
                <div class="seller-info">
                  <span class="info-label">商家ID:</span>
                  <span>{{ item.sellerId }}</span>
                </div>
              </div>
            </td>
            <td>
              <span class="type-badge" :class="`type-${item.afterSaleType}`">
                {{ item.afterSaleTypeText }}
              </span>
            </td>
            <td>
              <span class="status-badge" :class="getStatusClass(item.status)">
                {{ item.statusText }}
              </span>
              <div v-if="item.status === 2" class="pending-notice">
                <i class="fas fa-exclamation-circle"></i>
                等待仲裁
              </div>
            </td>
            <td>{{ formatDate(item.createdAt) }}</td>
            <td @click.stop>
              <div class="action-buttons">
                <!-- 待仲裁状态的仲裁按钮 -->
                <button 
                  v-if="item.status === 2"
                  class="btn btn-primary btn-sm" 
                  @click="viewApplicationDetail(item)"
                  title="审核仲裁"
                >
                  <i class="fas fa-edit"></i>
                  仲裁
                </button>
                
                <!-- 查看详情按钮 -->
                <button 
                  class="btn btn-info btn-sm" 
                  @click="viewApplicationDetail(item)"
                  title="查看详情"
                >
                  <i class="fas fa-eye"></i>
                  详情
                </button>
              </div>
            </td>
            
            <!-- 悬停边框效果 -->
            <div 
              v-if="hoveredRow === item.id" 
              class="border-animation"
              :style="borderAnimationStyle"
            ></div>
          </tr>
        </tbody>
      </table>

      <!-- 空状态 -->
      <div v-if="filteredApplications.length === 0 && !loading" class="empty-state">
        <i class="fas fa-file-alt"></i>
        <p>暂无售后申请</p>
        <button class="btn btn-primary" @click="resetFilters">
          重置筛选条件
        </button>
      </div>
    </div>

    <!-- 分页控件 -->
    <div v-if="!loading && filteredApplications.length > 0" class="pagination-container">
      <div class="pagination-info">
        显示第 {{ startIndex + 1 }} 到 {{ endIndex }} 条，共 {{ filteredApplications.length }} 条记录
      </div>
      <div class="pagination-controls">
        <button 
          class="pagination-btn" 
          :disabled="currentPage === 1"
          @click="changePage(currentPage - 1)"
        >
          <i class="fas fa-chevron-left"></i>
          上一页
        </button>
        
        <div class="page-numbers">
          <button
            v-for="page in visiblePages"
            :key="page"
            class="page-number"
            :class="{ active: page === currentPage }"
            @click="changePage(page)"
          >
            {{ page }}
          </button>
        </div>
        
        <button 
          class="pagination-btn" 
          :disabled="currentPage === totalPages"
          @click="changePage(currentPage + 1)"
        >
          下一页
          <i class="fas fa-chevron-right"></i>
        </button>
      </div>
    </div>

    <!-- 售后申请详情模态框 -->
    <AfterSalesDetailModal
      v-if="selectedApplication"
      :application="selectedApplication"
      @close="selectedApplication = null"
      @approve="handleApprove"
      @reject="handleReject"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useAdminAfterSaleStore } from '@/stores/adminAfterSaleStore'
import AfterSalesDetailModal from '@/views/admin/aftersale/AfterSalesDetailModal.vue'
import type { ASDetail } from '@/types/afterSaleType'
import { ElMessage } from 'element-plus'

const adminAfterSaleStore = useAdminAfterSaleStore()
const filterStatus = ref('')
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = 10
const selectedApplication = ref<any | null>(null)
const hoveredRow = ref<number | null>(null)
const defaultImage = 'https://via.placeholder.com/80x80?text=商品图片'

// 计算属性获取状态和数据
const loading = computed(() => adminAfterSaleStore.loading)
const error = computed(() => adminAfterSaleStore.error)
const afterSaleList = computed(() => adminAfterSaleStore.afterSaleList)

// 统计信息
const stats = computed(() => {
  const statsData = adminAfterSaleStore.getStatusStats;
  const statsObj = statsData as Record<number, number>;
  
  return {
    sellerPending: statsObj[1] || 0,
    adminPending: statsObj[2] || 0,
    completed: statsObj[4] || 0,
    rejected: statsObj[5] || 0,
    cancelled: statsObj[6] || 0,
    total: afterSaleList.value.length
  }
})

// 边框动画样式
const borderAnimationStyle = computed(() => {
  return {
    background: `linear-gradient(90deg, 
      transparent 0%, 
      #4dabf7 10%, 
      #4dabf7 20%, 
      transparent 30%, 
      transparent 70%, 
      #4dabf7 80%, 
      #4dabf7 90%, 
      transparent 100%)`,
    backgroundSize: '200% 100%',
    animation: 'borderFlow 2s linear infinite'
  }
})

// 计算属性
const filteredApplications = computed(() => {
  let filtered = afterSaleList.value

  // 按状态筛选
  if (filterStatus.value) {
    const statusNum = parseInt(filterStatus.value)
    filtered = filtered.filter(item => item.status === statusNum)
  }

  // 搜索过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filtered = filtered.filter(item => 
      item.afterSaleNo?.toLowerCase().includes(keyword) ||
      item.orderNo?.toLowerCase().includes(keyword) ||
      item.customerId?.toString().includes(keyword) ||
      item.sellerId?.toString().includes(keyword) ||
      item.productName?.toLowerCase().includes(keyword)
    )
  }

  return filtered
})

const totalPages = computed(() => Math.ceil(filteredApplications.value.length / pageSize))
const paginatedApplications = computed(() => {
  const start = (currentPage.value - 1) * pageSize
  const end = start + pageSize
  return filteredApplications.value.slice(start, end)
})

const startIndex = computed(() => (currentPage.value - 1) * pageSize)
const endIndex = computed(() => Math.min(currentPage.value * pageSize, filteredApplications.value.length))

const visiblePages = computed(() => {
  const pages: number[] = []
  const total = totalPages.value
  const current = currentPage.value
  
  if (total <= 5) {
    for (let i = 1; i <= total; i++) {
      pages.push(i)
    }
  } else {
    if (current <= 3) {
      for (let i = 1; i <= 4; i++) pages.push(i)
      pages.push(total)
    } else if (current >= total - 2) {
      pages.push(1)
      for (let i = total - 3; i <= total; i++) pages.push(i)
    } else {
      pages.push(1)
      for (let i = current - 1; i <= current + 1; i++) pages.push(i)
      pages.push(total)
    }
  }
  
  return pages
})

// 方法
const loadApplications = async () => {
  const status = filterStatus.value ? parseInt(filterStatus.value) : undefined
  await adminAfterSaleStore.fetchAllAfterSales(status)
}

const handleSearch = () => {
  currentPage.value = 1
}

const handleStatusFilter = async () => {
  currentPage.value = 1
  const status = filterStatus.value ? parseInt(filterStatus.value) : undefined
  await adminAfterSaleStore.fetchAllAfterSales(status)
}

const handleRowClick = (item: ASDetail) => {
  viewApplicationDetail(item)
}

const viewApplicationDetail = async (item: ASDetail) => {
  const detail = await adminAfterSaleStore.fetchAfterSaleDetail(item.id)
  if (detail) {
    selectedApplication.value = convertToModalData(detail)
  }
}

// 将ASDetail转换为模态框所需的数据格式
const convertToModalData = (detail: ASDetail): any => {
  console.log(detail.proofImageList);
  
  return {
    id: detail.afterSaleNo,
    type: getModalType(detail.afterSaleType),
    status: getModalStatus(detail.status),
    product: {
      name: detail.productName,
      image: detail.productImage || defaultImage,
      spec: `数量: ${detail.quantity}`,
      price: `¥${detail.refundAmount}`
    },
    reason: detail.reason,
    refundAmount: `¥${detail.refundAmount}`,
    processDescription: getProcessDescription(detail),
    aicheck: generateAICheck(detail),
    applyTime: detail.createdAt,
    orderInfo: {
      orderId: detail.orderNo,
      buyer: `客户ID: ${detail.customerId}`,
      seller: `商家ID: ${detail.sellerId}`,
      orderTime: detail.createdAt,
      totalAmount: `¥${detail.refundAmount}`
    },
    description: detail.description,
    proofImageList: detail.proofImageList
  }
}

const getModalType = (type: number): string => {
  const typeMap: { [key: number]: string } = {
    1: 'refund',
    2: 'refund',
    3: 'refund'
  }
  return typeMap[type] || 'refund'
}

const getModalStatus = (status: number): string => {
  const statusMap: { [key: number]: string } = {
    1: 'sellerPending',
    2: 'adminPending',
    3: 'processing',
    4: 'completed',
    5: 'rejected',
    6: 'completed',
    7: 'completed'
  }
  return statusMap[status] || 'pending'
}

const getProcessDescription = (detail: ASDetail): string => {
  const descriptions: { [key: number]: string } = {
    1: '待商家审核',
    2: '商家已拒绝，待管理员仲裁',
    3: '退款处理中',
    4: '已完成处理',
    5: '管理员已驳回',
    6: '用户已取消',
    7: '强制执行中'
  }
  return descriptions[detail.status] || '等待处理'
}

const generateAICheck = (detail: ASDetail): string => {
  // 模拟AI审核结果
  const checks = [
    '申请信息完整，建议通过审核',
    '退款金额合理，可进行下一步处理',
    '图片证据充分，建议同意申请',
    '问题描述清晰，符合退款条件',
    '申请理由充分，建议通过',
    '检测到疑似虚假信息，建议仔细审核',
    '退款金额与商品价值匹配，建议通过'
  ]
  return checks[Math.floor(Math.random() * checks.length)]!
}

const handleApprove = async (applicationId: string) => {
    const item = afterSaleList.value.find(a => a.afterSaleNo === applicationId)
    if (item) {
      const data = {
        afterSaleId: item.id,
        approved: 1,
        remark: '管理员审核通过'
      }
      
      const success = await adminAfterSaleStore.handleAfterSale(data)
      if (success) {
        ElMessage.success('审核通过！等待商家同意')
        selectedApplication.value=null
        await loadApplications()
      }
    }
  }

const handleReject = async (applicationId: string) => {
    const item = afterSaleList.value.find(a => a.afterSaleNo === applicationId)
    if (item) {
      const data = {
        afterSaleId: item.id,
        approved: 0,
        remark: '管理员审核不通过'
      }
      
      const success = await adminAfterSaleStore.handleAfterSale(data)
      if (success) {
        ElMessage.success('售后申请已驳回！用户订单状态恢复正常')
        selectedApplication.value=null
        await loadApplications()
      }
    }
}

const changePage = (page: number) => {
  if (page >= 1 && page <= totalPages.value) {
    currentPage.value = page
  }
}

const resetFilters = () => {
  filterStatus.value = ''
  searchKeyword.value = ''
  currentPage.value = 1
  loadApplications()
}

const formatDate = (dateString: string) => {
  if (!dateString) return ''
  try {
    return new Date(dateString).toLocaleString('zh-CN')
  } catch {
    return dateString
  }
}

// 根据售后状态获取CSS类名
const getStatusClass = (status: number) => {
  const statusClassMap: { [key: number]: string } = {
    1: 'status-sellerPending',      // 待审核
    2: 'status-adminPending',   // 待处理
    3: 'status-agreed',       // 退款处理中
    4: 'status-completed',     // 已完成
    5: 'status-rejected',     // 已驳回
    6: 'status-cancelled',    // 已取消
    7: 'status-agreed'     // 强制执行中
  }
  return statusClassMap[status] || 'status-pending'
}

// 图片加载失败处理
const handleImageError = (event: Event) => {
  const target = event.target as HTMLImageElement
  target.src = defaultImage
}

// 清除错误信息
const clearError = () => {
  adminAfterSaleStore.clearError()
}

// 监听筛选条件变化
watch([filterStatus, searchKeyword], () => {
  currentPage.value = 1
})

// 生命周期
onMounted(async () => {
  await loadApplications()
})
</script>

<style scoped>
@import '@/assets/iconfont/iconfont.css';

.after-sales-review {
  padding: 30px;
  min-height: 100vh;
  background: #f8f9fa;
}

/* 页面标题和筛选 */
.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
  background: white;
  padding: 25px;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
}

.header-left {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.page-header h1 {
  margin: 0;
  color: #1e3c72;
  font-size: 28px;
  font-weight: 700;
}

.total-stats {
  display: flex;
  align-items: center;
  gap: 12px;
  color: #6c757d;
  font-size: 14px;
}

.total-stats i {
  color: #4dabf7;
  margin-right: 5px;
}

.stat-divider {
  color: #dee2e6;
}

.stat-sellerPending {
  color: #e6a23c;
  font-weight: 600;
}

.stat-adminPending {
  color: #17a2b8;
  font-weight: 600;
}

.stat-completed {
  color: #67c23a;
  font-weight: 600;
}

.stat-rejected {
  color: #f56c6c;
  font-weight: 600;
}

.header-right {
  display: flex;
  flex-direction: column;
  gap: 15px;
  align-items: flex-end;
}

.search-filter {
  display: flex;
  gap: 15px;
  align-items: center;
}

.search-box {
  position: relative;
  display: flex;
  align-items: center;
}

.search-box i {
  position: absolute;
  left: 12px;
  color: #6c757d;
}

.search-box input {
  padding: 10px 15px 10px 35px;
  border: 1px solid #dee2e6;
  border-radius: 6px;
  width: 300px;
  font-size: 14px;
  background-color: #fff;
}

.search-box input:focus {
  outline: none;
  border-color: #4dabf7;
  box-shadow: 0 0 0 3px rgba(77, 171, 247, 0.1);
}

.filter-select {
  padding: 10px 15px;
  border: 1px solid #dee2e6;
  border-radius: 6px;
  background: white;
  font-size: 14px;
  min-width: 120px;
  color: #333;
}

/* 加载状态 */
.loading-state {
  text-align: center;
  padding: 60px 20px;
  background: white;
  border-radius: 12px;
  color: #666;
  margin-bottom: 20px;
}

.spinner {
  width: 40px;
  height: 40px;
  border: 3px solid #e9ecef;
  border-top: 3px solid #4dabf7;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 15px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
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

/* 售后申请表格 */
.after-sales-table-container {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  overflow: hidden;
  margin-bottom: 20px;
  min-height: 400px;
  position: relative;
}

.after-sales-table {
  width: 100%;
  border-collapse: collapse;
  position: relative;
}

.after-sales-table th,
.after-sales-table td {
  padding: 15px;
  text-align: left;
  border-bottom: 1px solid #e9ecef;
  color: #333;
  position: relative;
  z-index: 1;
}

.after-sales-table th {
  background: #f8f9fa;
  font-weight: 600;
  color: #495057;
  font-size: 14px;
  position: sticky;
  top: 0;
  z-index: 2;
}

.after-sales-table tbody tr {
  transition: all 0.2s ease;
  cursor: pointer;
  position: relative;
}

.after-sales-table tbody tr:hover {
  background: rgba(230,230,230);
}


@keyframes borderFlow {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

/* 单元格样式 */
.sale-no-cell {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.sale-id {
  font-weight: 600;
  color: #333;
  font-size: 14px;
}

.order-no {
  font-size: 12px;
  color: #666;
}

.product-info-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.product-image-preview-small {
  width: 60px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  border: 1px solid #e9ecef;
  flex-shrink: 0;
}

.product-image-preview-small img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-details {
  flex: 1;
  min-width: 0;
}

.product-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 4px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.product-quantity,
.product-refund {
  font-size: 12px;
  color: #666;
  margin-bottom: 2px;
}

.order-info-cell {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.customer-info,
.seller-info {
  display: flex;
  gap: 4px;
}

.info-label {
  color: #999;
  font-size: 12px;
}

.type-badge {
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
  min-width: 60px;
  text-align: center;
}

.type-1 {
  background: #fff3cd;
  color: #856404;
}

.type-2 {
  background: #d1ecf1;
  color: #0c5460;
}

.type-3 {
  background: #d4edda;
  color: #155724;
}

.status-badge {
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
  min-width: 60px;
  text-align: center;
  margin-bottom: 4px;
}

.status-sellerPending {
  background: #fff3cd;
  color: #856404;
}

.status-adminPending {
  background: #d1ecf1;
  color: #0c5460;
}

.status-agreed {
  background: #d4edda;
  color: #155724;
}

.status-rejected {
  background: #f8d7da;
  color: #721c24;
}

.status-completed {
  background: #e2e3e5;
  color: #383d41;
}

.status-cancelled {
  background: #f8f9fa;
  color: #6c757d;
}

.pending-notice {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 11px;
  color: #e6a23c;
  margin-top: 2px;
}

.pending-notice i {
  font-size: 10px;
}

.action-buttons {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.btn {
  padding: 6px 10px;
  border: none;
  border-radius: 6px;
  font-size: 11px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 5px;
  white-space: nowrap;
}

.btn-primary {
  background: #4dabf7;
  color: white;
}

.btn-primary:hover {
  background: #339af0;
}

.btn-info {
  background: #17a2b8;
  color: white;
}

.btn-info:hover {
  background: #138496;
}

.btn-sm {
  padding: 6px 10px;
  font-size: 11px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  background: white;
  border-radius: 12px;
  color: #6c757d;
}

.empty-state i {
  font-size: 48px;
  margin-bottom: 15px;
  opacity: 0.5;
}

.empty-state p {
  margin: 0 0 20px 0;
  font-size: 16px;
}

/* 分页控件 */
.pagination-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: white;
  padding: 20px 25px;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
}

.pagination-info {
  color: #6c757d;
  font-size: 14px;
}

.pagination-controls {
  display: flex;
  align-items: center;
  gap: 10px;
}

.pagination-btn {
  padding: 8px 16px;
  border: 1px solid #dee2e6;
  background: white;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 14px;
}

.pagination-btn:hover:not(:disabled) {
  background: #4dabf7;
  color: white;
  border-color: #4dabf7;
}

.pagination-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.page-numbers {
  display: flex;
  gap: 5px;
}

.page-number {
  width: 36px;
  height: 36px;
  border: 1px solid #dee2e6;
  background: white;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  font-size: 14px;
}

.page-number:hover {
  background: #e9ecef;
}

.page-number.active {
  background: #4dabf7;
  color: white;
  border-color: #4dabf7;
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .page-header {
    flex-direction: column;
    gap: 20px;
    align-items: stretch;
  }
  
  .header-right {
    align-items: stretch;
  }
  
  .search-filter {
    flex-direction: column;
  }
  
  .search-box input {
    width: 100%;
  }
  
  .after-sales-table th,
  .after-sales-table td {
    padding: 10px 8px;
  }
  
  .action-buttons {
    flex-direction: column;
    gap: 4px;
  }
  
  .btn-sm {
    padding: 4px 8px;
    font-size: 10px;
  }
}

@media (max-width: 768px) {
  .after-sales-review {
    margin-left: 0;
    padding: 15px;
  }
  
  .page-header {
    padding: 15px;
  }
  
  .page-header h1 {
    font-size: 20px;
  }
  
  .total-stats {
    flex-wrap: wrap;
    font-size: 12px;
  }
  
  .pagination-container {
    flex-direction: column;
    gap: 10px;
    text-align: center;
  }
}
</style>