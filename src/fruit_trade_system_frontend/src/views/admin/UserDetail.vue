<!-- views/admin/UserDetail.vue -->
<template>
  <div class="modal-overlay" @click.self="$emit('close')">
    <div class="modal-content">
      <!-- 模态框头部 -->
      <div class="modal-header">
        <h2>用户详细信息</h2>
        <button class="close-btn" @click="$emit('close')">
          <i class="fas fa-times"></i>
        </button>
      </div>

      <!-- 模态框内容 -->
      <div class="modal-body">
        <div class="user-profile">
          <!-- 用户头像和基本信息 -->
          <div class="profile-header">
            <div class="avatar-section">
              <div class="user-avatar-large">
                <img :src="user.avatar || defaultAvatar" :alt="user.username">
              </div>
              <h3>{{ user.username }}</h3>
              <span class="user-id">ID: {{ user.id }} | 用户编号: {{ user.userNo }}</span>
            </div>
            
            <div class="status-section">
              <span class="status-badge" :class="getStatusClass(user.status)">
                {{ getStatusText(user.status) }}
              </span>
              <span class="level-badge-large" :class="getLevelClass(user.userLevel)">
                {{ getUserLevelText(user.userLevel) }}
              </span>
              <button class="btn btn-danger" @click="handleDelete">
                <i class="fas fa-trash"></i>
                删除用户
              </button>
            </div>
          </div>

          <!-- 详细信息 -->
          <div class="user-details-grid">
            <div class="detail-item">
              <label>手机号</label>
              <span>{{ user.phone }}</span>
            </div>
            
            <div class="detail-item">
              <label>邮箱</label>
              <span>{{ user.email }}</span>
            </div>
            
            <div class="detail-item">
              <label>生日</label>
              <span>{{ formatDate(user.birthday) }}</span>
            </div>
            
            <div class="detail-item">
              <label>性别</label>
              <span>{{ getGenderText(user.gender) }}</span>
            </div>
            
            <div class="detail-item">
              <label>个性签名</label>
              <span>{{ user.slogan || '暂无签名' }}</span>
            </div>
            
            <div class="detail-item">
              <label>注册时间</label>
              <span>{{ formatDateTime(user.createdAt) }}</span>
            </div>
            
            <div class="detail-item">
              <label>最后登录时间</label>
              <span>{{ user.lastLoginTime ? formatDateTime(user.lastLoginTime) : '从未登录' }}</span>
            </div>
            
            <div class="detail-item">
              <label>信用分</label>
              <span class="credit">{{ user.credit }}</span>
            </div>
            
            <div class="detail-item">
              <label>账户余额</label>
              <span class="amount">¥{{ user.balance?.toFixed(2) || '0.00' }}</span>
            </div>
            
            <div class="detail-item">
              <label>店铺名称</label>
              <span>{{ user.shopName || '暂无店铺' }}</span>
            </div>
            
            <div class="detail-item">
              <label>更新时间</label>
              <span>{{ formatDateTime(user.updatedAt) }}</span>
            </div>
            
            <div v-if="user.deletedAt" class="detail-item">
              <label>删除时间</label>
              <span class="deleted">{{ formatDateTime(user.deletedAt) }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- 模态框底部 -->
      <div class="modal-footer">
        <button class="btn btn-secondary" @click="$emit('close')">
          关闭
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { userInfo } from '@/types/adminType'
import { ElMessageBox } from 'element-plus';
import defaultAvatar from '@/assets/img/defaultAvatar.webp'
// 定义Props和Emits
const props = defineProps<{
  user: userInfo
}>()

const emit = defineEmits<{
  close: []
  delete: [userId: number]
}>()

// 方法
const handleDelete = async () => {
  await ElMessageBox.confirm(`确定要删除用户 "${props.user.username}" 吗？此操作将删除所有关联数据且不可恢复！`, '提示', {
      type: 'warning'
    })
    emit('delete', props.user.id)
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

const getGenderText = (gender: number) => {
  switch (gender) {
    case 0: return '保密'
    case 1: return '男'
    case 2: return '女'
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

const formatDate = (dateString: string) => {
  if (!dateString) return '未设置'
  return new Date(dateString).toLocaleDateString('zh-CN')
}

const formatDateTime = (dateTimeString: string) => {
  if (!dateTimeString) return '未知'
  return new Date(dateTimeString).toLocaleString('zh-CN')
}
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
  z-index: 1000;
  padding: 20px;
  backdrop-filter: blur(2px);
}

.modal-content {
  background: white;
  border-radius: 12px;
  width: 100%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 25px 30px;
  border-bottom: 1px solid #e9ecef;
  background: linear-gradient(135deg, #1e3c72 0%,  #34a3ad 100%);
  color: white;
  border-radius: 12px 12px 0 0;
}

.modal-header h2 {
  margin: 0;
  font-size: 24px;
  font-weight: 600;
}

.close-btn {
  background: rgba(255, 255, 255, 0.1);
  border: none;
  font-size: 20px;
  color: white;
  cursor: pointer;
  padding: 8px;
  border-radius: 6px;
  transition: all 0.2s ease;
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.close-btn:hover {
  background: rgba(255, 255, 255, 0.2);
  transform: rotate(90deg);
}

.modal-body {
  padding: 30px;
}

.user-profile {
  display: flex;
  flex-direction: column;
  gap: 25px;
}

.profile-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  padding-bottom: 25px;
  border-bottom: 2px solid #e9ecef;
}

.avatar-section {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 10px;
}

.user-avatar-large {
  width: 100px;
  height: 100px;
  border-radius: 50%;
  overflow: hidden;
  border: 4px solid #e3f2fd;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.user-avatar-large img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-section h3 {
  margin: 0;
  font-size: 24px;
  color: #333;
  font-weight: 600;
}

.user-id {
  color: #6c757d;
  font-size: 14px;
  background: #f8f9fa;
  padding: 4px 12px;
  border-radius: 20px;
  display: inline-block;
}

.status-section {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 15px;
}

.status-badge {
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 500;
  display: inline-block;
  min-width: 80px;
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

.level-badge-large {
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 500;
  display: inline-block;
  min-width: 100px;
  text-align: center;
}

.level-normal {
  background: #e9ecef;
  color: #495057;
}

.level-vip {
  background: #e3f2fd;
  color: #1e3c72;
  border: 1px solid #4dabf7;
}

.level-svip {
  background: linear-gradient(45deg, #ffd700, #ffed4e);
  color: #856404;
  font-weight: 600;
}

.user-details-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 20px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 10px;
  background: #f8f9fa;
  border-radius: 10px;
  transition: all 0.2s ease;
}

.detail-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  background: white;
}

.detail-item label {
  font-weight: 600;
  color: #495057;
  font-size: 14px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.detail-item span {
  color: #333;
  font-size: 16px;
  word-break: break-all;
}

.amount {
  color: #e74c3c;
  font-weight: 600;
  font-size: 18px;
}

.credit {
  color: #27ae60;
  font-weight: 600;
  font-size: 18px;
}

.deleted {
  color: #ff6b6b;
  font-weight: 500;
}

.modal-footer {
  padding: 20px 30px;
  border-top: 1px solid #e9ecef;
  display: flex;
  justify-content: flex-end;
  background: #f8f9fa;
  border-radius: 0 0 12px 12px;
}

.btn {
  padding: 12px 24px;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.btn-secondary {
  background: #6c757d;
  color: white;
}

.btn-secondary:hover {
  background: #5a6268;
  transform: translateY(-1px);
}

.btn-danger {
  background: #ff6b6b;
  color: white;
}

.btn-danger:hover {
  background: #fa5252;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
}

@media (max-width: 768px) {
  .modal-content {
    max-width: 95%;
  }
  
  .profile-header {
    flex-direction: column;
    gap: 20px;
  }
  
  .status-section {
    align-items: stretch;
    flex-direction: row;
    flex-wrap: wrap;
  }
  
  .user-details-grid {
    grid-template-columns: 1fr;
  }
}
</style>