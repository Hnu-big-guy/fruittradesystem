<template>
  <div class="shop-apply-management">
    <!-- 页面标题和操作栏 -->
    <div class="page-header">
      <div class="header-left">
        <h1>店铺申请管理</h1>
        <div class="total-stats">
          <i class="fas fa-store"></i>
          <span>申请总数: {{ licenseList.length }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-pending">待审核: {{ stats.pending }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-approved">已通过: {{ stats.approved }}</span>
          <span class="stat-divider">|</span>
          <span class="stat-rejected">已拒绝: {{ stats.rejected }}</span>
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
              placeholder="搜索用户名、店铺名、手机号或邮箱..."
              @input="handleSearch"
            >
          </div>
          <select v-model="filterStatus" @change="handleFilter" class="filter-select">
            <option :value="null">全部状态</option>
            <option :value="1">待审核</option>
            <option :value="2">已通过</option>
            <option :value="3">已拒绝</option>
            <option :value="0">未提交</option>
          </select>
        </div>
      </div>
    </div>

    <!-- 申请表格 -->
    <div class="apply-table-container">
      <table class="apply-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>用户信息</th>
            <th>申请状态</th>
            <th>营业执照</th>
            <th>申请时间</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="apply in paginatedData" 
            :key="apply.id"
            @click="handleRowClick(apply)"
            @mouseenter="hoveredRow = apply.id"
            @mouseleave="hoveredRow = null"
          >
            <td>{{ apply.id }}</td>
            <td>
              <div class="user-info-cell">
                <div class="user-avatar">
                  <img :src="apply.avatar || defaultAvatar" :alt="apply.username">
                </div>
                <div class="user-details">
                  <div class="username">{{ apply.username }}</div>
                  <div class="shop-name">{{ apply.shopName || '未设置店铺名' }}</div>
                  <div class="contact-info">
                    <span class="phone">{{ apply.phone }}</span>
                    <span v-if="apply.email" class="email">{{ apply.email }}</span>
                  </div>
                </div>
              </div>
            </td>
            <td>
              <span class="status-badge" :class="getStatusClass(apply.licenseStatus)">
                {{ getStatusText(apply.licenseStatus) }}
              </span>
            </td>
            <td>
              <div v-if="apply.businessLicense" class="license-preview-small" @click.stop="previewLicense(apply.businessLicense)">
                <img :src="apply.businessLicense" alt="营业执照" />
                <div class="preview-overlay">
                  <i class="fas fa-search-plus"></i>
                </div>
              </div>
              <span v-else class="no-license">未上传</span>
            </td>
            <td>{{ formatDate(apply.updatedAt) }}</td>
            <td @click.stop>
              <div class="action-buttons">
                <!-- 审核按钮 -->
                <button 
                  v-if="apply.licenseStatus === 1"
                  class="btn btn-primary btn-sm" 
                  @click="handleReview(apply)"
                  title="审核申请"
                >
                  <i class="fas fa-edit"></i>
                  审核
                </button>
                
                <!-- 查看详情按钮 -->
                <button 
                  class="btn btn-info btn-sm" 
                  @click.stop="showDetail(apply)"
                  title="查看详情"
                >
                  <i class="fas fa-eye"></i>
                  详情
                </button>
              </div>
            </td>
            
            <!-- 悬停边框效果 -->
            <div 
              v-if="hoveredRow === apply.id" 
              class="border-animation"
              :style="getBorderAnimationStyle"
            ></div>
          </tr>
        </tbody>
      </table>

      <!-- 加载状态 -->
      <div v-if="loading" class="loading-state">
        <div class="spinner"></div>
        <p>加载中...</p>
      </div>

      <!-- 空状态 -->
      <div v-if="!loading && filteredData.length === 0" class="empty-state">
        <i class="fas fa-file-alt"></i>
        <p>暂无申请数据</p>
      </div>
    </div>

    <!-- 分页控件 -->
    <div v-if="!loading && filteredData.length > 0" class="pagination-container">
      <div class="pagination-info">
        显示第 {{ startIndex + 1 }} 到 {{ endIndex }} 条，共 {{ filteredData.length }} 条记录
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

    <!-- 审核模态框 -->
    <el-dialog
      v-model="reviewDialogVisible"
      title="审核店铺申请"
      width="600px"
      :close-on-click-modal="false"
    >
      <div v-if="selectedApply" class="review-dialog">
        <!-- 用户信息 -->
        <div class="review-user-info">
          <div class="review-avatar">
            <img :src="selectedApply.avatar || defaultAvatar" alt="用户头像" />
          </div>
          <div class="review-user-details">
            <h3>{{ selectedApply.username }}</h3>
            <p>
              <span class="label">店铺名：</span>
              <span class="value">{{ selectedApply.shopName || '未设置' }}</span>
            </p>
            <p>
              <span class="label">联系方式：</span>
              <span class="value">{{ selectedApply.phone }} {{ selectedApply.email ? '/ ' + selectedApply.email : '' }}</span>
            </p>
          </div>
        </div>

        <!-- 营业执照预览 -->
        <div class="license-review">
          <h4>营业执照</h4>
          <div v-if="selectedApply.businessLicense" class="license-image-container">
            <el-image
              :src="selectedApply.businessLicense"
              fit="contain"
              class="review-license-image"
            >
              <template #error>
                <div class="image-error-large">
                  <i class="fas fa-file-image"></i>
                  <p>图片加载失败</p>
                </div>
              </template>
            </el-image>
            <div class="image-actions">
              <el-button
                type="primary"
                size="small"
                @click="previewLicense(selectedApply!.businessLicense)"
              >
                查看大图
              </el-button>
              <a
                :href="selectedApply.businessLicense"
                target="_blank"
                class="download-link"
              >
                <el-button type="info" size="small">
                  下载
                </el-button>
              </a>
            </div>
          </div>
          <div v-else class="no-license-message">
            <i class="fas fa-exclamation-triangle"></i>
            用户未上传营业执照
          </div>
        </div>

        <!-- 审核表单 -->
        <el-form
          ref="reviewFormRef"
          :model="reviewForm"
          :rules="reviewRules"
          label-width="100px"
          class="review-form"
        >
          <el-form-item label="审核结果" prop="approved">
            <el-radio-group v-model="reviewForm.approved">
              <el-radio :label="true" class="approve-radio">
                <span class="radio-text">
                  <i class="fas fa-check-circle"></i> 通过
                </span>
              </el-radio>
              <el-radio :label="false" class="reject-radio">
                <span class="radio-text">
                  <i class="fas fa-times-circle"></i> 拒绝
                </span>
              </el-radio>
            </el-radio-group>
          </el-form-item>

          <el-form-item
            v-if="!reviewForm.approved"
            label="拒绝原因"
            prop="rejectReason"
          >
            <el-input
              v-model="reviewForm.rejectReason"
              type="textarea"
              :rows="3"
              placeholder="请输入拒绝原因，这将展示给用户"
              maxlength="200"
              show-word-limit
            />
          </el-form-item>
        </el-form>
      </div>

      <template #footer>
        <span class="dialog-footer">
          <el-button @click="reviewDialogVisible = false">取消</el-button>
          <el-button
            type="primary"
            :loading="reviewLoading"
            @click="handleSubmitReview"
          >
            提交审核
          </el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 详情模态框 -->
    <el-dialog
      v-model="detailDialogVisible"
      title="申请详情"
      width="700px"
    >
      <div v-if="selectedApply" class="detail-dialog">
        <!-- 用户详情信息 -->
        <div class="detail-section">
          <h3>用户信息</h3>
          <el-descriptions :column="2" border>
            <el-descriptions-item label="用户ID">
              {{ selectedApply.id }}
            </el-descriptions-item>
            <el-descriptions-item label="用户名">
              {{ selectedApply.username }}
            </el-descriptions-item>
            <el-descriptions-item label="店铺名称">
              {{ selectedApply.shopName || '未设置' }}
            </el-descriptions-item>
            <el-descriptions-item label="手机号">
              {{ selectedApply.phone }}
            </el-descriptions-item>
            <el-descriptions-item label="邮箱">
              {{ selectedApply.email || '未设置' }}
            </el-descriptions-item>
            <el-descriptions-item label="用户状态">
              <el-tag :type="getUserStatusTag(selectedApply.status)">
                {{ getUserStatusText(selectedApply.status) }}
              </el-tag>
            </el-descriptions-item>
            <el-descriptions-item label="用户等级">
              {{ getUserLevelText(selectedApply.userLevel) }}
            </el-descriptions-item>
            <el-descriptions-item label="注册时间">
              {{ formatDate(selectedApply.createdAt) }}
            </el-descriptions-item>
            <el-descriptions-item label="最后登录">
              {{ formatDate(selectedApply.lastLoginTime) }}
            </el-descriptions-item>
          </el-descriptions>
        </div>

        <!-- 申请状态详情 -->
        <div class="detail-section">
          <h3>申请状态</h3>
          <div class="status-detail">
            <div class="status-item">
              <span class="label">申请状态：</span>
              <el-tag :type="getStatusTagType(selectedApply.licenseStatus)">
                {{ getStatusText(selectedApply.licenseStatus) }}
              </el-tag>
            </div>
            <div class="status-item">
              <span class="label">申请时间：</span>
              <span>{{ formatDate(selectedApply.updatedAt) }}</span>
            </div>
            <div v-if="selectedApply.rejectReason" class="status-item">
              <span class="label">拒绝原因：</span>
              <span class="reject-reason-text">{{ selectedApply.rejectReason }}</span>
            </div>
          </div>
        </div>

        <!-- 营业执照预览 -->
        <div class="detail-section">
          <h3>营业执照</h3>
          <div v-if="selectedApply.businessLicense" class="detail-license-preview">
            <el-image
              :src="selectedApply.businessLicense"
              fit="contain"
              class="detail-license-image"
            >
              <template #error>
                <div class="detail-image-error">
                  <i class="fas fa-file-image"></i>
                  <p>图片加载失败</p>
                </div>
              </template>
            </el-image>
          </div>
          <div v-else class="no-license-detail">
            <i class="fas fa-exclamation-circle"></i>
            未上传营业执照
          </div>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import type { FormInstance } from 'element-plus'
import { adminApi } from '@/apis/admin'
import type { UserLicenseRes } from '@/types/adminType'

// 默认头像
import defaultAvatar from '@/assets/img/defaultAvatar.webp'

// 响应式数据
const loading = ref(true)
const licenseList = ref<UserLicenseRes[]>([])
const searchKeyword = ref('')
const filterStatus = ref<number | null>(null)
const reviewDialogVisible = ref(false)
const detailDialogVisible = ref(false)
const reviewLoading = ref(false)
const reviewFormRef = ref<FormInstance>()
const hoveredRow = ref<number | null>(null)

// 分页相关
const currentPage = ref(1)
const pageSize = 10

// 选中的申请
const selectedApply = ref<UserLicenseRes | null>(null)

// 审核表单
const reviewForm = reactive({
  approved: true,
  rejectReason: '',
})

// 审核表单验证规则
const reviewRules = {
  rejectReason: [
    {
      required: true,
      validator: (rule: any, value: string, callback: any) => {
        if (!reviewForm.approved && !value.trim()) {
          callback(new Error('拒绝时必须填写拒绝原因'))
        } else {
          callback()
        }
      }
    }
  ]
}

// 统计数据
const stats = computed(() => {
  return {
    pending: licenseList.value.filter(item => item.licenseStatus === 1).length,
    approved: licenseList.value.filter(item => item.licenseStatus === 2).length,
    rejected: licenseList.value.filter(item => item.licenseStatus === 3).length
  }
})

// 过滤后的数据
const filteredData = computed(() => {
  let data = licenseList.value
  
  // 状态筛选
  if (filterStatus.value !== null) {
    data = data.filter(item => item.licenseStatus === filterStatus.value)
  }
  
  // 关键字搜索
  if (searchKeyword.value.trim()) {
    const keyword = searchKeyword.value.toLowerCase()
    data = data.filter(item => 
      item.username.toLowerCase().includes(keyword) ||
      (item.shopName && item.shopName.toLowerCase().includes(keyword)) ||
      item.phone.includes(keyword) ||
      (item.email && item.email.toLowerCase().includes(keyword))
    )
  }
  
  return data
})

// 分页数据
const paginatedData = computed(() => {
  const start = (currentPage.value - 1) * pageSize
  const end = start + pageSize
  return filteredData.value.slice(start, end)
})

// 分页计算属性
const totalPages = computed(() => Math.ceil(filteredData.value.length / pageSize))
const startIndex = computed(() => (currentPage.value - 1) * pageSize)
const endIndex = computed(() => Math.min(currentPage.value * pageSize, filteredData.value.length))

// 可见页码
const visiblePages = computed(() => {
  const pages: number[] = []
  const total = totalPages.value
  const current = currentPage.value
  
  if (total <= 7) {
    for (let i = 1; i <= total; i++) {
      pages.push(i)
    }
  } else {
    if (current <= 4) {
      for (let i = 1; i <= 5; i++) pages.push(i)
      pages.push(total)
    } else if (current >= total - 3) {
      pages.push(1)
      for (let i = total - 4; i <= total; i++) pages.push(i)
    } else {
      pages.push(1)
      for (let i = current - 1; i <= current + 1; i++) pages.push(i)
      pages.push(total)
    }
  }
  
  return pages
})

// 边框动画样式
const getBorderAnimationStyle = computed(() => {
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

// 状态类名
const getStatusClass = (status: number) => {
  switch (status) {
    case 0: return 'status-unsubmitted'
    case 1: return 'status-pending'
    case 2: return 'status-approved'
    case 3: return 'status-rejected'
    default: return ''
  }
}

// 方法
const loadLicenseList = async () => {
  loading.value = true
  try {
    const response = await adminApi.getLicenseList()
    if (response.code === 1) {
      licenseList.value = response.data || []
    } else {
      ElMessage.error(response.msg || '加载失败')
    }
  } catch (error: any) {
    console.error('加载店铺申请列表失败:', error)
    ElMessage.error('加载失败，请重试')
  } finally {
    loading.value = false
  }
}

// 状态文本
const getStatusText = (status: number) => {
  const map: Record<number, string> = {
    0: '未提交',
    1: '待审核',
    2: '已通过',
    3: '已拒绝'
  }
  return map[status] || '未知状态'
}
const getStatusTagType = (status: number) => {
  const map: Record<number, string> = {
    0: 'info',
    1: 'warning',
    2: 'success',
    3: 'danger'
  }
  return map[status] || 'info'
}
// 用户状态标签
const getUserStatusTag = (status: number) => {
  const map: Record<number, string> = {
    0: 'danger',
    1: 'success',
    2: 'warning'
  }
  return map[status] || 'info'
}

// 用户状态文本
const getUserStatusText = (status: number) => {
  const map: Record<number, string> = {
    0: '封禁',
    1: '正常',
    2: '未认证'
  }
  return map[status] || '未知'
}

// 用户等级文本
const getUserLevelText = (level: number) => {
  const map: Record<number, string> = {
    1: '普通',
    2: '会员',
    3: '高级会员'
  }
  return map[level] || '普通'
}

// 格式化日期
const formatDate = (dateString: string | null) => {
  if (!dateString) return '未知'
  try {
    const date = new Date(dateString)
    return date.toLocaleDateString('zh-CN')
  } catch {
    return dateString
  }
}

// 处理筛选变化
const handleFilterChange = () => {
  currentPage.value = 1
}

// 处理搜索
const handleSearch = () => {
  currentPage.value = 1
}

// 处理分页大小变化
const handleSizeChange = (size: number) => {
  currentPage.value = 1
}

// 处理页码变化
const handleCurrentChange = (page: number) => {
  currentPage.value = page
}

// 点击行查看详情
const handleRowClick = (row: UserLicenseRes) => {
  selectedApply.value = row
  detailDialogVisible.value = true
}

// 显示详情
const showDetail = (row: UserLicenseRes) => {
  selectedApply.value = row
  detailDialogVisible.value = true
}

// 开始审核
const handleReview = (row: UserLicenseRes) => {
  console.log('开始审核');
  
  selectedApply.value = row
  // 重置表单
  Object.assign(reviewForm, {
    approved: true,
    rejectReason: '',
    remark: ''
  })
  reviewDialogVisible.value = true
}



// 预览营业执照
const previewLicense = (url: string) => {
  window.open(url, '_blank')
}

// 提交审核
const handleSubmitReview = async () => {
  if (!selectedApply.value) return
  
  // 验证表单
  if (!reviewFormRef.value) return
  await reviewFormRef.value.validate()
  
  reviewLoading.value = true
  try {
    const data = {
      userId: selectedApply.value.id,
      approved: reviewForm.approved,
      rejectReason: reviewForm.approved ? undefined : reviewForm.rejectReason
    }
    
    const response = await adminApi.handleLicense(data)
    if (response.code === 1) {
      ElMessage.success('审核提交成功')
      reviewDialogVisible.value = false
      await loadLicenseList()
    } else {
      ElMessage.error(response.msg || '提交失败')
    }
  } catch (error: any) {
    console.error('审核提交失败:', error)
    ElMessage.error('提交失败，请重试')
  } finally {
    reviewLoading.value = false
  }
}

// 分页切换
const changePage = (page: number) => {
  if (page >= 1 && page <= totalPages.value) {
    currentPage.value = page
  }
}

// 处理筛选
const handleFilter = () => {
  currentPage.value = 1
}

// 生命周期
onMounted(() => {
  loadLicenseList()
})
</script>

<style scoped>
.shop-apply-management {
  padding: 30px;
  min-height: 100vh;
  background: #f8f9fa;
}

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
  color: #ff9500;
  margin-right: 5px;
}

.stat-divider {
  color: #dee2e6;
}

.stat-pending {
  color: #e6a23c;
  font-weight: 600;
}

.stat-approved {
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
}

.apply-table-container {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  overflow: hidden;
  margin-bottom: 20px;
  min-height: 400px;
  position: relative;
}

.apply-table {
  width: 100%;
  border-collapse: collapse;
  position: relative;
}

.apply-table th,
.apply-table td {
  padding: 15px;
  text-align: left;
  border-bottom: 1px solid #e9ecef;
  color: #333;
  position: relative;
  z-index: 1;
}

.apply-table th {
  background: #f8f9fa;
  font-weight: 600;
  color: #495057;
  font-size: 14px;
  position: sticky;
  top: 0;
  z-index: 2;
}

.apply-table tbody tr {
  transition: all 0.2s ease;
  cursor: pointer;
  position: relative;
}

.apply-table tbody tr:hover {
  background: rgba(230,230,230);
}


.user-info-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  overflow: hidden;
  border: 2px solid #e9ecef;
  flex-shrink: 0;
}

.user-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.user-details {
  flex: 1;
  min-width: 0;
}

.username {
  font-weight: 600;
  color: #333;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.shop-name {
  font-size: 12px;
  color: #666;
  margin-bottom: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.contact-info {
  font-size: 12px;
  color: #999;
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.contact-info .email {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.status-badge {
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
  min-width: 60px;
  text-align: center;
}

.status-unsubmitted {
  background: #e9ecef;
  color: #495057;
}

.status-pending {
  background: #fff3cd;
  color: #856404;
}

.status-approved {
  background: #d4edda;
  color: #155724;
}

.status-rejected {
  background: #f8d7da;
  color: #721c24;
}

.license-preview-small {
  width: 60px;
  height: 60px;
  border-radius: 6px;
  overflow: hidden;
  position: relative;
  cursor: pointer;
  border: 2px solid #e9ecef;
}

.license-preview-small img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.preview-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  transition: opacity 0.2s ease;
}

.license-preview-small:hover .preview-overlay {
  opacity: 1;
}

.preview-overlay i {
  color: white;
  font-size: 16px;
}

.no-license {
  color: #999;
  font-size: 12px;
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

.btn-warning {
  background: #ffc107;
  color: #212529;
}

.btn-warning:hover {
  background: #e0a800;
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

.loading-state {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  text-align: center;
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

.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #6c757d;
}

.empty-state i {
  font-size: 48px;
  margin-bottom: 15px;
  opacity: 0.5;
}

.empty-state p {
  margin: 0;
  font-size: 16px;
}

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

/* 审核模态框样式调整 */
.review-dialog {
  padding: 8px 0;
}

.review-user-info {
  display: flex;
  gap: 16px;
  align-items: center;
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 1px solid #e4e7ed;
}

.review-avatar {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  overflow: hidden;
  border: 3px solid #409eff;
}

.review-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.review-user-details h3 {
  margin: 0 0 8px 0;
  font-size: 18px;
  color: #333;
}

.review-user-details p {
  margin: 4px 0;
  color: #666;
  font-size: 14px;
}

.review-user-details .label {
  color: #999;
}

.license-review h4 {
  margin: 0 0 12px 0;
  font-size: 16px;
  color: #333;
}

.license-image-container {
  background: #f5f5f5;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 16px;
  text-align: center;
}

.review-license-image {
  width: 100%;
  max-height: 400px;
  border-radius: 4px;
}

.image-error-large {
  padding: 40px;
  color: #999;
  text-align: center;
}

.image-error-large i {
  font-size: 48px;
  margin-bottom: 12px;
}

.image-actions {
  display: flex;
  gap: 12px;
  justify-content: center;
  margin-top: 12px;
}

.download-link {
  text-decoration: none;
}

.no-license-message {
  background: #fff8e1;
  border: 1px solid #ffd54f;
  border-radius: 8px;
  padding: 20px;
  text-align: center;
  color: #ff8f00;
  font-size: 14px;
}

.no-license-message i {
  margin-right: 8px;
  font-size: 18px;
}

.review-form {
  margin-top: 24px;
}

.approve-radio :deep(.el-radio__label) {
  color: #67c23a;
}

.reject-radio :deep(.el-radio__label) {
  color: #f56c6c;
}

.radio-text {
  display: flex;
  align-items: center;
  gap: 6px;
}

.detail-dialog {
  padding: 8px 0;
}

.detail-section {
  margin-bottom: 24px;
}

.detail-section h3 {
  margin: 0 0 12px 0;
  font-size: 16px;
  color: #333;
  font-weight: 600;
}

.status-detail {
  padding: 16px;
  background: #f8f9fa;
  border-radius: 8px;
}

.status-item {
  margin-bottom: 12px;
  display: flex;
  align-items: center;
}

.status-item:last-child {
  margin-bottom: 0;
}

.status-item .label {
  min-width: 80px;
  color: #666;
  font-size: 14px;
}

.reject-reason-text {
  color: #f56c6c;
  background: #fef0f0;
  padding: 8px 12px;
  border-radius: 4px;
  flex: 1;
}

.detail-license-preview {
  background: #f5f5f5;
  border-radius: 8px;
  padding: 16px;
  text-align: center;
}

.detail-license-image {
  width: 100%;
  max-height: 400px;
  border-radius: 4px;
}

.detail-image-error {
  padding: 40px;
  color: #999;
  text-align: center;
}

.no-license-detail {
  background: #f5f5f5;
  border-radius: 8px;
  padding: 20px;
  text-align: center;
  color: #999;
}

.no-license-detail i {
  margin-right: 8px;
  font-size: 20px;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
}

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
  
  .apply-table th,
  .apply-table td {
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
  .shop-apply-management {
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