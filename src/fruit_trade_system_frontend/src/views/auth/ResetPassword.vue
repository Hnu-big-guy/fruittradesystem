<template>
  <div class="reset-password-container">
    <!-- 流动光球背景（复用登录页的效果） -->
    <div class="floating-balls">
      <div v-for="n in 15" :key="n" :class="`ball ball-${n}`"></div>
    </div>
    
    <GoWelcome />
    <div class="reset-password-wrapper">
      <div class="reset-password-card">
        <!-- 左侧图片区域 -->
        <div class="image-section">
          <div class="image-overlay">
            <h2>找回密码</h2>
            <p>通过手机号验证，快速重置您的账户密码</p>
            <div class="security-tips">
              <div class="tip-item">
                <span class="iconfont icon-shield"></span>
                <span>短信验证码安全验证</span>
              </div>
              <div class="tip-item">
                <span class="iconfont icon-lock"></span>
                <span>新密码即时生效</span>
              </div>
              <div class="tip-item">
                <span class="iconfont icon-check-circle"></span>
                <span>重置成功后可立即登录</span>
              </div>
            </div>
          </div>
        </div>

        <!-- 右侧表单区域 -->
        <div class="form-section">
          <!-- Logo和标题 -->
          <div class="logo-section">
            <h1>水果驿站</h1>
            <p class="subtitle">找回密码</p>
          </div>

          <!-- 重置密码表单 -->
          <div class="reset-form-wrapper">
            <form @submit.prevent="handleResetPassword" class="reset-form">
              <!-- 手机号输入 -->
              <div class="form-group">
                <label for="phone">
                  <span class="iconfont icon-phone"></span>
                  手机号码
                </label>
                <input
                  id="phone"
                  v-model="formData.phone"
                  type="tel"
                  placeholder="请输入注册时使用的手机号"
                  required
                  class="form-input"
                  maxlength="11"
                  :class="{ 'input-error': fieldErrors.phone }"
                />
                <p v-if="fieldErrors.phone" class="error-text">{{ fieldErrors.phone }}</p>
              </div>

              <!-- 验证码 -->
              <div class="form-group">
                <label for="code">
                  <span class="iconfont icon-message"></span>
                  短信验证码
                </label>
                <div class="code-wrapper">
                  <input
                    id="code"
                    v-model="formData.code"
                    type="text"
                    placeholder="请输入6位验证码"
                    required
                    maxlength="6"
                    class="form-input"
                    :class="{ 'input-error': fieldErrors.code }"
                  />
                  <button
                    type="button"
                    class="send-code-btn"
                    :disabled="countdown > 0 || !isPhoneValid || sendingCode"
                    @click="handleSendCode"
                  >
                    <span v-if="sendingCode" class="loading-spinner small"></span>
                    <span v-else>{{ countdown > 0 ? `${countdown}秒后重试` : '获取验证码' }}</span>
                  </button>
                </div>
                <p v-if="countdown > 0" class="code-hint">
                  验证码已发送至 {{ formData.phone }}
                </p>
                <p v-if="fieldErrors.code" class="error-text">{{ fieldErrors.code }}</p>
              </div>

              <!-- 新密码 -->
              <div class="form-group">
                <label for="newPassword">
                  <span class="iconfont icon-lock"></span>
                  新密码
                </label>
                <div class="password-wrapper">
                  <input
                    id="newPassword"
                    v-model="formData.newPassword"
                    :type="passwordVisible.newPassword ? 'text' : 'password'"
                    placeholder="请输入新密码（6-20位字母和数字组合）"
                    required
                    class="form-input"
                    :class="{ 'input-error': fieldErrors.newPassword }"
                  />
                  <button 
                    type="button" 
                    class="password-toggle"
                    @click="togglePasswordVisibility('newPassword')"
                  >
                    <span class="iconfont" :class="passwordVisible.newPassword ? 'icon-eye-open' : 'icon-eye-close'"></span>
                  </button>
                </div>
                <p v-if="!fieldErrors.newPassword" class="password-hint">
                  必须包含字母和数字，长度6-20位
                </p>
                <p v-if="fieldErrors.newPassword" class="error-text">{{ fieldErrors.newPassword }}</p>
              </div>

              <!-- 确认新密码 -->
              <div class="form-group">
                <label for="confirmPassword">
                  <span class="iconfont icon-lock"></span>
                  确认新密码
                </label>
                <div class="password-wrapper">
                  <input
                    id="confirmPassword"
                    v-model="formData.confirmPassword"
                    :type="passwordVisible.confirmPassword ? 'text' : 'password'"
                    placeholder="请再次输入新密码"
                    required
                    class="form-input"
                    :class="{ 'input-error': fieldErrors.confirmPassword || (!passwordsMatch && formData.confirmPassword) }"
                  />
                  <button 
                    type="button" 
                    class="password-toggle"
                    @click="togglePasswordVisibility('confirmPassword')"
                  >
                    <span class="iconfont" :class="passwordVisible.confirmPassword ? 'icon-eye-open' : 'icon-eye-close'"></span>
                  </button>
                </div>
                <p v-if="!passwordsMatch && formData.confirmPassword && !fieldErrors.confirmPassword" class="error-text">
                  两次输入的密码不一致
                </p>
                <p v-if="fieldErrors.confirmPassword" class="error-text">{{ fieldErrors.confirmPassword }}</p>
              </div>

              <!-- 密码强度指示器 -->
              <div class="password-strength" v-if="formData.newPassword && !fieldErrors.newPassword">
                <div class="strength-label">密码强度：</div>
                <div class="strength-bar">
                  <div 
                    class="strength-segment" 
                    :class="{
                      weak: passwordStrength === 1,
                      medium: passwordStrength === 2,
                      strong: passwordStrength >= 3
                    }"
                  ></div>
                  <div 
                    class="strength-segment" 
                    :class="{
                      medium: passwordStrength === 2,
                      strong: passwordStrength >= 3
                    }"
                  ></div>
                  <div 
                    class="strength-segment" 
                    :class="{
                      strong: passwordStrength >= 3
                    }"
                  ></div>
                </div>
                <span class="strength-text" :class="{
                  'strength-weak': passwordStrength === 1,
                  'strength-medium': passwordStrength === 2,
                  'strength-strong': passwordStrength >= 3
                }">
                  {{ passwordStrengthText }}
                </span>
              </div>

              <!-- 提交按钮 -->
              <button 
                type="submit" 
                class="reset-btn" 
                :disabled="loading || !isFormValid"
              >
                <span v-if="loading" class="loading-spinner"></span>
                <span>{{ loading ? '重置中...' : '重置密码' }}</span>
              </button>
            </form>

            <!-- 返回登录链接 -->
            <div class="back-to-login">
              <router-link to="/login" class="back-link">
                <span class="iconfont icon-arrow-left"></span>
                返回登录
              </router-link>
            </div>
          </div>

          <!-- 成功重置提示 -->
          <div v-if="resetSuccess" class="success-message">
            <div class="success-icon">
              <span class="iconfont icon-check-circle"></span>
            </div>
            <h3>密码重置成功！</h3>
            <p>您的密码已成功重置，请使用新密码登录</p>
            <router-link to="/login" class="login-link">
              立即登录
            </router-link>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { authApi } from '@/apis/auth'
import GoWelcome from '@/components/common/GoWelcome.vue'
import { useAuthStore } from '@/stores/authStore'

const authStore = useAuthStore()
const router = useRouter()

// 表单数据
const formData = reactive({
  phone: '',
  code: '',
  newPassword: '',
  confirmPassword: ''
})

// 字段错误信息
const fieldErrors = reactive({
  phone: '',
  code: '',
  newPassword: '',
  confirmPassword: ''
})

// 状态管理
const loading = ref(false)
const sendingCode = ref(false)
const countdown = ref(0)
const resetSuccess = ref(false)
const passwordVisible = reactive({
  newPassword: false,
  confirmPassword: false
})

// 计算属性
const isPhoneValid = computed(() => {
  return /^1[3-9]\d{9}$/.test(formData.phone)
})

const passwordsMatch = computed(() => {
  return formData.newPassword === formData.confirmPassword
})

const isPasswordValid = computed(() => {
  // 密码必须包含字母和数字，长度6-20位
  const passwordRegex = /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,20}$/
  return passwordRegex.test(formData.newPassword)
})

const isFormValid = computed(() => {
  return isPhoneValid.value && 
         formData.code.length === 6 && 
         isPasswordValid.value && 
         passwordsMatch.value
})

// 密码强度评估
const passwordStrength = computed(() => {
  if (!formData.newPassword) return 0
  
  let strength = 0
  
  // 长度评分
  if (formData.newPassword.length >= 8) strength++
  
  // 包含字母和数字
  if (/[A-Za-z]/.test(formData.newPassword) && /\d/.test(formData.newPassword)) {
    strength++
  }
  
  // 包含特殊字符
  if (/[!@#$%^&*(),.?":{}|<>]/.test(formData.newPassword)) {
    strength++
  }
  
  // 包含大小写混合
  if (/[a-z]/.test(formData.newPassword) && /[A-Z]/.test(formData.newPassword)) {
    strength++
  }
  
  return Math.min(strength, 3)
})

const passwordStrengthText = computed(() => {
  switch (passwordStrength.value) {
    case 1:
      return '弱'
    case 2:
      return '中等'
    case 3:
      return '强'
    default:
      return '请设置密码'
  }
})

// 清空所有错误信息
const clearFieldErrors = () => {
  fieldErrors.phone = ''
  fieldErrors.code = ''
  fieldErrors.newPassword = ''
  fieldErrors.confirmPassword = ''
}

// 发送验证码
const handleSendCode = async () => {
  if (!isPhoneValid.value) {
    fieldErrors.phone = '请输入有效的手机号码'
    return
  }

  sendingCode.value = true
  clearFieldErrors()
  
  try {
    await authApi.sendSmsCode(formData.phone)
    
    // 开始倒计时
    countdown.value = 60
    const timer = setInterval(() => {
      countdown.value--
      if (countdown.value <= 0) {
        clearInterval(timer)
      }
    }, 1000)
    
  } catch (error: any) {
    const msg = error.response?.data?.msg || '验证码发送失败，请稍后重试'
    fieldErrors.phone = msg
  } finally {
    sendingCode.value = false
  }
}

// 前端表单验证
const validateForm = () => {
  clearFieldErrors()
  let isValid = true

  // 验证手机号
  if (!formData.phone) {
    fieldErrors.phone = '请输入手机号'
    isValid = false
  } else if (!isPhoneValid.value) {
    fieldErrors.phone = '请输入有效的手机号码'
    isValid = false
  }

  // 验证验证码
  if (!formData.code) {
    fieldErrors.code = '请输入验证码'
    isValid = false
  } else if (formData.code.length !== 6) {
    fieldErrors.code = '验证码必须是6位数字'
    isValid = false
  }

  // 验证新密码
  if (!formData.newPassword) {
    fieldErrors.newPassword = '请输入新密码'
    isValid = false
  } else if (!isPasswordValid.value) {
    fieldErrors.newPassword = '密码必须包含字母和数字，长度6-20位'
    isValid = false
  }

  // 验证确认密码
  if (!formData.confirmPassword) {
    fieldErrors.confirmPassword = '请确认新密码'
    isValid = false
  } else if (!passwordsMatch.value) {
    fieldErrors.confirmPassword = '两次输入的密码不一致'
    isValid = false
  }

  return isValid
}

// 重置密码
const handleResetPassword = async () => {
  // 前端验证
  if (!validateForm()) {
    return
  }

  loading.value = true
  clearFieldErrors()
  
  try {
    const resetData = {
      phone: formData.phone,
      code: formData.code,
      newPassword: formData.newPassword,
      confirmPassword: formData.confirmPassword
    }

    const response = await authApi.resetPassword(resetData)
    
    if (response.code === 1) {
      resetSuccess.value = true
      authStore.clearUser()
      router.push('login')
    } else {
      // 根据后端返回的错误信息设置对应的字段错误
      const errorMsg = response.msg || '重置密码失败'
      
      // 根据错误信息判断是哪个字段的问题
      if (errorMsg.includes('手机号') || errorMsg.includes('手机')) {
        fieldErrors.phone = errorMsg
      } else if (errorMsg.includes('验证码')) {
        fieldErrors.code = errorMsg
      } else if (errorMsg.includes('密码')) {
        fieldErrors.newPassword = errorMsg
      } else {
        // 通用错误，显示在顶部
        alert(errorMsg)
      }
    }
  } catch (error: any) {
    const msg = error.response?.data?.msg || '重置密码失败，请稍后重试'
    alert(`重置失败: ${msg}`)
  } finally {
    loading.value = false
  }
}

// 切换密码可见性
const togglePasswordVisibility = (field: 'newPassword' | 'confirmPassword') => {
  passwordVisible[field] = !passwordVisible[field]
}

// 组件挂载时检查路由参数
onMounted(() => {
  // 如果有传入的手机号参数，自动填充
  const routePhone = router.currentRoute.value.query.phone as string
  if (routePhone) {
    formData.phone = routePhone
  }
})
</script>

<style scoped>
  @import '@/assets/css/bgball.css';
.reset-password-container {
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: linear-gradient(135deg, #faf8f5 0%, #c3e2d7 100%);
  padding: 20px;
  position: relative;
  overflow: hidden;
}

.reset-password-wrapper {
  width: 100%;
  max-width: 900px;
  z-index: 1;
  position: relative;
}

.reset-password-card {
  display: flex;
  background: white;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  animation: fadeIn 0.6s ease-out;
  min-height: 600px;
  position: relative;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 左侧图片区域 */
.image-section {
  flex: 1;
  background: linear-gradient(rgba(0, 0, 0, 0.2), rgba(0, 0, 0, 0.2)),
              url("https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/99567931-82c4-456c-926e-c49eb7bc3266.jpg") center/cover no-repeat;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px;
}

.image-overlay {
  color: white;
  text-align: center;
  max-width: 80%;
}

.image-overlay h2 {
  font-size: 32px;
  font-weight: 600;
  margin-bottom: 20px;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.image-overlay p {
  font-size: 16px;
  line-height: 1.6;
  margin-bottom: 30px;
  opacity: 0.9;
}

.security-tips {
  margin-top: 40px;
  text-align: left;
}

.tip-item {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 15px;
  font-size: 14px;
  opacity: 0.9;
}

.tip-item .iconfont {
  font-size: 18px;
  color: #4CAF50;
}

/* 右侧表单区域 */
.form-section {
  flex: 1;
  padding: 40px 50px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

/* Logo区域 */
.logo-section {
  text-align: center;
  margin-bottom: 30px;
}

.subtitle {
  font-size: 16px;
  color: #666;
  font-weight: 400;
  margin-bottom: 10px;
}

/* 重置表单区域 */
.reset-form-wrapper {
  width: 100%;
}

.reset-form {
  margin-bottom: 20px;
}

.form-group {
  margin-bottom: 24px;
}

.form-group label {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #555;
  font-size: 14px;
  margin-bottom: 8px;
  font-weight: 500;
}

.form-group label .iconfont {
  color: #4CAF50;
  font-size: 16px;
}

.form-input {
  width: 100%;
  padding: 14px 16px;
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  font-size: 15px;
  transition: all 0.3s ease;
  background: #f8f9fa;
}

.form-input:focus {
  outline: none;
  border-color: #4CAF50;
  background: white;
  box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
}

.form-input.input-error {
  border-color: #f44336;
  background: #fffafa;
}

.form-input.input-error:focus {
  border-color: #f44336;
  box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.1);
}

.code-wrapper {
  display: flex;
  gap: 10px;
}

.code-wrapper .form-input {
  flex: 1;
}

.send-code-btn {
  padding: 0 20px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
  white-space: nowrap;
  display: flex;
  align-items: center;
  justify-content: center;
  min-width: 120px;
}

.send-code-btn:hover:not(:disabled) {
  opacity: 0.9;
  transform: translateY(-1px);
}

.send-code-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
}

.code-hint {
  font-size: 12px;
  color: #4CAF50;
  margin-top: 5px;
}

.password-wrapper {
  position: relative;
}

.password-toggle {
  position: absolute;
  right: 12px;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #777;
  cursor: pointer;
  padding: 4px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.password-toggle:hover {
  color: #4CAF50;
}

.password-hint {
  font-size: 12px;
  color: #666;
  margin-top: 5px;
}

.error-text {
  font-size: 12px;
  color: #f44336;
  margin-top: 5px;
}

/* 密码强度指示器 */
.password-strength {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 24px;
  padding: 12px;
  background: #f8f9fa;
  border-radius: 8px;
}

.strength-label {
  font-size: 14px;
  color: #666;
  white-space: nowrap;
}

.strength-bar {
  display: flex;
  gap: 4px;
  flex: 1;
}

.strength-segment {
  flex: 1;
  height: 6px;
  background: #e0e0e0;
  border-radius: 3px;
  transition: all 0.3s ease;
}

.strength-segment.weak {
  background: #f44336;
}

.strength-segment.medium {
  background: #ff9800;
}

.strength-segment.strong {
  background: #4CAF50;
}

.strength-text {
  font-size: 14px;
  font-weight: 500;
  min-width: 40px;
}

.strength-text:not(:empty)::after {
  content: '';
  display: inline-block;
  margin-left: 5px;
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: currentColor;
}

.strength-weak {
  color: #f44336;
}

.strength-medium {
  color: #ff9800;
}

.strength-strong {
  color: #4CAF50;
}

/* 重置按钮 */
.reset-btn {
  width: 100%;
  padding: 16px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white;
  border: none;
  border-radius: 10px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
}

.reset-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
}

.reset-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none !important;
}

.loading-spinner {
  width: 18px;
  height: 18px;
  border: 2px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  border-top-color: white;
  animation: spin 0.8s linear infinite;
}

.loading-spinner.small {
  width: 16px;
  height: 16px;
  border-width: 2px;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* 返回登录链接 */
.back-to-login {
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid #eee;
  margin-top: 20px;
}

.back-link {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  color: #4CAF50;
  text-decoration: none;
  font-size: 14px;
  transition: color 0.3s ease;
}

.back-link:hover {
  color: #45a049;
  text-decoration: underline;
}

/* 成功重置提示 */
.success-message {
  text-align: center;
  padding: 40px 20px;
  animation: fadeIn 0.5s ease-out;
}

.success-icon {
  font-size: 64px;
  color: #4CAF50;
  margin-bottom: 20px;
}

.success-message h3 {
  font-size: 24px;
  color: #333;
  margin-bottom: 10px;
}

.success-message p {
  color: #666;
  margin-bottom: 30px;
}

.login-link {
  display: inline-block;
  padding: 12px 32px;
  background: linear-gradient(135deg, #5eb69c 0%, #34AD54 100%);
  color: white;
  text-decoration: none;
  border-radius: 10px;
  font-weight: 600;
  transition: all 0.3s ease;
}

.login-link:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .reset-password-card {
    flex-direction: column;
    min-height: auto;
  }
  
  .image-section {
    display: none;
  }
  
  .form-section {
    padding: 30px 25px;
  }
  
  .reset-password-wrapper {
    max-width: 100%;
  }
  
  .floating-balls {
    display: none;
  }
  
  .code-wrapper {
    flex-direction: column;
  }
  
  .send-code-btn {
    padding: 12px;
    min-width: auto;
  }
}

@media (min-width: 769px) and (max-width: 1024px) {
  .reset-password-wrapper {
    max-width: 800px;
  }
  
  .form-section {
    padding: 40px 30px;
  }
  
  .image-overlay h2 {
    font-size: 28px;
  }
  
  .image-overlay p {
    font-size: 14px;
  }
}
</style>