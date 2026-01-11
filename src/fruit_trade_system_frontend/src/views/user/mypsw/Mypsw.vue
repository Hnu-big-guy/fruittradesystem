<template>
  <div class="my-password">
    <h3>修改密码</h3>
    
    <form class="password-form" @submit.prevent="handleSubmit">
      <!-- 原密码 -->
      <div class="form-item">
        <div class="item">
          <span class="label">原密码：</span>
          <input 
            :type="showOldPassword ? 'text' : 'password'" 
            placeholder="请输入原密码"
            v-model="form.oldPassword"
            required
          >
          <span class="iconfont icon-eye" @click="togglePasswordVisibility('old')"></span>
        </div>
      </div>

      <!-- 新密码 -->
      <div class="form-item">
        <div class="item">
          <span class="label">新密码：</span>
          <input 
            :type="showNewPassword ? 'text' : 'password'" 
            placeholder="请输入新密码"
            v-model="form.newPassword"
            required
          >
          <span class="iconfont icon-eye" @click="togglePasswordVisibility('new')"></span>
        </div>
        <div class="password-strength" :class="passwordStrengthClass">
          {{ passwordStrengthText }}
        </div>
      </div>

      <!-- 确认密码 -->
      <div class="form-item">
        <div class="item">
          <span class="label">确认密码：</span>
          <input 
            :type="showConfirmPassword ? 'text' : 'password'" 
            placeholder="请再次输入新密码"
            v-model="form.confirmPassword"
            required
          >
          <span class="iconfont icon-eye" @click="togglePasswordVisibility('confirm')"></span>
        </div>
        <div class="password-match" :class="{ error: !passwordsMatch && form.confirmPassword }">
          {{ passwordMatchText }}
        </div>
      </div>

      <!-- 密码要求提示 -->
      <div class="password-requirements">
        <h4>密码要求：</h4>
        <ul>
          <li :class="{ met: form.newPassword.length >= 6 }">至少6个字符</li>
          <li :class="{ met: hasUpperCase && hasLowerCase }">包含大小写字母</li>
          <li :class="{ met: hasNumber }">包含数字</li>
          <li :class="{ met: hasSpecialChar }">包含特殊字符 (!@#$%^&*)</li>
        </ul>
      </div>

      <button type="submit" class="submit-btn" :disabled="!isFormValid">
        确认修改
      </button>
    </form>
  </div>
</template>

<script setup>
import { ref, reactive, computed, watch } from 'vue'
import { ElMessage } from 'element-plus'
import { userApi } from '@/apis/user'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/authStore'

const authStore = useAuthStore()
const router = useRouter()
// 表单数据
const form = reactive({
  oldPassword: '',
  newPassword: '',
  confirmPassword: ''
})

// 显示/隐藏密码
const showOldPassword = ref(false)
const showNewPassword = ref(false)
const showConfirmPassword = ref(false)

// 操作状态
const showSuccess = ref(false)

// 切换密码显示/隐藏
const togglePasswordVisibility = (type) => {
  switch (type) {
    case 'old':
      showOldPassword.value = !showOldPassword.value
      break
    case 'new':
      showNewPassword.value = !showNewPassword.value
      break
    case 'confirm':
      showConfirmPassword.value = !showConfirmPassword.value
      break
  }
}

// 密码强度计算
const passwordStrength = computed(() => {
  if (!form.newPassword) return 0
  
  let strength = 0
  // 长度检查
  if (form.newPassword.length >= 6) strength += 1
  // 大小写检查
  if (hasUpperCase.value && hasLowerCase.value) strength += 1
  // 数字检查
  if (hasNumber.value) strength += 1
  // 特殊字符检查
  if (hasSpecialChar.value) strength += 1
  
  return strength
})

// 密码强度文本和样式
const passwordStrengthText = computed(() => {
  if (!form.newPassword) return '请输入密码'
  
  switch (passwordStrength.value) {
    case 0:
    case 1:
      return '密码强度：弱'
    case 2:
    case 3:
      return '密码强度：中'
    case 4:
      return '密码强度：强'
    default:
      return '密码强度：未知'
  }
})

const passwordStrengthClass = computed(() => {
  if (!form.newPassword) return ''
  
  switch (passwordStrength.value) {
    case 0:
    case 1:
      return 'strength-weak'
    case 2:
    case 3:
      return 'strength-medium'
    case 4:
      return 'strength-strong'
    default:
      return ''
  }
})

// 密码规则检查
const hasUpperCase = computed(() => /[A-Z]/.test(form.newPassword))
const hasLowerCase = computed(() => /[a-z]/.test(form.newPassword))
const hasNumber = computed(() => /[0-9]/.test(form.newPassword))
const hasSpecialChar = computed(() => /[!@#$%^&*]/.test(form.newPassword))

// 密码匹配检查
const passwordsMatch = computed(() => form.newPassword === form.confirmPassword)
const passwordMatchText = computed(() => {
  if (!form.confirmPassword) return ''
  return passwordsMatch.value ? '密码匹配' : '密码不匹配'
})

// 表单验证
const isFormValid = computed(() => {
  return (
    form.oldPassword &&
    form.newPassword &&
    form.confirmPassword &&
    passwordsMatch.value &&
    passwordStrength.value >= 2 && // 至少中等强度
    form.oldPassword !== form.newPassword // 新旧密码不能相同
  )
})

// 处理表单提交
const handleSubmit = async () => {
  if (!isFormValid.value) return
  
  try {
    // 这里可以调用修改密码的API
    console.log('提交修改密码:', {
      oldPassword: form.oldPassword,
      newPassword: form.newPassword
    })
    const response = await userApi.updatePassword(form)
    if(response.code===1){
      ElMessage.success('修改密码成功！请重新登录')
      authStore.clearUser()
      router.push('/login')
    }else {
      ElMessage.error(response.data || '修改密码失败')
    }
    
  } catch (error) {
    ElMessage.error(error || '修改密码失败')
  }
}

// 重置表单
const resetForm = () => {
  form.oldPassword = ''
  form.newPassword = ''
  form.confirmPassword = ''
  showOldPassword.value = false
  showNewPassword.value = false
  showConfirmPassword.value = false
}
</script>

<style scoped>
.my-password {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
  /* box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05); */
  /* padding: 25px; */
}

.my-password h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}

.password-form {
  max-width: 600px;
}

/* 表单项样式 */
.form-item {
  margin-bottom: 25px;
}

.item {
  display: flex;
  align-items: center;
  padding: 15px 20px;
  background: var(--bg-third);
  border-radius: 8px;
  transition: all 0.3s;
  position: relative;
}

.item:hover {
  background: var(--green-hover);
}

.label {
  flex: 0 0 80px;
  font-size: 15px;
  color: var(--text-primary);
  font-weight: 500;
}

.item input {
  flex: 1;
  border: none;
  background: transparent;
  padding: 8px 12px;
  font-size: 15px;
  color: var(--text-primary);
  outline: none;
  border-bottom: 1px solid transparent;
  transition: border-color 0.3s;
}

.item input:focus {
  border-bottom: 1px solid #27ba9b;
}

.item .iconfont {
  color: #999;
  font-size: 16px;
  margin-left: 10px;
  cursor: pointer;
  transition: color 0.3s;
}

.item .iconfont:hover {
  color: #27ba9b;
}

/* 密码强度指示器 */
.password-strength {
  font-size: 13px;
  margin-top: 8px;
  padding: 4px 8px;
  border-radius: 4px;
  display: inline-block;
}

.strength-weak {
  background: #ffe6e6;
  color: #d63031;
}

.strength-medium {
  background: #fff9e6;
  color: #f39c12;
}

.strength-strong {
  background: #e6f7e6;
  color: #27ae60;
}

/* 密码匹配指示器 */
.password-match {
  font-size: 13px;
  margin-top: 8px;
  padding: 4px 8px;
  border-radius: 4px;
  display: inline-block;
  background: #e6f7e6;
  color: #27ae60;
}

.password-match.error {
  background: #ffe6e6;
  color: #d63031;
}

/* 密码要求样式 */
.password-requirements {
  background: var(--bg-third);
  padding: 20px;
  border-radius: 8px;
  margin-bottom: 25px;
}

.password-requirements h4 {
  font-size: 16px;
  color: var(--text-primary);
  margin-bottom: 12px;
}

.password-requirements ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.password-requirements li {
  font-size: 14px;
  color: #999;
  margin-bottom: 8px;
  position: relative;
  padding-left: 20px;
  transition: color 0.3s;
}

.password-requirements li:before {
  content: '●';
  position: absolute;
  left: 0;
  color: #ddd;
}

.password-requirements li.met {
  color: #27ba9b;
}

.password-requirements li.met:before {
  color: #27ba9b;
}

/* 提交按钮 */
.submit-btn {
  display: block;
  width: 100%;
  max-width: 200px;
  margin: 30px auto 0;
  padding: 12px 20px;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
}

.submit-btn:hover:not(:disabled) {
  background: #1e9e85;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
}

.submit-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 成功消息 */
.success-message {
  text-align: center;
  padding: 30px 20px;
  background: #e6f7e6;
  border-radius: 8px;
  margin-top: 20px;
  animation: fadeIn 0.5s ease;
}

.success-message .iconfont {
  font-size: 48px;
  color: #27ae60;
  margin-bottom: 15px;
  display: block;
}

.success-message p {
  font-size: 16px;
  color: #27ae60;
  font-weight: 500;
  margin: 0;
}

/* 动画效果 */
@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* 响应式设计 */
@media (max-width: 768px) {
  .my-password {
    padding: 15px;
  }
  .my-password h3{
    display: none;
  }
  .item {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .label {
    flex: none;
    margin-bottom: 10px;
  }
  
  .item input {
    width: 100%;
  }
  
  .submit-btn {
    max-width: none;
    margin-bottom: 50px;
  }
}
</style>