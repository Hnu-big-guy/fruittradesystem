<template>
  <div class="my-info">
      <h3>个人信息</h3>
    
    <form class="profile-form" @submit.prevent="handleSubmit">
      <!-- 隐藏的文件输入 -->
      <input 
        type="file" 
        ref="fileInput"
        accept="image/jpeg,image/jpg,image/png,image/gif"
        @change="handleFileSelect"
        class="file-input"
      />
      
      <div class="form-section">
        
        <!-- 头像区域 -->
        <div class="avatar-section">
          <div class="avatar-preview">
            <img :src="previewAvatar" alt="用户头像" class="avatar-image">
            <div v-if="form.avatar && form.avatar !== authStore.userInfo?.avatar" 
                 class="avatar-badge">
              新头像
            </div>
          </div>
          <div class="avatar-actions">
            <h3>头像设置</h3>
            <p>支持 JPG、PNG、GIF 格式，大小不超过 5MB</p>
            <button type="button" class="upload-btn" @click="handleUpload" :disabled="uploadLoading">
              <span class="iconfont icon-shangchuantupian"></span>
              {{ uploadLoading ? '上传中...' : '上传头像' }}
            </button>
          </div>
        </div>

        <!-- 表单字段 -->
        <div class="form-grid">
          <div class="form-group">
            <label class="form-label">用户名</label>
            <div class="input-with-icon">
              <input
                type="text"
                v-model="form.username"
                :placeholder="userName"
                class="form-input"
              />
              <span class="input-icon iconfont icon-bianji"></span>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">店铺名</label>
            <div class="input-with-icon">
              <input
                type="text"
                v-model="form.shopName"
                placeholder="请输入店铺名"
                class="form-input"
              />
              <span class="input-icon iconfont icon-bianji"></span>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">邮箱地址</label>
            <div class="input-with-icon">
              <input 
                type="email" 
                v-model="form.email"
                placeholder="请输入邮箱"
                class="form-input"
              >
              <span class="input-icon iconfont icon-bianji"></span>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">手机号</label>
            <div class="input-with-icon">
              <input 
                type="text" 
                v-model="form.phone"
                placeholder="请输入手机号"
                class="form-input"
              >
              <span class="input-icon iconfont icon-bianji"></span>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">性别</label>
            <div class="radio-group">
              <label class="radio-option">
                <input type="radio" :value="1" v-model.number="form.gender" class="radio-input">
                <span class="radio-label">男</span>
              </label>
              <label class="radio-option">
                <input type="radio" :value="2" v-model.number="form.gender" class="radio-input">
                <span class="radio-label">女</span>
              </label>
              <label class="radio-option">
                <input type="radio" :value="0" v-model.number="form.gender" class="radio-input">
                <span class="radio-label">保密</span>
              </label>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">生日</label>
            <div class="birthday-selectors">
              <select v-model.number="form.birthYear" class="birthday-select">
                <option :value="0">请选择年份</option>
                <option v-for="year in years" :key="year" :value="year">{{ year }}</option>
              </select>
              <span class="birthday-separator">年</span>
              <select v-model.number="form.birthMonth" class="birthday-select">
                <option :value="0">请选择月份</option>
                <option v-for="month in 12" :key="month" :value="month">{{ month }}</option>
              </select>
              <span class="birthday-separator">月</span>
              <select v-model.number="form.birthDay" class="birthday-select">
                <option :value="0">请选择日期</option>
                <option v-for="day in daysInMonth" :key="day" :value="day">{{ day }}</option>
              </select>
              <span class="birthday-separator">日</span>
            </div>
          </div>
        </div>
      </div>

      <div class="form-actions">
        <button type="submit" :disabled="loading" class="submit-btn primary-btn">
          <span v-if="loading" class="loading-spinner"></span>
          {{ loading ? '保存中...' : '保存更改' }}
        </button>
        <button type="button" @click="resetForm" class="reset-btn secondary-btn" :disabled="loading">
          重置
        </button>
      </div>
    </form>
  </div>
</template>
<script setup>
  import { ref, reactive, computed, onMounted, watch } from 'vue'
  import { useAuthStore } from '@/stores/authStore'
  import pitaya from '@/assets/img/pitaya.png'
  import request from '@/utils/request'
  
  const authStore = useAuthStore()
  const loading = ref(false)
  const uploadLoading = ref(false)
  const fileInput = ref(null)
  
  // 用户头像 - 从 store 获取
  const userAvatar = computed(() => {
    return authStore.userInfo?.avatar || pitaya
  })
  
  // 用户名
  const userName = computed(() => {
    if (!authStore.isLoggedIn) {
      return '未登录'
    }
    return authStore.userInfo?.username || '用户'
  })
  
  // 表单数据
  const form = reactive({
    shopName: '',
    username: '',
    email: '',
    phone: '',
    avatar: '',  // 表单中的头像，初始为空
    gender: 0,
    birthYear: 0,
    birthMonth: 0,
    birthDay: 0
  })
  
  // 预览头像 - 只在表单中显示，不更新全局
  const previewAvatar = computed(() => {
    // 如果表单中有新上传的头像，显示表单头像，否则显示当前用户头像
    return form.avatar || userAvatar.value
  })
  
  const years = ref([])
  
  // 根据年月计算天数
  const daysInMonth = computed(() => {
    if (form.birthYear && form.birthMonth) {
      return new Date(form.birthYear, form.birthMonth, 0).getDate()
    }
    return 31
  })
  
  // 初始化年份选项
  const initYears = () => {
    const currentYear = new Date().getFullYear()
    for (let year = currentYear - 100; year <= currentYear; year++) {
      years.value.push(year)
    }
  }
  
  // 从用户信息初始化表单
  const initFormFromUserInfo = () => {
    if (authStore.userInfo) {
      console.log('初始化表单数据:', authStore.userInfo)
      form.shopName = authStore.userInfo.shopName || ''
      form.username = authStore.userInfo.username || ''
      form.email = authStore.userInfo.email || ''
      form.phone = authStore.userInfo.phone || ''
      form.avatar = authStore.userInfo.avatar || ''  // 初始化表单头像为当前头像
      form.gender = authStore.userInfo.gender || 0
      
      // 生日 - 解析 LocalDate
      if (authStore.userInfo.birthday) {
        const birthdayStr = authStore.userInfo.birthday
        const [year, month, day] = birthdayStr.split('-')
        form.birthYear = parseInt(year) || 0
        form.birthMonth = parseInt(month) || 0
        form.birthDay = parseInt(day) || 0
      }
    }
  }
  
  // 触发文件选择
  const handleUpload = () => {
    fileInput.value?.click()
  }
  
  // 处理文件选择
  const handleFileSelect = async (event) => {
    const file = event.target.files[0]
    if (!file) return
  
    // 验证文件类型
    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif']
    if (!validTypes.includes(file.type)) {
      alert('请选择 JPG、PNG 或 GIF 格式的图片')
      return
    }
  
    // 验证文件大小 (5MB)
    if (file.size > 5 * 1024 * 1024) {
      alert('图片大小不能超过 5MB')
      return
    }
  
    uploadLoading.value = true
  
    try {
      // 创建 FormData
      const formData = new FormData()
      formData.append('image', file)
  
      // 使用 axios 上传图片到 OSS
      const response = await request.post('/upload', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      })
  
      if (response.code === 1) {
        // 只更新表单中的头像，不更新 store
        const avatarUrl = response.data
        form.avatar = avatarUrl
        
        // 不更新 store 和 localStorage，只在表单中预览
        console.log('头像已上传，等待提交保存:', avatarUrl)
      } else {
        alert(response.message || '头像上传失败')
      }
    } catch (error) {
      console.error('上传头像失败:', error)
      alert('头像上传失败，请重试')
    } finally {
      uploadLoading.value = false
      // 清空文件输入，允许选择相同文件再次触发change事件
      event.target.value = ''
    }
  }
  
  // 处理表单提交
  const handleSubmit = async () => {
    if (!authStore.isLoggedIn) {
      alert('请先登录')
      return
    }
  
    // 验证表单数据
    if (!form.username.trim()) {
      alert('请输入用户名')
      return
    }
  
    if (!form.phone.trim()) {
      alert('请输入手机号')
      return
    }
  
    // 邮箱格式验证（可选）
    if (form.email && !isValidEmail(form.email)) {
      alert('邮箱格式不正确')
      return
    }
  
    loading.value = true
    
    try {
      // 准备提交数据 - 根据 UserUpdateDTO 字段
      const updateData = {
        id: authStore.userInfo?.id,
        username: form.username.trim(),
        shopName: form.shopName.trim(),
        email: form.email.trim(),
        phone: form.phone.trim(),
        avatar: form.avatar,  // 使用表单中的头像（可能是新上传的）
        gender: form.gender,
        birthday: form.birthYear && form.birthMonth && form.birthDay 
          ? `${form.birthYear}-${form.birthMonth.toString().padStart(2, '0')}-${form.birthDay.toString().padStart(2, '0')}`
          : null
      }
      
      console.log('提交用户信息:', updateData)
      
      // 调用 store 的更新方法
      const result = await authStore.updateUserInfo(updateData)
      if (result.success) {
        alert('个人信息更新成功！')
        console.log('更新后的用户信息:', authStore.userInfo)
      } else {
        alert(result.msg || '更新失败')
      }
    } catch (error) {
      console.error('更新用户信息失败:', error)
      alert('更新失败，请重试')
    } finally {
      loading.value = false
    }
  }
  
  // 邮箱验证函数
  const isValidEmail = (email) => {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return emailRegex.test(email)
  }
  
  // 重置表单（如果需要）
  const resetForm = () => {
    initFormFromUserInfo()
  }
  
  onMounted(() => {
    initYears()
    initFormFromUserInfo()
  })
  
  // 监听用户信息变化，更新表单
  watch(() => authStore.userInfo, initFormFromUserInfo)
  </script>
  
<style scoped>
.my-info {
  min-height: 100%;
}
 h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}
.page-header {
  margin-bottom: 40px;
  padding-bottom: 20px;
  border-bottom: 1px solid var(--border-color, #f0f0f0);
}

.page-title {
  font-size: 22px;
  font-weight: 700;
  color: var(--text-primary, #333333);
}

.page-subtitle {
  font-size: 15px;
  color: var(--text-secondary, #666666);
  margin: 0;
}

.profile-form {
  max-width: 900px;
}

.form-section {
  background: var(--bg-card, #ffffff);
  border-radius: 12px;
  margin-bottom: 30px;
}

.section-title {
  font-size: 20px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  margin: 0 0 25px 0;
  padding-bottom: 15px;
  border-bottom: 2px solid var(--primary-light, rgba(39, 186, 155, 0.1));
}

.avatar-section {
  display: flex;
  align-items: center;
  gap: 30px;
  margin-bottom: 40px;
  padding: 25px;
  background: var(--bg-third, #fafafa);
  border-radius: 10px;
}

.avatar-preview {
  position: relative;
  flex: 0 0 auto;
}

.avatar-image {
  width: 100px;
  height: 100px;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid var(--primary-color, #27ba9b);
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.2);
}

.avatar-badge {
  position: absolute;
  top: -8px;
  right: -8px;
  background: var(--warning-color, #faad14);
  color: white;
  font-size: 11px;
  font-weight: 600;
  padding: 3px 8px;
  border-radius: 10px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.avatar-actions {
  flex: 1;
}

.avatar-actions h3 {
  font-size: 18px;
  font-weight: 600;
  color: var(--text-primary, #333333);
  margin: 0 0 8px 0;
}

.avatar-actions p {
  font-size: 14px;
  color: var(--text-tertiary, #999999);
  margin: 0 0 15px 0;
}

.upload-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 10px 20px;
  background: var(--primary-light, rgba(39, 186, 155, 0.1));
  color: var(--primary-color, #27ba9b);
  border: 1px solid var(--primary-color, #27ba9b);
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
}

.upload-btn:hover:not(:disabled) {
  background: var(--primary-color, #27ba9b);
  color: white;
}

.upload-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.file-input {
  display: none;
}

.form-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 25px;
}

.form-group {
  margin-bottom: 0;
}

.form-label {
  display: block;
  font-size: 14px;
  font-weight: 600;
  color: var(--text-secondary, #666666);
  margin-bottom: 8px;
}

.input-with-icon {
  position: relative;
}

.form-input {
  width: 100%;
  padding: 12px 40px 12px 15px;
  font-size: 15px;
  color: var(--text-primary, #333333);
  background: var(--bg-secondary, #f8f9fa);
  border: 1px solid var(--border-color, #e0e0e0);
  border-radius: 8px;
  transition: all 0.3s;
}

.form-input:focus {
  outline: none;
  border-color: var(--primary-color, #27ba9b);
  box-shadow: 0 0 0 3px rgba(39, 186, 155, 0.1);
}

.input-icon {
  position: absolute;
  right: 15px;
  top: 50%;
  transform: translateY(-50%);
  color: var(--text-tertiary, #999999);
  font-size: 16px;
  pointer-events: none;
}

.radio-group {
  display: flex;
  gap: 25px;
  margin-top: 10px;
}

.radio-option {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
}

.radio-input {
  width: 18px;
  height: 18px;
  accent-color: var(--primary-color, #27ba9b);
  cursor: pointer;
}

.radio-label {
  font-size: 15px;
  color: var(--text-secondary, #666666);
  cursor: pointer;
}

.birthday-selectors {
  display: flex;
  align-items: center;
  gap: 10px;
}

.birthday-select {
  flex: 1;
  padding: 12px 15px;
  font-size: 15px;
  color: var(--text-primary, #333333);
  background: var(--bg-secondary, #f8f9fa);
  border: 1px solid var(--border-color, #e0e0e0);
  border-radius: 8px;
  transition: all 0.3s;
}

.birthday-select:focus {
  outline: none;
  border-color: var(--primary-color, #27ba9b);
}

.birthday-separator {
  font-size: 14px;
  color: var(--text-secondary, #666666);
  min-width: 20px;
  text-align: center;
}

.form-actions {
  display: flex;
  justify-content: flex-start;
  gap: 15px;
  margin-top: 40px;
  padding-top: 30px;
  border-top: 1px solid var(--border-color, #f0f0f0);
}

.primary-btn {
  padding: 14px 32px;
  background: var(--primary-color, #27ba9b);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  min-width: 140px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.primary-btn:hover:not(:disabled) {
  background: var(--primary-dark, #1e9e85);
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(39, 186, 155, 0.3);
}

.secondary-btn {
  padding: 14px 32px;
  background: var(--bg-secondary, #f8f9fa);
  color: var(--text-secondary, #666666);
  border: 1px solid var(--border-color, #e0e0e0);
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  min-width: 140px;
}

.secondary-btn:hover:not(:disabled) {
  background: var(--bg-third, #f0f0f0);
  transform: translateY(-2px);
}

.primary-btn:disabled,
.secondary-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

.loading-spinner {
  width: 16px;
  height: 16px;
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  border-top-color: white;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

@media (max-width: 992px) {
  .form-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .avatar-section {
    flex-direction: column;
    text-align: center;
    gap: 20px;
  }
  
  .form-actions {
    flex-direction: column;
  }
  
  .primary-btn,
  .secondary-btn {
    width: 100%;
  }
}

@media (max-width: 768px) {
  .page-title {
    font-size: 24px;
  }
  .my-info h3{
    display: none;
  }
  .form-section {
    padding: 20px;
  }
  
  .avatar-image {
    width: 80px;
    height: 80px;
  }
  
  .radio-group {
    flex-direction: column;
    gap: 15px;
  }
  
  .birthday-selectors {
    flex-wrap: wrap;
  }
  
  .birthday-select {
    min-width: calc(33.333% - 10px);
  }
}
</style>