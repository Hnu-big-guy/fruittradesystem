<template>
  <div class="user-management">
    <!-- 页面标题和操作栏 -->
    <div class="page-header">
      <div class="header-left">
        <h1>用户账户管理</h1>
        <div class="total-users">
          <i class="fas fa-users"></i>
          <span>总用户数: {{ totalUsers }}</span>
        </div>
      </div>
      <div class="header-right">
        <!-- 批量操作 -->
        <div class="batch-actions" v-if="selectedUsers.length > 0">
          <button class="btn btn-danger" @click="batchDeleteUsers">
            <i class="fas fa-trash"></i>
            批量删除 ({{ selectedUsers.length }})
          </button>
        </div>
        
        <!-- 搜索和筛选 -->
        <div class="search-filter">
          <div class="search-box">
            <i class="fas fa-search"></i>
            <input 
              v-model="searchKeyword" 
              type="text" 
              placeholder="搜索用户名、手机号或邮箱..."
              @input="handleSearch"
            >
          </div>
          <select v-model="filterStatus" @change="handleFilter" class="filter-select">
            <option value="">全部状态</option>
            <option value="1">正常</option>
            <option value="0">禁用</option>
            <option value="2">未验证</option>
          </select>
        </div>
      </div>
    </div>

    <!-- 用户表格 -->
    <div class="user-table-container">
      <table class="user-table">
        <thead>
          <tr>
            <th>
              <input 
                type="checkbox" 
                v-model="selectAll"
                @change="toggleSelectAll"
              >
            </th>
            <th>用户ID</th>
            <th>头像</th>
            <th>用户名</th>
            <th>手机号</th>
            <th>邮箱</th>
            <th>注册时间</th>
            <th>状态</th>
            <th>会员等级</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr 
            v-for="user in paginatedUsers" 
            :key="user.id"
            :class="{ selected: selectedUsers.includes(user.id) }"
            @click="handleRowClick($event, user.id)"
            @mouseenter="hoveredRow = user.id"
            @mouseleave="hoveredRow = null"
          >
            <td @click.stop>
              <input 
                type="checkbox" 
                :value="user.id"
                v-model="selectedUsers"
                @click.stop
              >
            </td>
            <td>{{ user.id }}</td>
            <td>
              <div class="user-avatar">
                <img :src="user.avatar||defaultAvatar" :alt="user.username">
              </div>
            </td>
            <td>{{ user.username }}</td>
            <td>{{ user.phone }}</td>
            <td>{{ user.email }}</td>
            <td>{{ formatDate(user.createdAt) }}</td>
            <td>
              <span class="status-badge" :class="getStatusClass(user.status)">
                {{ getStatusText(user.status) }}
              </span>
            </td>
            <td>
              <span class="level-badge" :class="getLevelClass(user.userLevel)">
                {{ getUserLevelText(user.userLevel) }}
              </span>
            </td>
            <td @click.stop>
              <div class="action-buttons">
                <!-- 封禁/解封按钮 -->
                <button 
                  v-if="user.status === 1" 
                  class="btn btn-warning btn-sm" 
                  @click="banUser(user)"
                  title="封禁用户"
                >
                  <i class="fas fa-ban"></i>
                  封禁
                </button>
                <button 
                  v-else-if="user.status === 0" 
                  class="btn btn-success btn-sm" 
                  @click="unbanUser(user)"
                  title="解封用户"
                >
                  <i class="fas fa-unlock"></i>
                  解封
                </button>
                <button 
                  v-else 
                  class="btn btn-warning btn-sm" 
                  @click="banUser(user)"
                  title="封禁用户"
                >
                  <i class="fas fa-ban"></i>
                  封禁
                </button>
                
                <!-- 删除按钮 -->
                <button class="btn btn-danger btn-sm" @click="deleteUser(user)" title="删除用户">
                  <i class="fas fa-trash"></i>
                  删除
                </button>
              </div>
            </td>
            
            <!-- 悬停边框效果 -->
            <div 
              v-if="hoveredRow === user.id" 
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
      <div v-if="!loading && filteredUsers.length === 0" class="empty-state">
        <i class="fas fa-users"></i>
        <p>暂无用户数据</p>
      </div>
    </div>

    <!-- 分页控件 -->
    <div v-if="!loading && filteredUsers.length > 0" class="pagination-container">
      <div class="pagination-info">
        显示第 {{ startIndex + 1 }} 到 {{ endIndex }} 条，共 {{ filteredUsers.length }} 条记录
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

    <!-- 用户详情模态框 -->
    <UserDetailModal
      v-if="selectedUserDetail"
      :user="selectedUserDetail"
      @close="selectedUserDetail = null"
      @delete="handleDeleteUser"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { adminApi } from '@/apis/admin'
import type { userInfo } from '@/types/adminType'
import UserDetailModal from '@/views/admin/UserDetail.vue'
import defaultAvatar from '@/assets/img/defaultAvatar.webp'
import { ElMessageBox, ElMessage } from 'element-plus'
// 响应式数据
const users = ref<userInfo[]>([])
const selectedUsers = ref<number[]>([])
const selectAll = ref(false)
const searchKeyword = ref('')
const filterStatus = ref('')
const currentPage = ref(1)
const pageSize = 10
const loading = ref(false)
const selectedUserDetail = ref<userInfo | null>(null)
const totalUsers = ref(0)
const hoveredRow = ref<number | null>(null)

// 计算属性
const filteredUsers = computed(() => {
  let filtered = users.value

  // 搜索过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filtered = filtered.filter(user => 
      user.username.toLowerCase().includes(keyword) ||
      user.phone.includes(keyword) ||
      user.email.toLowerCase().includes(keyword)
    )
  }

  // 状态过滤
  if (filterStatus.value !== '') {
    filtered = filtered.filter(user => user.status.toString() === filterStatus.value)
  }

  return filtered
})

const totalPages = computed(() => Math.ceil(filteredUsers.value.length / pageSize))
const paginatedUsers = computed(() => {
  const start = (currentPage.value - 1) * pageSize
  const end = start + pageSize
  return filteredUsers.value.slice(start, end)
})

const startIndex = computed(() => (currentPage.value - 1) * pageSize)
const endIndex = computed(() => Math.min(currentPage.value * pageSize, filteredUsers.value.length))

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
  // 动态计算高度，确保边框覆盖整行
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

// 方法
const loadUsers = async () => {
  loading.value = true
  try {
    // 获取用户数据
    const usersRes = await adminApi.getAllUsers()
    if (usersRes.code === 1) {
      users.value = usersRes.data
      totalUsers.value = usersRes.data.length
    }
    
    // 获取统计数据
    const statsRes = await adminApi.getData()
    if (statsRes.code === 1) {
      totalUsers.value = statsRes.data.totalUsers
    }
  } catch (error) {
    console.error('加载用户数据失败:', error)
    ElMessage.error(`加载用户数据失败:${error}`)
  } finally {
    loading.value = false
  }
}

const toggleSelectAll = () => {
  if (selectAll.value) {
    selectedUsers.value = paginatedUsers.value.map(user => user.id)
  } else {
    selectedUsers.value = []
  }
}

const batchDeleteUsers = async () => {
  try {
    await ElMessageBox.confirm(
      `确定要删除选中的 ${selectedUsers.value.length} 个用户吗？此操作将删除所有关联数据！`,
      '确认批量删除',
      {
        type: 'warning',
        confirmButtonText: '确认删除',
        cancelButtonText: '取消'
      }
    )
    
    const deletePromises = selectedUsers.value.map(id => adminApi.deleteUser(id))
    await Promise.all(deletePromises)
    selectedUsers.value = []
    selectAll.value = false
    loadUsers() // 重新加载数据
    ElMessage.success('批量删除成功！')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('批量删除失败:', error)
      ElMessage.error(`批量删除失败：${error}`)
    }
  }
}

const deleteUser = async (user: userInfo) => {
  try {
    await ElMessageBox.confirm(
      `确定要删除用户 "${user.username}" 吗？此操作将删除所有关联数据且不可恢复！`,
      '警告',
      {
        type: 'warning',
        confirmButtonText: '确认删除',
        cancelButtonText: '取消'
      }
    )
    
    await adminApi.deleteUser(user.id)
    
    // 从本地列表中移除
    const index = users.value.findIndex(u => u.id === user.id)
    if (index !== -1) {
      users.value.splice(index, 1)
    }
    
    // 从选中列表中移除
    const selectedIndex = selectedUsers.value.indexOf(user.id)
    if (selectedIndex !== -1) {
      selectedUsers.value.splice(selectedIndex, 1)
    }
    
    ElMessage.success('删除成功！')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('删除用户失败:', error)
      ElMessage.error(`删除失败：${error}`)
    }
  }
}

// 封禁用户
const banUser = async (user: userInfo) => {
  try {
    await ElMessageBox.confirm(
      `确定要封禁用户 "${user.username}" 吗？封禁后该用户将无法登录系统！`,
      '确认封禁',
      {
        type: 'warning',
        confirmButtonText: '确认封禁',
        cancelButtonText: '取消'
      }
    )
    
    const res = await adminApi.banUser(user.id)
    if (res.code === 1) {
      // 更新本地用户状态
      const index = users.value.findIndex(u => u.id === user.id)
      if (index !== -1 && users.value[index]) {
        users.value[index]!.status = 0 // 状态设置为禁用
      }
      ElMessage.success('封禁成功！')
    } else {
      ElMessage.error(res.msg || '封禁失败')
    }
  } catch (error) {
    if (error !== 'cancel') {
      console.error('封禁用户失败:', error)
      ElMessage.error(`封禁失败：${error}`)
    }
  }
}

// 解封用户
const unbanUser = async (user: userInfo) => {
  try {
    await ElMessageBox.confirm(
      `确定要解封用户 "${user.username}" 吗？解封后该用户可以正常登录系统！`,
      '确认解封',
      {
        type: 'success',
        confirmButtonText: '确认解封',
        cancelButtonText: '取消'
      }
    )
    
    const res = await adminApi.unBanUser(user.id)
    if (res.code === 1) {
      // 更新本地用户状态
      const index = users.value.findIndex(u => u.id === user.id)
      if (index !== -1 && users.value[index]) {
        users.value[index]!.status = 1 // 状态设置为正常
      }
      ElMessage.success('解封成功！')
    } else {
      ElMessage.error(res.msg || '解封失败')
    }
  } catch (error) {
    if (error !== 'cancel') {
      console.error('解封用户失败:', error)
      ElMessage.error(`解封失败：${error}`)
    }
  }
}

const viewUserDetail = async (userId: number) => {
  try {
    const res = await adminApi.getUserDetail(userId)
    console.log(res);
    
    if (res.code === 1) {
      selectedUserDetail.value = res.data
    }
  } catch (error) {
    ElMessage.error(`获取用户详情失败:${error}`)
  }
}

// 处理行点击事件
const handleRowClick = (event: MouseEvent, userId: number) => {
  // 检查点击的是否是操作按钮区域
  const target = event.target as HTMLElement
  const isActionButton = target.closest('.action-buttons') || 
                       target.closest('input[type="checkbox"]')
  
  // 如果不是操作按钮区域，则显示用户详情
  if (!isActionButton) {
    viewUserDetail(userId)
  }
}

const handleDeleteUser = (userId: number) => {
  const user = users.value.find(u => u.id === userId)
  if (user) {
    deleteUser(user)
  }
  selectedUserDetail.value = null
}

const handleSearch = () => {
  currentPage.value = 1
}

const handleFilter = () => {
  currentPage.value = 1
}

const changePage = (page: number) => {
  if (page >= 1 && page <= totalPages.value) {
    currentPage.value = page
  }
}

const formatDate = (dateString: string) => {
  if (!dateString) return '未知'
  return new Date(dateString).toLocaleDateString('zh-CN')
}

const getStatusClass = (status: number) => {
  switch (status) {
    case 0: return 'status-inactive'
    case 1: return 'status-active'
    case 2: return 'status-unverified'
    default: return ''
  }
}

const getStatusText = (status: number) => {
  switch (status) {
    case 0: return '禁用'
    case 1: return '正常'
    case 2: return '未验证'
    default: return '未知'
  }
}

const getLevelClass = (level: number) => {
  switch (level) {
    case 1: return 'level-normal'
    case 2: return 'level-vip'
    case 3: return 'level-svip'
    default: return 'level-normal'
  }
}

const getUserLevelText = (level: number) => {
  switch (level) {
    case 1: return '普通用户'
    case 2: return '会员'
    case 3: return '高级会员'
    default: return '普通用户'
  }
}

// 生命周期
onMounted(() => {
  loadUsers()
})
</script>

<style scoped>
.user-management {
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

.total-users {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #6c757d;
  font-size: 14px;
}

.total-users i {
  color: #4dabf7;
}

.header-right {
  display: flex;
  flex-direction: column;
  gap: 15px;
  align-items: flex-end;
}

.batch-actions {
  display: flex;
  gap: 10px;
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

.user-table-container {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  overflow: hidden;
  margin-bottom: 20px;
  min-height: 400px;
  position: relative;
}

.user-table {
  width: 100%;
  border-collapse: collapse;
  position: relative;
}

.user-table th,
.user-table td {
  padding: 15px;
  text-align: left;
  border-bottom: 1px solid #e9ecef;
  color: #333;
  position: relative;
  z-index: 1; /* 确保内容在边框之上 */
}

.user-table th {
  background: #f8f9fa;
  font-weight: 600;
  color: #495057;
  font-size: 14px;
  position: sticky;
  top: 0;
  z-index: 2; /* 表头在最上层 */
}

.user-table tbody tr {
  transition: all 0.2s ease;
  cursor: pointer;
  position: relative;
}

.user-table tbody tr:hover {
  background: rgb(230, 230, 230);
}

.user-table tbody tr.selected {
  background: #e3f2fd;
}


@keyframes borderFlow {
  0% {
    background-position: 100% 0;
  }
  100% {
    background-position: -100% 0;
  }
}


@keyframes trailEffect {
  0% {
    background-position: 200% 0;
    opacity: 0.7;
  }
  50% {
    opacity: 0.3;
  }
  100% {
    background-position: -200% 0;
    opacity: 0.7;
  }
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  overflow: hidden;
  border: 2px solid #e9ecef;
}

.user-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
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

.status-active {
  background: #d4edda;
  color: #155724;
}

.status-inactive {
  background: #f8d7da;
  color: #721c24;
}

.status-unverified {
  background: #fff3cd;
  color: #856404;
}

.level-badge {
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 500;
  display: inline-block;
  min-width: 80px;
  text-align: center;
}

.level-normal {
  background: #e9ecef;
  color: #495057;
}

.level-vip {
  background: #e3f2fd;
  color: #1e3c72;
}

.level-svip {
  background: linear-gradient(45deg, #ffd700, #ffed4e);
  color: #856404;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

.btn {
  padding: 8px 12px;
  border: none;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 5px;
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

.btn-success {
  background: #28a745;
  color: white;
}

.btn-success:hover {
  background: #218838;
}

.btn-danger {
  background: #ff6b6b;
  color: white;
}

.btn-danger:hover {
  background: #fa5252;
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
}
</style>