<template>
  <div class="sell-universe">
    <!-- 宇宙背景 -->
    <div class="cosmic-bg">
      <span v-for="i in 20" :key="i" class="star" />
    </div>

    <!-- 标题区 -->
    <header class="hero">
      <h1 class="glow">🚀 水果上架中心</h1>
      <p>将你的优质水果，发射到宇宙级市场</p>
    </header>

    <!-- 主体 -->
    <el-card class="glass-card" shadow="never">
      <el-form :model="formData" label-position="top" class="form" @submit.prevent="submitForm">
        <!-- 基础信息 -->
        <section class="panel">
          <h2>🌌 基础信息</h2>
          <el-row :gutter="24">
            <el-col :xs="24" :md="12">
              <el-form-item label="水果名称" required>
                <el-input 
                  v-model="formData.fruitName" 
                  placeholder="例如：阿尔法星系苹果" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="12">
              <el-form-item label="水果副标题" required>
                <el-input 
                  v-model="formData.subtitle" 
                  placeholder="例如：果园严选苹果" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="12">
              <el-form-item label="存储方式" required>
                <el-input 
                  v-model="formData.storageMethod" 
                  placeholder="例如：冷冻/常温" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="12">
              <el-form-item label="销售单位" required>
                <el-select v-model="formData.unit" placeholder="请选择单位" class="w-full">
                  <el-option label="斤" value="斤" />
                  <el-option label="公斤" value="公斤" />
                  <el-option label="个" value="个" />
                  <el-option label="箱" value="箱" />
                  <el-option label="盒" value="盒" />
                  <el-option label="袋" value="袋" />
                </el-select>
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="12">
              <el-form-item label="产地" required>
                <el-select v-model="formData.originPlace" placeholder="请选择产地" class="w-full">
                  <el-option label="国内" value="国内" />
                  <el-option label="进口" value="进口" />
                </el-select>
              </el-form-item>
            </el-col>
          </el-row>
        </section>

        <!-- 价格库存 -->
        <section class="panel floating">
          <h2>💫 价格 & 库存</h2>
          <el-row :gutter="24">
            <el-col :xs="24" :md="8">
              <el-form-item label="售价 (¥)" required>
                <el-input-number 
                  v-model="formData.price" 
                  :min="0" 
                  :precision="2"
                  :step="0.01"
                  placeholder="例如：10.50" 
                  class="w-full" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="8">
              <el-form-item label="库存数量" required>
                <el-input-number 
                  v-model="formData.stock" 
                  :min="0" 
                  placeholder="例如：100" 
                  class="w-full" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="8">
              <el-form-item label="重量 (千克)" required>
                <el-input-number 
                  v-model="formData.weight" 
                  :min="0" 
                  :step="0.1"
                  placeholder="例如：1.0" 
                  class="w-full" 
                />
              </el-form-item>
            </el-col>
            <el-col :xs="24" :md="8">
              <el-form-item label="保质期 (天)" required>
                <el-input-number 
                  v-model="formData.shelfLife" 
                  :min="0" 
                  :step="1"
                  placeholder="例如：1.0" 
                  class="w-full" 
                />
              </el-form-item>
            </el-col>
          </el-row>
        </section>

        <!-- 描述 -->
        <section class="panel">
          <h2>🪐 水果描述</h2>
          <el-form-item required>
            <el-input
              v-model="formData.fruitDescription"
              type="textarea"
              :rows="4"
              placeholder="描述你的星际级商品…"
            />
          </el-form-item>
        </section>
        <section class="panel">
          <h2>营养信息</h2>
          <el-form-item required>
            <el-input
              v-model="formData.nutritionInfo"
              type="textarea"
              :rows="4"
              placeholder="如：富含维生素C"
            />
          </el-form-item>
        </section>

        <!-- 图片上传 -->
        <section class="panel neon">
          <h2>📸 水果影像</h2>
          <div class="upload-section">
            <!-- 拖拽上传区域 -->
            <div 
              class="upload-area" 
              @click="triggerFileInput"
              @drop.prevent="handleDrop"
              @dragover.prevent
            >
              <div class="upload-inner">
                <el-icon size="48" color="#38bdf8"><Upload /></el-icon>
                <p class="upload-text">点击或拖拽图片到这里</p>
                <p class="upload-hint">支持 JPG、PNG 格式，最多5张图片</p>
              </div>
              <input 
                type="file" 
                ref="fileInput"
                accept="image/*" 
                multiple 
                style="display: none;"
                @change="handleFileSelect"
              />
            </div>
            
            <!-- 图片预览 -->
            <div class="image-preview">
              <div 
                v-for="(image, index) in uploadedImages" 
                :key="index"
                class="preview-item"
                :class="{ 
                  'uploading': image.uploadStatus === 'uploading', 
                  'error': image.uploadStatus === 'error' 
                }"
              >
                <img :src="image.url" :alt="`预览图 ${index + 1}`" />
                <div class="upload-status" v-if="image.uploadStatus !== 'success'">
                  <span v-if="image.uploadStatus === 'uploading'">上传中...</span>
                  <span v-else-if="image.uploadStatus === 'error'">上传失败</span>
                </div>
                <button class="remove-btn" @click.stop="removeImage(index)">
                  ×
                </button>
              </div>
            </div>
          </div>
        </section>

        <!-- 操作区 -->
        <div class="actions">
          <el-button size="large" @click="resetForm" class="reset-btn">重置表单</el-button>
          <el-button 
            type="primary" 
            size="large" 
            class="launch" 
            @click="submitForm"
            :loading="uploadLoading"
          >
            🚀 提交评估
          </el-button>
        </div>
      </el-form>
    </el-card>

    <!-- 评估模态框 -->
    <EvaluationModal 
      ref="evaluationModalRef"
      v-model="showResultModal"
      :analysisResult="analysisResult"
      @confirm-upload="handleConfirmUpload"
    />
  </div>
  <MobileBottomNav />
</template>

<script setup>
import { reactive, ref, computed } from 'vue'
import { Upload } from '@element-plus/icons-vue'
import { useFruitStore } from '@/stores/fruitStore'
import EvaluationModal from './EvaluationModal.vue'
import request from '@/utils/request'
import { fruitApi } from '@/apis/fruit'
import MobileBottomNav from '@/components/layout/MobileBottomNav.vue'
import { ElMessage } from 'element-plus'

// 响应式数据
const evaluationModalRef = ref()
const showResultModal = ref(false)
const fileInput = ref(null)
const fruitStore = useFruitStore()
const uploadLoading = ref(false)
const consistencyAnalyzing = ref(false) // 新增：一致性分析加载状态

// 分析结果
const analysisResult = reactive({
  type: '',
  quality: '',
  consistency: '', // 新增：一致性分析结果
  consistencyScore: 0, // 新增：一致性分数
  consistencyDetails: '' // 新增：一致性详细描述
})

// 表单数据（保持不变）
const formData = reactive({
  fruitName: '',
  subtitle: '',
  fruitDescription: '',
  price: '',
  stock: '',
  unit: '',
  weight: '',
  type: '',
  quality: '',
  shelfLife: '',
  originPlace: '',
  nutritionInfo: '',
  storageMethod: ''
})

// 上传的图片（保持不变）
const uploadedImages = ref([])

// 计算属性：获取成功上传的图片
const successImages = computed(() => {
  return uploadedImages.value.filter(img => img.uploadStatus === 'success')
})

// 获取用户信息（保持不变）
const getUserInfo = () => {
  try {
    const userInfoStr = localStorage.getItem('userInfo')
    if (userInfoStr) {
      return JSON.parse(userInfoStr)
    }
    return null
  } catch (error) {
    console.error('获取用户信息失败:', error)
    return null
  }
}

// 处理文件选择
const handleFileSelect = async (event) => {
  const files = event.target.files
  await processFiles(files)
  event.target.value = ''
}

// 处理拖放
const handleDrop = async (event) => {
  const files = event.dataTransfer.files
  await processFiles(files)
}

// 处理文件上传
const processFiles = async (files) => {
  if (files.length + uploadedImages.value.length > 5) {
    ElMessage.warning('最多只能上传5张图片')
    return
  }
  
  for (let i = 0; i < files.length; i++) {
    const file = files[i]
    if (!file.type.match('image.*')) {
      ElMessage.warning('请选择图片文件')
      continue
    }
    
    // 创建预览
    const reader = new FileReader()
    reader.onload = (e) => {
      uploadedImages.value.push({
        url: e.target.result,
        file: file,
        serverUrl: null,
        uploadStatus: 'uploading'
      })
    }
    reader.readAsDataURL(file)
    
    // 上传到服务器
    try {
      uploadLoading.value = true
      const formData = new FormData()
      formData.append('image', file)

      const response = await request.post('/upload', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      })
      
      const imageIndex = uploadedImages.value.findIndex(img => img.file === file)
      if (imageIndex !== -1) {
        if (response.code === 1) {
          uploadedImages.value[imageIndex].serverUrl = response.data
          uploadedImages.value[imageIndex].uploadStatus = 'success'
        } else {
          throw new Error(response.msg || '上传失败')
        }
      }
    } catch (error) {
      console.error('图片上传失败:', error)
      const imageIndex = uploadedImages.value.findIndex(img => img.file === file)
      if (imageIndex !== -1) {
        uploadedImages.value[imageIndex].uploadStatus = 'error'
      }
      ElMessage.error('图片上传失败: ' + error.message)
    } finally {
      uploadLoading.value = false
    }
  }
}

// 删除图片
const removeImage = (index) => {
  uploadedImages.value.splice(index, 1)
}

// 提交表单
const submitForm = async () => {
  // 验证表单
  if (!formData.fruitName || !formData.fruitDescription) {
    ElMessage.warning('请填写完整的水果信息')
    return
  }
  
  // 检查是否有图片正在上传
  const uploadingImages = uploadedImages.value.filter(img => img.uploadStatus === 'uploading')
  if (uploadingImages.length > 0) {
    ElMessage.warning('请等待图片上传完成')
    return
  }
  
  // 检查是否有上传失败的图片
  const failedImages = uploadedImages.value.filter(img => img.uploadStatus === 'error')
  if (failedImages.length > 0) {
    ElMessage.warning('有图片上传失败，请重新上传或删除失败的图片')
    return
  }
  
  // 获取成功上传的图片URL
  if (successImages.value.length === 0) {
    ElMessage.warning('请至少上传一张图片')
    return
  }
  
  // 获取用户信息
  const userInfo = getUserInfo()
  if (!userInfo || !userInfo.id) {
    ElMessage.warning('无法获取用户信息，请重新登录')
    return
  }

  try {
    uploadLoading.value = true
    
    // 使用第一张成功上传的图片
    const firstImageUrl = successImages.value[0].serverUrl
    const description = formData.fruitDescription
    
    console.log('分析图片URL:', firstImageUrl)
    console.log('描述文字:', description)
    
    // 并行执行两种分析
    const [fruitAnalysisResult, consistencyResult] = await Promise.all([
      // 水果类型和质量分析
      fruitApi.analyseFruit(firstImageUrl),
      // 图文一致性分析
      fruitApi.analyseConsis({
        imageInput: firstImageUrl,
        inputType: "URL",
        textDescription: description,
        stream: false,
        temperature: 0.3,
        maxTokens: 512
      })
    ])
    
    console.log('水果分析结果:', fruitAnalysisResult)
    console.log('一致性分析结果:', consistencyResult)
    
    // 处理水果分析结果
    if (fruitAnalysisResult.code === 1 && fruitAnalysisResult.data) {
      const analysisData = fruitAnalysisResult.data
      
      // 水果类型
      analysisResult.type = analysisData.type
      
      // 质量分析
      analysisResult.quality = analysisData.quality || 'fair'
      
      // 保存到表单数据
      formData.type = analysisResult.type
      formData.quality = analysisResult.quality
    } else {
      console.warn('水果分析接口调用失败')
      // 使用默认值
      analysisResult.type = '未知类型'
      analysisResult.quality = 'fair'
      formData.type = analysisResult.type
      formData.quality = analysisResult.quality
    }
    
    // 处理图文一致性分析结果
    if (consistencyResult.success) {
      // 保存一致性分析结果
      analysisResult.consistency = consistencyResult.analysisResult
      analysisResult.consistencyScore = consistencyResult.similarityPercentage || 0
      analysisResult.consistencyDetails = consistencyResult.analysisResult
      console.log(analysisResult.consistencyScore);
      
      // 将分数转换为文本描述
      analysisResult.consistency = convertScoreToText(consistencyResult.similarityPercentage)
    } else {
      console.warn('图文一致性分析接口调用失败')
      analysisResult.consistency = '分析失败'
      analysisResult.consistencyScore = 0
      analysisResult.consistencyDetails = '一致性分析失败，请稍后重试'
    }
    
    console.log('完整分析结果:', analysisResult)
    
    // 显示评估结果模态框
    showResultModal.value = true
    
  } catch (error) {
    console.error('分析过程失败:', error)
    ElMessage.error('分析失败，请重试: ' + error.message)
    
    // 如果调用失败，使用模拟数据
    useMockAnalysisData()
  } finally {
    uploadLoading.value = false
  }
}

// 辅助函数：将一致性分数转换为文本描述
const convertScoreToText = (score) => {
  if (score >= 80) return '高度一致'
  if (score >= 60) return '基本一致'
  if (score >= 40) return '部分一致'
  return '一致性较低'
}

// 模拟分析数据（备用）
const useMockAnalysisData = () => {
  // 模拟水果类型和质量
  const fruitTypes = ['苹果', '香蕉', '橙子', '葡萄', '草莓']
  const qualities = ['excellent', 'good', 'fair', 'poor']
  
  analysisResult.type = fruitTypes[Math.floor(Math.random() * fruitTypes.length)]
  analysisResult.quality = qualities[Math.floor(Math.random() * qualities.length)]
  
  // 模拟一致性分析
  const mockScore = Math.random()
  analysisResult.consistencyScore = mockScore
  analysisResult.consistency = convertScoreToText(mockScore)
  analysisResult.consistencyDetails = mockScore >= 70
    ? '图片与描述高度匹配，商品展示真实可靠' 
    : mockScore >= 50 
      ? '图片与描述基本匹配，可正常上架'
      : '图片与描述存在一定差异，建议调整'
  
  // 保存到表单数据
  formData.type = analysisResult.type
  formData.quality = analysisResult.quality
  
  // 显示评估结果模态框
  showResultModal.value = true
}

// 重置表单
const resetForm = () => {
  formData.fruitName = ''
  formData.subtitle = ''
  formData.fruitDescription = ''
  formData.price = ''
  formData.stock = ''
  formData.unit = ''
  formData.weight = ''
  formData.type = ''
  formData.quality = ''
  formData.shelfLife = ''
  formData.originPlace = ''
  formData.nutritionInfo = ''
  formData.storageMethod = ''
  uploadedImages.value = []
  
  // 重置分析结果
  analysisResult.type = ''
  analysisResult.quality = ''
  analysisResult.consistency = ''
  analysisResult.consistencyScore = 0
  analysisResult.consistencyDetails = ''
  
  showResultModal.value = false
}

// 确认上架
const handleConfirmUpload = async () => {
  const userInfo = getUserInfo()
  
  // 验证必填字段
  if (!formData.type) {
    ElMessage.warning('水果类型为空，请重新评估')
    return
  }
  
  if (!formData.quality) {
    ElMessage.warning('质量分析结果为空，请重新评估')
    return
  }
  
  // 构建提交数据
  const submitData = {
    productNo: generateProductNo(),
    name: formData.fruitName,
    subtitle: formData.subtitle,
    type: formData.type,
    price: parseFloat(formData.price) || 0,
    stock: parseInt(formData.stock) || 0,
    unit: formData.unit,
    weight: parseFloat(formData.weight) || 0,
    detail: formData.fruitDescription,
    mainImage: successImages.value[0]?.serverUrl || '',
    subImages: successImages.value.map(img => img.serverUrl).join(','),
    sellerId: userInfo.id,
    quality: formData.quality,
    shelfLife: formData.shelfLife,
    originPlace: formData.originPlace,
    nutritionInfo: formData.nutritionInfo,
    storageMethod: formData.storageMethod,
  }
  
  console.log('提交数据:', submitData)
  
  try {
    const result = await fruitStore.addFruit(submitData)
    if (result.code === 1) {
      ElMessage.success('水果已成功上架！')
      resetForm()
    } else {
      ElMessage.error('提交失败: ' + result.msg)
    }
  } catch (error) {
    console.error('提交失败:', error)
    ElMessage.error('提交失败，请重试')
  }
}

// 自动生成商品编号
const generateProductNo = () => {
  const timestamp = new Date().getTime()
  const random = Math.floor(Math.random() * 1000)
  return `FR${timestamp}${random}`
}

const triggerFileInput = () => {
  fileInput.value.click()
}
</script>


<style scoped>
.sell-universe {
  min-height: 100vh;
  padding: 48px 16px;
  background:
    radial-gradient(circle at 20% 10%, rgba(229,243,239,.55), transparent 40%),
    radial-gradient(circle at 80% 0%, rgba(39,186,155,.55), transparent 40%),
    radial-gradient(circle at 50% 80%, rgba(253,224,71,.45), transparent 45%),
    linear-gradient(180deg, #ecfeff, #f0fdf4 40%, #ffffff);
  color: #064e3b;
  position: relative;
  overflow: hidden;
}

/* 星星背景 */
.cosmic-bg .star {
  position: absolute;
  width: 2px;
  height: 2px;
  background: white;
  border-radius: 50%;
  top: calc(100% * var(--r));
  left: calc(100% * var(--c));
  animation: twinkle 3s infinite ease-in-out;
}

.cosmic-bg .star:nth-child(n) {
  --r: calc(random() * 1);
  --c: calc(random() * 1);
}

@keyframes twinkle {
  0%,100% { opacity: .2 }
  50% { opacity: 1 }
}

.hero {
  max-width: 1200px;
  margin: 0 auto 32px;
  text-align: center;
}

.hero h1 {
  font-size: 36px;
  margin-bottom: 8px;
}

.glow {
  background: linear-gradient(90deg, #22c55e, #38bdf8, #facc15);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
  -webkit-text-fill-color: transparent;
  text-shadow: 0 8px 30px rgba(34,197,94,.35);
}

.glass-card {
  max-width: 1000px;
  margin: 0 auto;
  border-radius: 28px;
  background: rgba(255,255,255,.85);
  backdrop-filter: blur(18px) saturate(140%);
  box-shadow:
    0 30px 80px rgba(16,185,129,.25),
    inset 0 1px 0 rgba(255,255,255,.8);
}

.form { padding: 32px 24px; }

.panel {
  margin-bottom: 32px;
  padding: 24px;
  border-radius: 22px;
  background: linear-gradient(180deg, rgba(255,255,255,.95), rgba(255,255,255,.7));
  box-shadow: 0 12px 40px rgba(34,197,94,.18);
  transition: transform .45s ease, box-shadow .45s ease;
}

.panel:hover {
  transform: translateY(-8px);
  box-shadow: 0 30px 80px rgba(34,197,94,.35);
}

.panel h2 {
  margin-bottom: 20px;
  font-size: 20px;
  color: #064e3b;
  display: flex;
  align-items: center;
  gap: 8px;
}

.floating {
  animation: float 6s ease-in-out infinite;
}

@keyframes float {
  0%,100% { transform: translateY(0) }
  50% { transform: translateY(-8px) }
}

.neon {
  background: linear-gradient(180deg, rgba(236,253,245,.95), rgba(209,250,229,.7));
  box-shadow:
    inset 0 0 30px rgba(34,197,94,.25),
    0 20px 60px rgba(56,189,248,.25);
}

/* 上传区域 */
.upload-section {
  margin-top: 16px;
}

.upload-area {
  border: 2px dashed rgba(56,189,248,.5);
  border-radius: 16px;
  padding: 40px 20px;
  text-align: center;
  cursor: pointer;
  transition: all 0.3s ease;
  background: rgba(255,255,255,.7);
  margin-bottom: 24px;
}

.upload-area:hover {
  border-color: rgba(56,189,248,.8);
  background: rgba(255,255,255,.9);
}

.upload-inner {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
}

.upload-text {
  font-size: 16px;
  font-weight: 600;
  color: #064e3b;
}

.upload-hint {
  font-size: 14px;
  color: #666;
}

/* 图片预览 */
.image-preview {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
}

.preview-item {
  position: relative;
  width: 100px;
  height: 100px;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0,0,0,.1);
  transition: transform 0.3s ease;
}

.preview-item:hover {
  transform: scale(1.05);
}

.preview-item img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.upload-status {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0,0,0,0.7);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 12px;
}

.preview-item.uploading {
  border: 2px solid #facc15;
}

.preview-item.error {
  border: 2px solid #ef4444;
}

.remove-btn {
  position: absolute;
  top: 5px;
  right: 5px;
  width: 24px;
  height: 24px;
  border-radius: 50%;
  background: rgba(0,0,0,0.6);
  color: white;
  border: none;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  font-size: 16px;
  transition: background 0.3s ease;
}

.remove-btn:hover {
  background: rgba(0,0,0,0.8);
}

.actions {
  display: flex;
  justify-content: flex-end;
  gap: 20px;
  margin-top: 40px;
  padding-top: 24px;
  border-top: 1px solid rgba(34,197,94,.2);
}

.reset-btn {
  background: rgba(255,255,255,.9);
  border: 1px solid rgba(34,197,94,.3);
  color: #064e3b;
  font-weight: 600;
  padding: 12px 32px;
  border-radius: 12px;
}

.launch {
  background: linear-gradient(135deg, #22c55e, #38bdf8);
  border: none;
  color: white;
  font-weight: 700;
  padding: 12px 40px;
  border-radius: 12px;
  box-shadow: 0 20px 40px rgba(34,197,94,.45);
  transition: all 0.3s ease;
}

.launch:hover {
  transform: translateY(-2px);
  box-shadow: 0 30px 60px rgba(34,197,94,.6);
}

@media (max-width: 768px) {
  .hero h1 { font-size: 28px; }
  .panel { padding: 20px 16px; }
  .panel h2 { font-size: 18px; }
  .actions {
    flex-direction: column;
  }
  .reset-btn, .launch {
    width: 100%;
  }
}

.w-full {
  width: 100%;
}
</style>