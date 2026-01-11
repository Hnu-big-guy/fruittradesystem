<template>
  <Teleport to="body">
  <div class="modal-overlay" :class="{ active: show }" @click="handleModalClick">
    <div class="modal-content">
      <div class="modal-header">
        <div class="modal-title">营业执照上传认证</div>
        <button class="close-btn" @click="close">
          <i class="fas fa-times"></i>
        </button>
      </div>
      
      <div class="modal-body">
        <!-- 状态提示 -->
        <div v-if="showStatusTips" class="status-tips">
          <div class="tips-icon" :class="getTipsClass">
            <i :class="getTipsIcon"></i>
          </div>
          <div class="tips-content">
            <h4>{{ statusTips.title }}</h4>
            <p>{{ statusTips.message }}</p>
            <p v-if="statusTips.detail" class="tips-detail">{{ statusTips.detail }}</p>
          </div>
        </div>
        
        <!-- 拒绝原因 -->
        <div v-if="verifyData.licenseStatus === 3 && verifyData.rejectReason" class="reject-reason">
          <div class="reject-header">
            <i class="fas fa-exclamation-triangle"></i>
            <span>拒绝原因</span>
          </div>
          <div class="reject-content">
            {{ verifyData.rejectReason }}
          </div>
        </div>
        
        <!-- 上传区域 -->
        <div class="upload-section" v-if="canUpload">
          <!-- 上传说明 -->
          <div class="upload-guide">
            <h4><i class="fas fa-lightbulb"></i> 上传说明</h4>
            <ul>
              <li>请上传清晰、完整的营业执照照片</li>
              <li>图片大小不超过5MB，支持JPG、PNG格式</li>
              <li>确保营业执照信息清晰可见</li>
              <li>审核时间通常为1-3个工作日</li>
            </ul>
          </div>
          
          <!-- 图片上传 -->
          <div class="form-group">
            <label class="form-label">营业执照照片</label>
            <div class="license-upload">
              <!-- 图片预览 -->
              <div v-if="previewUrl" class="preview-container">
                <img :src="previewUrl" alt="营业执照预览" class="license-preview" />
                <div class="preview-overlay">
                  <button class="preview-btn view-btn" @click="viewLargeImage">
                    <i class="fas fa-search-plus"></i>
                  </button>
                  <button class="preview-btn remove-btn" @click="removeImage">
                    <i class="fas fa-trash"></i>
                  </button>
                </div>
              </div>
              
              <!-- 上传按钮 -->
              <div 
                v-else
                class="upload-area"
                :class="{ 'uploading': uploading }"
                @click="triggerFileInput"
                @dragover.prevent
                @drop="handleDrop"
              >
                <div v-if="uploading" class="upload-loading">
                  <i class="fas fa-spinner fa-spin"></i>
                  <span>上传中... {{ uploadProgress }}%</span>
                </div>
                <div v-else class="upload-content">
                  <div class="upload-icon">
                    <i class="fas fa-cloud-upload-alt"></i>
                  </div>
                  <div class="upload-text">
                    <p class="primary-text">点击上传或拖拽文件到此</p>
                    <p class="secondary-text">支持 JPG、PNG 格式，不超过 5MB</p>
                  </div>
                </div>
                <input
                  ref="fileInput"
                  type="file"
                  accept="image/jpeg,image/jpg,image/png"
                  @change="handleFileSelect"
                  style="display: none"
                />
              </div>
              
              <!-- 错误提示 -->
              <div v-if="uploadError" class="upload-error">
                <i class="fas fa-exclamation-circle"></i>
                <span>{{ uploadError }}</span>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 查看大图模态框 -->
        <div v-if="showLargeImage" class="large-image-modal">
          <div class="large-image-overlay" @click="closeLargeImage"></div>
          <div class="large-image-content">
            <button class="close-large-btn" @click="closeLargeImage">
              <i class="fas fa-times"></i>
            </button>
            <img :src="previewUrl" alt="营业执照大图" class="large-image" />
          </div>
        </div>
      </div>
      
      <div class="modal-footer">
        <button 
          class="modal-btn cancel-btn" 
          @click="close"
          :disabled="submitting"
          type="button"
        >
          取消
        </button>
        <button 
          v-if="canUpload"
          class="modal-btn confirm-btn" 
          @click="submit"
          :disabled="!canSubmit || submitting"
          type="button"
        >
          <template v-if="submitting">
            <i class="fas fa-spinner fa-spin"></i>
            提交中...
          </template>
          <template v-else>
            {{ verifyData.licenseStatus === 3 ? '重新提交' : '提交审核' }}
          </template>
        </button>
      </div>
    </div>
  </div>
  </Teleport>
</template>
<script setup>
import { ref, computed, watch, onMounted, onUnmounted } from 'vue'
import { ElMessage, ElLoading } from 'element-plus'
import { userApi } from '@/apis/user'
import { uploadImage, fileToBase64, validateImageFile, compressImage } from '@/utils/upload'

// 修改：正确定义 props
const props = defineProps({
  show: Boolean,
  verifyData: {
    type: Object,
    default: () => ({
      verified: false,
      licenseStatus: 0,
      rejectReason: null,
      userStatus: 2
    })
  }
})

const emit = defineEmits(['close', 'success'])

// 状态管理
const previewUrl = ref('')
const uploading = ref(false)
const uploadProgress = ref(0)
const uploadError = ref('')
const submitting = ref(false)
const showLargeImage = ref(false)

// 文件输入引用
const fileInput = ref(null)

// 修改：通过 props.verifyData 来访问数据
const showStatusTips = computed(() => {
  return !canUpload.value || props.verifyData.licenseStatus === 1
})

const statusTips = computed(() => {
  const { licenseStatus, rejectReason, userStatus } = props.verifyData
  
  switch (licenseStatus) {
    case 0: // 未提交
      return {
        title: '未认证',
        message: '您还未上传营业执照，请先完成认证以使用完整功能。',
        detail: '认证后您可以上传和销售商品。'
      }
    case 1: // 审核中
      return {
        title: '审核中',
        message: '您的营业执照正在审核中，请耐心等待。',
        detail: '审核时间通常为1-3个工作日。'
      }
    case 2: // 审核通过
      return {
        title: '已认证',
        message: '您的营业执照已通过审核，可以正常使用所有功能。'
      }
    case 3: // 审核拒绝
      return {
        title: '审核未通过',
        message: '您的营业执照审核未通过，请根据拒绝原因重新上传。',
        detail: rejectReason || '请重新上传清晰的营业执照照片。'
      }
    default:
      return {
        title: '未知状态',
        message: '认证状态异常，请联系客服。'
      }
  }
})

const getTipsClass = computed(() => {
  const { licenseStatus } = props.verifyData
  switch (licenseStatus) {
    case 0: return 'warning'
    case 1: return 'info'
    case 2: return 'success'
    case 3: return 'error'
    default: return 'warning'
  }
})

const getTipsIcon = computed(() => {
  const { licenseStatus } = props.verifyData
  switch (licenseStatus) {
    case 0: return 'fas fa-exclamation-circle'
    case 1: return 'fas fa-clock'
    case 2: return 'fas fa-check-circle'
    case 3: return 'fas fa-times-circle'
    default: return 'fas fa-question-circle'
  }
})

const canUpload = computed(() => {
  const { licenseStatus } = props.verifyData
  return licenseStatus === 0 || licenseStatus === 3 // 未提交或被拒绝时可以上传
})

const canSubmit = computed(() => {
  return previewUrl.value && !uploading.value && !uploadError.value
})

const uploadedUrls = computed(() => {
  return imagePreview.value
    .filter(item => item.uploaded && item.uploadUrl)
    .map(item => item.uploadUrl)
})

// 修改：监听 props.verifyData 的变化
watch(() => props.verifyData, (newValue) => {
  // 当 verifyData 变化时更新初始数据
  if (props.show) {
    initFormData()
  }
})

// 方法
const handleModalClick = (event) => {
  if (event.target.classList.contains('modal-overlay')) {
    close()
  }
}

const close = () => {
  if (!submitting.value) {
    resetForm()
    emit('close')
  }
}

const resetForm = () => {
  previewUrl.value = ''
  uploading.value = false
  uploadProgress.value = 0
  uploadError.value = ''
  showLargeImage.value = false
}

// 初始化表单数据
const initFormData = () => {
  // 如果已经在审核中，不需要重新初始化
  if (props.verifyData.licenseStatus === 1) {
    return
  }
  
  // 可以在这里设置一些初始值
  resetForm()
}


// 初始化
onMounted(() => {
  initFormData()
})

// 清理预览URL，防止内存泄漏
onUnmounted(() => {
  if (previewUrl.value && previewUrl.value.startsWith('blob:')) {
    URL.revokeObjectURL(previewUrl.value)
  }
})


const triggerFileInput = () => {
  if (uploading.value) return
  fileInput.value?.click()
}

const handleDrop = (event) => {
  event.preventDefault()
  if (uploading.value) return
  
  const files = event.dataTransfer.files
  if (files.length > 0) {
    handleFile(files[0])
  }
}

const handleFileSelect = (event) => {
  const files = event.target.files
  if (files.length > 0) {
    handleFile(files[0])
  }
  // 清空input，以便再次选择同一文件
  event.target.value = ''
}

const handleFile = async (file) => {
  // 验证文件
  const validation = validateImageFile(file)
  if (!validation.isValid) {
    ElMessage.warning(validation.message)
    return
  }
  
  // 验证是否为营业执照相关图片（可根据实际需求调整）
  if (!file.type.startsWith('image/')) {
    ElMessage.warning('请上传图片文件')
    return
  }
  
  // 创建预览URL
  previewUrl.value = URL.createObjectURL(file)
  uploadError.value = ''
  
  // 压缩图片（如果超过2MB）
  if (file.size > 2 * 1024 * 1024) {
    try {
      uploading.value = true
      uploadProgress.value = 30
      
      const compressedFile = await compressImage(file, 1600, 1200, 0.8)
      
      uploadProgress.value = 60
      
      // 更新预览
      URL.revokeObjectURL(previewUrl.value)
      previewUrl.value = URL.createObjectURL(compressedFile)
      
      uploading.value = false
      uploadProgress.value = 100
      
      // 延迟重置进度
      setTimeout(() => {
        uploadProgress.value = 0
      }, 500)
      
    } catch (error) {
      console.error('图片压缩失败:', error)
      uploading.value = false
      uploadProgress.value = 0
      ElMessage.warning('图片处理失败，使用原文件上传')
    }
  }
}

const removeImage = () => {
  if (previewUrl.value) {
    URL.revokeObjectURL(previewUrl.value)
    previewUrl.value = ''
  }
}

const viewLargeImage = () => {
  if (previewUrl.value) {
    showLargeImage.value = true
  }
}

const closeLargeImage = () => {
  showLargeImage.value = false
}

const submit = async () => {
  if (!previewUrl.value) {
    ElMessage.warning('请先上传营业执照照片')
    return
  }
  
  submitting.value = true
  const loading = ElLoading.service({
    lock: true,
    text: '正在提交营业执照...'
  })
  
  try {
    // 获取上传的文件
    const fileInput = document.createElement('input')
    fileInput.type = 'file'
    
    const response = await fetch(previewUrl.value)
    const blob = await response.blob()
    const file = new File([blob], 'license.jpg', { type: 'image/jpeg' })
    
    // 上传图片
    const uploadResult = await uploadImage(file)
    
    if (!uploadResult.success || !uploadResult.url) {
      throw new Error(uploadResult.message || '上传失败')
    }
    
    // 调用API提交审核
    const apiResponse = await userApi.updateLicense(uploadResult.url)
    
    if (apiResponse.code === 1) {
      ElMessage.success('营业执照已提交，请等待审核')
      emit('success')
      close()
    } else {
      throw new Error(apiResponse.message || '提交失败')
    }
    
  } catch (error) {
    console.error('提交营业执照失败:', error)
    ElMessage.error(error.message || '提交失败，请重试')
  } finally {
    submitting.value = false
    loading.close()
  }
}

// 清理预览URL，防止内存泄漏
watch(() => props.show, (newVal) => {
  if (!newVal) {
    resetForm()
  }
})
</script>

<style scoped>
/* 复用之前的模态框基础样式 */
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
  max-width: 600px;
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

/* 状态提示 */
.status-tips {
  display: flex;
  gap: 20px;
  padding: 20px;
  background: var(--bg-third);
  border-radius: 10px;
  margin-bottom: 25px;
  align-items: flex-start;
}

.tips-icon {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
  flex-shrink: 0;
}

.tips-icon.warning {
  background: rgba(230, 162, 60, 0.1);
  color: #e6a23c;
}

.tips-icon.info {
  background: rgba(94, 182, 156, 0.1);
  color: #5EB69C;
}

.tips-icon.success {
  background: rgba(82, 196, 26, 0.1);
  color: #52c41a;
}

.tips-icon.error {
  background: rgba(231, 76, 60, 0.1);
  color: #e74c3c;
}

.tips-content {
  flex: 1;
}

.tips-content h4 {
  margin: 0 0 10px 0;
  font-size: 1.1rem;
  color: var(--text-primary);
  font-weight: 600;
}

.tips-content p {
  margin: 5px 0;
  color: var(--text-secondary);
  font-size: 0.95rem;
  line-height: 1.5;
}

.tips-detail {
  color: var(--text-tertiary) !important;
  font-size: 0.9rem !important;
  font-style: italic;
}

/* 拒绝原因 */
.reject-reason {
  background: rgba(231, 76, 60, 0.05);
  border: 1px solid rgba(231, 76, 60, 0.2);
  border-radius: 8px;
  padding: 15px;
  margin-bottom: 25px;
}

.reject-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
  color: #e74c3c;
  font-weight: 600;
}

.reject-content {
  color: var(--text-primary);
  line-height: 1.5;
  padding-left: 26px;
}

/* 上传区域 */
.upload-section {
  margin-top: 20px;
}

.upload-guide {
  background: rgba(94, 182, 156, 0.05);
  border: 1px solid rgba(94, 182, 156, 0.2);
  border-radius: 8px;
  padding: 15px;
  margin-bottom: 25px;
}

.upload-guide h4 {
  margin: 0 0 10px 0;
  color: #5EB69C;
  font-size: 1rem;
  display: flex;
  align-items: center;
  gap: 8px;
}

.upload-guide ul {
  margin: 0;
  padding-left: 20px;
}

.upload-guide li {
  color: var(--text-secondary);
  font-size: 0.9rem;
  margin-bottom: 6px;
  line-height: 1.5;
}

.upload-guide li:last-child {
  margin-bottom: 0;
}

/* 上传区域样式 */
.license-upload {
  margin-top: 10px;
}

.upload-area {
  width: 100%;
  height: 200px;
  border: 2px dashed var(--bd-card);
  border-radius: 10px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  background: var(--bg-third);
}

.upload-area:hover:not(.uploading) {
  border-color: #5EB69C;
  background: rgba(94, 182, 156, 0.05);
}

.upload-area.uploading {
  cursor: not-allowed;
  opacity: 0.8;
}

.upload-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.upload-icon {
  font-size: 48px;
  color: #5EB69C;
}

.upload-text {
  text-align: center;
}

.primary-text {
  font-weight: 600;
  color: var(--text-primary);
  margin-bottom: 5px;
  font-size: 1.1rem;
}

.secondary-text {
  color: var(--text-secondary);
  font-size: 0.9rem;
}

.upload-loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.upload-loading i {
  font-size: 48px;
  color: #5EB69C;
}

.upload-loading span {
  color: var(--text-primary);
  font-weight: 500;
}

/* 图片预览 */
.preview-container {
  width: 100%;
  height: 300px;
  border-radius: 10px;
  overflow: hidden;
  position: relative;
  border: 1px solid var(--bd-card);
}

.license-preview {
  width: 100%;
  height: 100%;
  object-fit: contain;
  background: #f8f9fa;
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
  gap: 20px;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.preview-container:hover .preview-overlay {
  opacity: 1;
}

.preview-btn {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  border: none;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 18px;
}

.view-btn {
  background: rgba(94, 182, 156, 0.9);
  color: white;
}

.view-btn:hover {
  background: #5EB69C;
  transform: scale(1.1);
}

.remove-btn {
  background: rgba(231, 76, 60, 0.9);
  color: white;
}

.remove-btn:hover {
  background: #e74c3c;
  transform: scale(1.1);
}

/* 错误提示 */
.upload-error {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-top: 10px;
  padding: 10px 15px;
  background: rgba(231, 76, 60, 0.1);
  border: 1px solid rgba(231, 76, 60, 0.2);
  border-radius: 6px;
  color: #e74c3c;
}

/* 大图预览 */
.large-image-modal {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  z-index: 2000;
  display: flex;
  align-items: center;
  justify-content: center;
}

.large-image-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.8);
}

.large-image-content {
  position: relative;
  max-width: 90%;
  max-height: 90%;
  z-index: 2001;
}

.close-large-btn {
  position: absolute;
  top: -40px;
  right: 0;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  border: none;
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  transition: all 0.3s ease;
}

.close-large-btn:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: rotate(90deg);
}

.large-image {
  max-width: 100%;
  max-height: 80vh;
  object-fit: contain;
  background: #f8f9fa;
  border-radius: 8px;
}

/* 表单控件 */
.form-group {
  margin-bottom: 25px;
}

.form-label {
  display: block;
  font-weight: 600;
  margin-bottom: 10px;
  color: var(--text-primary);
  font-size: 1rem;
}

/* 按钮样式 */
.modal-btn {
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  border: none;
  min-width: 100px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
}

.confirm-btn {
  background: linear-gradient(135deg, #5EB69C 0%, #27ba9b 100%);
  color: white;
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.3);
}

.confirm-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(94, 182, 156, 0.4);
}

.cancel-btn {
  background: var(--bg-secondary);
  color: var(--text-primary);
  border: 1px solid var(--bd-card);
}

.cancel-btn:hover:not(:disabled) {
  background: var(--bg-card);
  transform: translateY(-2px);
}

.modal-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none !important;
  box-shadow: none !important;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .modal-content {
    width: 95%;
    max-height: 95vh;
  }
  
  .status-tips {
    flex-direction: column;
    text-align: center;
    align-items: center;
  }
  
  .preview-container {
    height: 250px;
  }
  
  .upload-area {
    height: 150px;
  }
  
  .modal-footer {
    flex-direction: column;
  }
  
  .modal-btn {
    width: 100%;
    justify-content: center;
  }
}

/* 滚动条样式 */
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
</style>