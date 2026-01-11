<template>
  <div class="modal-overlay" :class="{ active: show }" @click="handleModalClick">
    <div class="modal-content">
      <div class="modal-header">
        <div class="modal-title">申请售后</div>
        <button class="close-btn" @click="close">
          <i class="fas fa-times"></i>
        </button>
      </div>
      
      <div class="modal-body">
        <!-- 商品信息 -->
        <div class="product-info" v-if="orderItem">
          <img 
            :src="orderItem.productImage" 
            :alt="orderItem.productName" 
            class="product-img"
            @error="handleImageError"
          >
          <div class="product-details">
            <h4>{{ orderItem.productName }}</h4>
            <p class="product-price">单价: ¥{{ orderItem.price.toFixed(2) }}</p>
            <p class="product-quantity">购买数量: {{ orderItem.quantity }}</p>
            <p class="product-total">订单金额: ¥{{ (orderItem.price * orderItem.quantity).toFixed(2) }}</p>
          </div>
        </div>
        
        <!-- 售后类型选择 -->
        <div class="form-group">
          <label class="form-label">售后类型</label>
          <div class="radio-group">
            <div 
              v-for="type in afterSaleTypes" 
              :key="type.value"
              class="radio-option"
              :class="{ active: formData.afterSaleType === type.value }"
              @click="formData.afterSaleType = type.value"
            >
              <div class="radio-dot"></div>
              <div class="radio-content">
                <span class="radio-label">{{ type.label }}</span>
                <span class="type-desc">{{ type.desc }}</span>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 退货数量（退货退款时显示） -->
        <div class="form-group" v-if="formData.afterSaleType === 2">
          <label for="quantity" class="form-label">退货数量</label>
          <div class="quantity-selector">
            <button 
              class="quantity-btn" 
              @click="decreaseQuantity"
              :disabled="formData.quantity <= 1"
              type="button"
            >
              -
            </button>
            <input
              id="quantity"
              type="number"
              v-model.number="formData.quantity"
              :min="1"
              :max="maxQuantity"
              readonly
              class="quantity-input"
            />
            <button 
              class="quantity-btn"
              @click="increaseQuantity"
              :disabled="formData.quantity >= maxQuantity"
              type="button"
            >
              +
            </button>
            <span class="quantity-hint">最大可退: {{ maxQuantity }}</span>
          </div>
        </div>
        
        <!-- 退款金额 -->
        <div class="form-group">
          <label for="refundAmount" class="form-label">退款金额</label>
          <div class="amount-input">
            <span class="currency">¥</span>
            <input
              id="refundAmount"
              type="number"
              v-model.number="formData.refundAmount"
              :min="0.01"
              :max="maxRefundAmount"
              step="0.01"
              placeholder="请输入退款金额"
              :readonly="formData.afterSaleType !== 3"
              class="amount-field"
              :class="{ 'readonly': formData.afterSaleType !== 3 }"
            />
            <div class="amount-controls">
              <span class="amount-hint">最大可退: ¥{{ maxRefundAmount.toFixed(2) }}</span>
              <button 
                v-if="formData.afterSaleType === 3"
                type="button"
                class="amount-max-btn"
                @click="formData.refundAmount = Number(maxRefundAmount.toFixed(2))"
              >
                退全款
              </button>
            </div>
          </div>
        </div>
        
        <!-- 退款原因 -->
        <div class="form-group">
          <label for="refundReason" class="form-label">退款原因</label>
          <select 
            id="refundReason" 
            v-model="formData.reason"
            :class="{ error: validationErrors.reason }"
            class="form-select"
          >
            <option value="">请选择退款原因</option>
            <option value="商品质量问题">商品质量问题</option>
            <option value="商品与描述不符">商品与描述不符</option>
            <option value="商品损坏/污渍">商品损坏/污渍</option>
            <option value="商品错发/漏发">商品错发/漏发</option>
            <option value="未按约定时间发货">未按约定时间发货</option>
            <option value="快递长时间未送达">快递长时间未送达</option>
            <option value="其他原因">其他原因</option>
          </select>
          <div v-if="validationErrors.reason" class="error-message">
            {{ validationErrors.reason }}
          </div>
        </div>
        
        <!-- 问题描述 -->
        <div class="form-group">
          <label for="description" class="form-label">
            问题描述
            <span class="label-hint">（建议详细描述问题，不少于10字）</span>
          </label>
          <textarea
            id="description"
            v-model="formData.description"
            placeholder="请详细描述您遇到的问题，这有助于我们快速处理您的申请..."
            rows="4"
            :class="{ error: validationErrors.description }"
            class="form-textarea"
            @input="handleDescriptionInput"
          ></textarea>
          <div class="char-count">
            <span>{{ formData.description.length }}/500</span>
            <span v-if="formData.description.length < 10" class="char-warning">
              （至少10字）
            </span>
          </div>
          <div v-if="validationErrors.description" class="error-message">
            {{ validationErrors.description }}
          </div>
        </div>
        
        <!-- 凭证图片 -->
        <div class="form-group">
          <label class="form-label">
            上传凭证
            <span class="label-hint">（最多3张）</span>
          </label>
          <div class="image-upload">
            <!-- 图片预览 -->
            <div 
              v-for="(image, index) in imagePreview"
              :key="image.id"
              class="preview-item"
              :class="{ 'upload-error': image.uploadError }"
            >
              <img 
                :src="image.previewUrl" 
                :alt="`凭证图片${index + 1}`"
                class="preview-image"
              >
              
              <!-- 上传进度 -->
              <div v-if="image.uploading" class="upload-progress">
                <div class="progress-bar">
                  <div 
                    class="progress-fill" 
                    :style="{ width: image.progress + '%' }"
                  ></div>
                </div>
                <span class="progress-text">{{ image.progress }}%</span>
              </div>
              
              <!-- 操作按钮 -->
              <div class="image-overlay">
                <button class="remove-btn" @click="removeImage(image.id)">
                  <i class="fas fa-trash"></i>
                </button>
              </div>
              
              <!-- 上传状态 -->
              <div class="image-status">
                <div v-if="image.uploading" class="status uploading">
                  <i class="fas fa-spinner fa-spin"></i>
                  <span>上传中</span>
                </div>
                <div v-else-if="image.uploaded" class="status success">
                  <i class="fas fa-check"></i>
                  <span>已上传</span>
                </div>
                <div v-else-if="image.uploadError" class="status error">
                  <i class="fas fa-exclamation-triangle"></i>
                  <span>上传失败</span>
                </div>
              </div>
            </div>
            
            <!-- 上传按钮 -->
            <div 
              v-if="imagePreview.length < 3"
              class="upload-btn"
              :class="{ 'uploading': uploadLoading }"
              @click="triggerFileInput"
            >
              <div v-if="uploadLoading" class="upload-loading">
                <i class="fas fa-spinner fa-spin"></i>
                <span>上传中...</span>
              </div>
              <div v-else class="upload-content">
                <i class="fas fa-cloud-upload-alt"></i>
                <span class="upload-text">点击上传</span>
              </div>
              <input
                ref="fileInput"
                type="file"
                accept="image/jpeg,image/jpg,image/png,image/gif,image/webp"
                multiple
                @change="handleImageUpload"
                style="display: none"
              >
            </div>
          </div>
          
          <!-- 上传提示 -->
          <div class="upload-tips">
            <p><i class="fas fa-info-circle"></i> 请上传清晰的问题凭证，如：商品照片、物流单号、聊天记录等</p>
            <p><i class="fas fa-lightbulb"></i> 建议每张图片大小不超过 5MB，支持 JPG、PNG、GIF、WebP 格式</p>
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
          class="modal-btn confirm-btn" 
          @click="submit"
          :disabled="submitting"
          type="button"
        >
          <template v-if="submitting">
            <i class="fas fa-spinner fa-spin"></i>
            提交中...
          </template>
          <template v-else>
            提交申请
          </template>
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
  import { ref, computed, watch, onMounted, onUnmounted } from 'vue'
  import { ElMessage, ElLoading } from 'element-plus'
  import { useAfterSaleStore } from '@/stores/afterSaleStore'
  import { useAuthStore } from '@/stores/authStore'
  import { uploadImage, fileToBase64, validateImageFile, compressImage } from '@/utils/upload'
  import { useOrderStore } from '@/stores/orderStore'
  
  interface Props {
    show: boolean
    orderItem: any // 订单商品项
    order: any // 订单信息
  }
  
  interface Emits {
    (e: 'close'): void
    (e: 'success', afterSaleNo: string): void
  }
  
  interface ImageItem {
    id: string
    file: File
    previewUrl: string
    uploading: boolean
    uploaded: boolean
    uploadError: boolean
    progress: number
    uploadUrl?: string
  }
  
  const props = defineProps<Props>()
  const emit = defineEmits<Emits>()
  
  const authStore = useAuthStore()
  const orderStore = useOrderStore()
  const afterSaleStore = useAfterSaleStore()
  
  // 售后类型选项
  const afterSaleTypes = [
    { value: 1, label: '仅退款', desc: '不退货，直接退款' },
    { value: 2, label: '退货退款', desc: '退货后退款，会恢复库存' },
    { value: 3, label: '部分退款', desc: '退部分金额，不退货' }
  ]
  
  // 表单数据
  const formData = ref({
    afterSaleType: 1,
    quantity: 1,
    refundAmount: 0,
    reason: '',
    description: ''
  })
  
  // 图片相关
  const fileInput = ref<HTMLInputElement | null>(null)
  const imagePreview = ref<ImageItem[]>([])
  const uploadLoading = ref(false)
  let imageIdCounter = 0
  
  // 状态
  const submitting = ref(false)
  const validationErrors = ref({
    reason: '',
    description: ''
  })
  
  // 计算属性
  const maxQuantity = computed(() => {
    return props.orderItem?.quantity || 1
  })
  
  // 计算商品分摊优惠券后的单价
  const getAdjustedPrice = (): number => {
    if (!props.orderItem || !props.order) return 0;
    
    const itemTotal = props.orderItem.price * props.orderItem.quantity;
    const orderTotal = props.order.items.reduce((sum: number, item: any) => {
      return sum + (item.price * item.quantity);
    }, 0);
    
    const itemDiscount = (itemTotal / orderTotal) * (props.order.discountAmount || 0);
    const adjustedTotal = itemTotal - itemDiscount;
    
    // 分摊后的单价
    return adjustedTotal / props.orderItem.quantity;
  }
  
  // 计算最大可退款金额
  const maxRefundAmount = computed(() => {
    if (!props.orderItem || !props.order) return 0;
    
    if (formData.value.afterSaleType === 1) { // 仅退款
      // 仅退款：全部商品金额（分摊优惠券后）
      const itemTotal = props.orderItem.price * props.orderItem.quantity;
      const orderTotal = props.order.items.reduce((sum: number, item: any) => {
        return sum + (item.price * item.quantity);
      }, 0);
      const itemDiscount = (itemTotal / orderTotal) * (props.order.discountAmount || 0);
      const maxRefund = roundToDecimal(itemTotal - itemDiscount,2)
      return maxRefund;
    } 
    else if (formData.value.afterSaleType === 2) { // 退货退款
      // 退货退款：根据退货数量计算
      const itemTotal = props.orderItem.price * formData.value.quantity;
      const orderTotal = props.order.items.reduce((sum: number, item: any) => {
        return sum + (item.price * item.quantity);
      }, 0);
      const itemDiscount = (itemTotal / orderTotal) * (props.order.discountAmount || 0);
      const maxRefund = roundToDecimal(itemTotal - itemDiscount,2)
      return maxRefund;
    }
    else { // 部分退款
      // 部分退款：最大可退金额是分摊优惠券后的商品总金额
      const itemTotal = props.orderItem.price * props.orderItem.quantity;
      const orderTotal = props.order.items.reduce((sum: number, item: any) => {
        return sum + (item.price * item.quantity);
      }, 0);
      const itemDiscount = (itemTotal / orderTotal) * (props.order.discountAmount || 0);
      const maxRefund = roundToDecimal(itemTotal - itemDiscount,2)
      return maxRefund;
    }
  });
  
  const uploadedUrls = computed(() => {
    return imagePreview.value
      .filter(item => item.uploaded && item.uploadUrl)
      .map(item => item.uploadUrl!)
  })
  function roundToDecimal(num: number, decimalPlaces: number): number {
    const multiplier = Math.pow(10, decimalPlaces);
    return Math.round(num * multiplier) / multiplier;
  }
  // 监听售后类型变化
  watch(() => formData.value.afterSaleType, (newType) => {
    // 退货退款：设置数量为1
    if (newType === 2) {
      formData.value.quantity = 1;
      // 计算分摊后的单价
      const adjustedPrice = getAdjustedPrice();
      formData.value.refundAmount = Number((adjustedPrice * formData.value.quantity).toFixed(2));
    }
    // 部分退款：设置退款金额为分摊后的商品总金额
    else if (newType === 3) {
      console.log(maxRefundAmount.value);
      
      formData.value.refundAmount = maxRefundAmount.value;
    }
    // 仅退款：设置退款金额为分摊后的商品总金额
    else {
      formData.value.refundAmount = maxRefundAmount.value;
    }
  }, { immediate: true });
  
  // 监听退货数量变化
  watch(() => formData.value.quantity, () => {
    if (formData.value.afterSaleType === 2) {
      // 计算分摊后的单价
      const adjustedPrice = getAdjustedPrice();
      formData.value.refundAmount = roundToDecimal(adjustedPrice * formData.value.quantity,2);
    }
  });
  
  // 方法
  const handleModalClick = (event: MouseEvent) => {
    if ((event.target as HTMLElement).classList.contains('modal-overlay')) {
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
    formData.value = {
      afterSaleType: 1,
      quantity: 1,
      refundAmount: 0,
      reason: '',
      description: ''
    }
    
    // 清理所有预览URL
    imagePreview.value.forEach(item => {
      if (item.previewUrl.startsWith('blob:')) {
        URL.revokeObjectURL(item.previewUrl)
      }
    })
    
    imagePreview.value = []
    validationErrors.value = {
      reason: '',
      description: ''
    }
  }
  
  const increaseQuantity = () => {
    if (formData.value.quantity < maxQuantity.value) {
      formData.value.quantity++
    }
  }
  
  const decreaseQuantity = () => {
    if (formData.value.quantity > 1) {
      formData.value.quantity--
    }
  }
  
  const handleDescriptionInput = () => {
    if (formData.value.description.length > 500) {
      formData.value.description = formData.value.description.substring(0, 500)
    }
  }
  
  const triggerFileInput = () => {
    if (uploadLoading.value) return
    fileInput.value?.click()
  }
  
  const handleImageUpload = async (event: Event) => {
    const files = (event.target as HTMLInputElement).files
    if (!files || files.length === 0) return
  
    // 计算还能上传多少张
    const remainingSlots = 3 - imagePreview.value.length
    if (remainingSlots <= 0) {
      ElMessage.warning('最多只能上传3张图片')
      return
    }
  
    // 转换为数组并限制数量
    const filesArray = Array.from(files).slice(0, remainingSlots)
    
    // 验证所有文件
    for (const file of filesArray) {
      const validation = validateImageFile(file)
      if (!validation.isValid) {
        ElMessage.warning(validation.message!)
        return
      }
    }
  
    uploadLoading.value = true
  
    try {
      for (const file of filesArray) {
        await processFileUpload(file)
      }
    } catch (error) {
      console.error('处理图片上传失败:', error)
      ElMessage.error('处理图片失败')
    } finally {
      uploadLoading.value = false
      // 清空文件输入
      if (fileInput.value) {
        fileInput.value.value = ''
      }
    }
  }
  
  const processFileUpload = async (file: File) => {
    const imageId = `image_${++imageIdCounter}`
    
    // 创建预览对象
    const previewItem: ImageItem = {
      id: imageId,
      file,
      previewUrl: await fileToBase64(file),
      uploading: true,
      uploaded: false,
      uploadError: false,
      progress: 0
    }
    
    imagePreview.value.push(previewItem)
    
    // 模拟上传进度
    await simulateUploadProgress(previewItem)
    
    // 压缩图片
    let processedFile = file
    if (file.size > 2 * 1024 * 1024) { // 大于2MB的图片进行压缩
      try {
        processedFile = await compressImage(file)
      } catch (error) {
        console.warn('图片压缩失败，使用原文件:', error)
      }
    }
    
    // 实际上传
    try {
      const result = await uploadImage(processedFile)
      if (result.success && result.url) {
        previewItem.uploading = false
        previewItem.uploaded = true
        previewItem.uploadUrl = result.url
        previewItem.progress = 100
      } else {
        previewItem.uploading = false
        previewItem.uploadError = true
        previewItem.progress = 0
        ElMessage.error(result.message || '上传失败')
      }
    } catch (error) {
      previewItem.uploading = false
      previewItem.uploadError = true
      previewItem.progress = 0
      ElMessage.error('上传失败，请重试')
    }
  }
  
  const simulateUploadProgress = (item: ImageItem): Promise<void> => {
    return new Promise((resolve) => {
      let progress = 0
      const interval = setInterval(() => {
        progress += 10
        item.progress = Math.min(progress, 90)
        
        if (progress >= 90) {
          clearInterval(interval)
          resolve()
        }
      }, 50)
    })
  }
  
  const removeImage = (id: string) => {
    const index = imagePreview.value.findIndex(item => item.id === id)
    if (index > -1) {
      const item = imagePreview.value[index]
      // 释放预览URL的内存
      if (item?.previewUrl.startsWith('blob:')) {
        URL.revokeObjectURL(item.previewUrl)
      }
      imagePreview.value.splice(index, 1)
    }
  }
  
  const handleImageError = (event: Event) => {
    const target = event.target as HTMLImageElement
    target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/default-product.jpg'
  }
  
  const validateForm = (): boolean => {
    let isValid = true
    validationErrors.value = { reason: '', description: '' }
  
    if (!formData.value.reason) {
      validationErrors.value.reason = '请选择退款原因'
      isValid = false
    }
  
    if (!formData.value.description.trim()) {
      validationErrors.value.description = '请填写问题描述'
      isValid = false
    } else if (formData.value.description.length < 10) {
      validationErrors.value.description = '问题描述至少10个字符'
      isValid = false
    }
  
    // 验证退款金额（保留两位小数）
    const refundAmount = Number(formData.value.refundAmount.toFixed(2));
    if (!refundAmount || refundAmount <= 0) {
      ElMessage.error('请输入有效的退款金额')
      isValid = false
    } else if (refundAmount > maxRefundAmount.value) {
      ElMessage.error(`退款金额不能超过¥${maxRefundAmount.value.toFixed(2)}`)
      isValid = false
    }
  
    // 验证退货数量
    if (formData.value.afterSaleType === 2 && 
        (formData.value.quantity <= 0 || formData.value.quantity > maxQuantity.value)) {
      ElMessage.error('请输入有效的退货数量')
      isValid = false
    }
  
    return isValid
  }
  
  const submit = async () => {
    if (!validateForm()) return
  
    submitting.value = true
    const loading = ElLoading.service({
      lock: true,
      text: '正在提交售后申请...'
    })
  
    try {
      // 1. 检查是否可以申请售后
      const canApply = await afterSaleStore.checkCanApply(props.orderItem.id)
      if (!canApply) {
        ElMessage.error('当前商品无法申请售后')
        submitting.value = false
        loading.close()
        return
      }
  
      // 2. 检查是否有图片正在上传
      const isUploading = imagePreview.value.some(item => item.uploading)
      if (isUploading) {
        ElMessage.warning('请等待图片上传完成')
        submitting.value = false
        loading.close()
        return
      }
  
      // 3. 准备数据（退款金额保留两位小数）
      const requestData = {
        userId: authStore.userInfo?.id,
        orderItemId: props.orderItem.id,
        afterSaleType: formData.value.afterSaleType,
        quantity: formData.value.afterSaleType === 2 ? formData.value.quantity : 1,
        refundAmount: Number(formData.value.refundAmount.toFixed(2)),
        reason: formData.value.reason,
        description: formData.value.description,
        proofImages: uploadedUrls.value.join(',')
      }
  
      console.log('提交售后申请数据:', requestData);
      console.log('商品信息:', props.orderItem);
      console.log('订单信息:', props.order);
  
      // 4. 提交申请
      const afterSaleNo = await afterSaleStore.createAfterSale(requestData)
      
      if (afterSaleNo) {
        ElMessage.success({
          message: '售后申请提交成功！',
          duration: 3000
        })
        // 提交成功后关闭模态框
        resetForm()
        emit('success', afterSaleNo)
      } else {
        ElMessage.error('提交失败，请重试')
      }
    } catch (error: any) {
      ElMessage.error(error.message || '提交失败，请重试')
      console.error('提交售后申请失败:', error);
    } finally {
      submitting.value = false
      loading.close()
    }
  }
  
  // 初始化
  onMounted(() => {
    if (props.orderItem && props.order) {
      console.log('商品信息:', props.orderItem);
      console.log('订单信息:', props.order);
      
      // 初始退款金额为分摊优惠券后的商品总金额
      const itemTotal = props.orderItem.price * props.orderItem.quantity;
      const orderTotal = props.order.items.reduce((sum: number, item: any) => {
        return sum + (item.price * item.quantity);
      }, 0);
      const itemDiscount = (itemTotal / orderTotal) * (props.order.discountAmount || 0);
      const adjustedTotal = itemTotal - itemDiscount;
      
      formData.value.refundAmount = Number(adjustedTotal.toFixed(2));
    }
  })
  
  // 清理预览URL，防止内存泄漏
  onUnmounted(() => {
    imagePreview.value.forEach(item => {
      if (item.previewUrl.startsWith('blob:')) {
        URL.revokeObjectURL(item.previewUrl)
      }
    })
  })
  </script>

<style scoped>
/* 模态框基础样式 - 与其他模态框一致 */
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
  max-width: 700px;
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

/* 商品信息样式 */
.product-info {
  display: flex;
  gap: 20px;
  padding: 20px;
  background: var(--bg-third);
  border-radius: 8px;
  margin-bottom: 25px;
  border: 1px solid var(--bd-card);
}

.product-img {
  width: 100px;
  height: 100px;
  border-radius: 8px;
  object-fit: cover;
  border: 1px solid var(--bd-card);
}

.product-details {
  flex: 1;
}

.product-details h4 {
  margin: 0 0 10px 0;
  font-size: 1.1rem;
  color: var(--text-primary);
  font-weight: 600;
}

.product-details p {
  margin: 6px 0;
  color: var(--text-secondary);
  font-size: 0.95rem;
}

.product-price {
  color: #e60012 !important;
  font-weight: 500;
}

.product-total {
  color: #27ba9b !important;
  font-weight: 600;
  font-size: 1rem !important;
}

/* 表单组样式 */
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

.label-hint {
  font-weight: normal;
  color: var(--text-secondary);
  font-size: 0.9rem;
}

/* 单选按钮组 */
.radio-group {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.radio-option {
  display: flex;
  align-items: flex-start;
  gap: 15px;
  padding: 15px 20px;
  border: 2px solid var(--bd-card);
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  background: var(--bg-third);
}

.radio-option:hover {
  border-color: #5EB69C;
  transform: translateX(5px);
}

.radio-option.active {
  border-color: #5EB69C;
  background: rgba(94, 182, 156, 0.1);
  box-shadow: 0 4px 12px rgba(94, 182, 156, 0.1);
}

.radio-dot {
  width: 20px;
  height: 20px;
  border-radius: 50%;
  border: 2px solid var(--bd-card);
  position: relative;
  flex-shrink: 0;
  margin-top: 2px;
}

.radio-option.active .radio-dot {
  border-color: #5EB69C;
}

.radio-option.active .radio-dot::after {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: #5EB69C;
}

.radio-content {
  display: flex;
  flex-direction: column;
  gap: 4px;
  flex: 1;
}

.radio-label {
  font-weight: 600;
  color: var(--text-primary);
  font-size: 1rem;
}

.type-desc {
  color: var(--text-secondary);
  font-size: 0.9rem;
  line-height: 1.4;
}

/* 数量选择器 */
.quantity-selector {
  display: flex;
  align-items: center;
  gap: 12px;
}

.quantity-btn {
  width: 40px;
  height: 40px;
  border: 1px solid var(--bd-card);
  background: var(--bg-secondary);
  border-radius: 8px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.2rem;
  color: var(--text-primary);
  transition: all 0.3s ease;
  flex-shrink: 0;
}

.quantity-btn:hover:not(:disabled) {
  border-color: #5EB69C;
  color: #5EB69C;
  transform: scale(1.1);
}

.quantity-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.quantity-input {
  width: 80px;
  text-align: center;
  padding: 10px;
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  font-size: 1.1rem;
  font-weight: 600;
  color: var(--text-primary);
  background: var(--bg-secondary);
  flex-shrink: 0;
}

.quantity-hint {
  color: var(--text-secondary);
  font-size: 0.9rem;
  margin-left: 10px;
}

/* 金额输入 */
.amount-input {
  position: relative;
}

.currency {
  position: absolute;
  left: 15px;
  top: 28%;
  transform: translateY(-50%);
  color: var(--text-primary);
  font-weight: 600;
  font-size: 1.1rem;
  z-index: 1;
}

.amount-field {
  width: 100%;
  padding: 12px 15px 12px 40px;
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  font-size: 1.1rem;
  font-weight: 600;
  color: #e60012;
  background: var(--bg-secondary);
  transition: all 0.3s ease;
}

.amount-field:focus {
  outline: none;
  border-color: #5EB69C;
  box-shadow: 0 0 0 2px rgba(94, 182, 156, 0.2);
}

.amount-field.readonly {
  background: var(--bg-third);
  cursor: not-allowed;
  opacity: 0.8;
}

.amount-controls {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 8px;
}

.amount-hint {
  color: var(--text-secondary);
  font-size: 0.9rem;
}

.amount-max-btn {
  padding: 6px 12px;
  background: rgba(94, 182, 156, 0.1);
  color: #5EB69C;
  border: 1px solid #5EB69C;
  border-radius: 6px;
  font-size: 0.85rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.amount-max-btn:hover {
  background: #5EB69C;
  color: white;
}

/* 表单控件 */
.form-select,
.form-textarea {
  width: 100%;
  padding: 12px 15px;
  border: 1px solid var(--bd-card);
  border-radius: 8px;
  font-size: 0.95rem;
  color: var(--text-primary);
  background: var(--bg-secondary);
  transition: all 0.3s ease;
}

.form-select:focus,
.form-textarea:focus {
  outline: none;
  border-color: #5EB69C;
  box-shadow: 0 0 0 2px rgba(94, 182, 156, 0.2);
}

.form-select.error,
.form-textarea.error {
  border-color: #e74c3c;
}

.error-message {
  color: #e74c3c;
  font-size: 0.85rem;
  margin-top: 5px;
}

.char-count {
  text-align: right;
  color: var(--text-secondary);
  font-size: 0.85rem;
  margin-top: 5px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.char-warning {
  color: #e6a23c;
}

/* 图片上传样式 */
.image-upload {
  display: flex;
  gap: 15px;
  flex-wrap: wrap;
  margin-bottom: 10px;
}

.preview-item {
  position: relative;
  width: 120px;
  height: 120px;
  border-radius: 10px;
  overflow: hidden;
  border: 1px solid var(--bd-card);
  transition: all 0.3s ease;
}

.preview-item:hover {
  border-color: #5EB69C;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.preview-item.upload-error {
  border-color: #e74c3c;
}

.preview-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  cursor: pointer;
  transition: transform 0.3s ease;
}

.upload-progress {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  background: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 8px;
  font-size: 12px;
  z-index: 1;
}

.progress-bar {
  width: 100%;
  height: 4px;
  background: rgba(255, 255, 255, 0.3);
  border-radius: 2px;
  overflow: hidden;
  margin-bottom: 4px;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #5EB69C 0%, #27ba9b 100%);
  transition: width 0.3s ease;
}

.progress-text {
  display: block;
  text-align: center;
  font-size: 11px;
}

.image-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 15px;
  opacity: 0;
  transition: opacity 0.3s ease;
  z-index: 2;
}

.preview-item:hover .image-overlay {
  opacity: 1;
}

.remove-btn {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  border: none;
  background: rgba(231, 76, 60, 0.9);
  color: white;
}

.remove-btn:hover {
  background: #e74c3c;
  transform: scale(1.1);
}

.image-status {
  position: absolute;
  top: 8px;
  right: 8px;
  z-index: 2;
}

.status {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 11px;
  font-weight: 600;
}

.status.uploading {
  background: rgba(230, 162, 60, 0.9);
  color: white;
}

.status.success {
  background: rgba(82, 196, 26, 0.9);
  color: white;
}

.status.error {
  background: rgba(231, 76, 60, 0.9);
  color: white;
}

.upload-btn {
  width: 120px;
  height: 120px;
  border: 2px dashed var(--bd-card);
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  background: var(--bg-third);
}

.upload-btn:not(.uploading):hover {
  border-color: #5EB69C;
  background: rgba(94, 182, 156, 0.1);
  transform: translateY(-2px);
}

.upload-btn.uploading {
  cursor: not-allowed;
  opacity: 0.7;
}

.upload-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: var(--text-secondary);
}

.upload-content i {
  font-size: 32px;
  color: #5EB69C;
}

.upload-text {
  font-size: 14px;
  font-weight: 600;
}

.upload-hint {
  font-size: 11px;
  line-height: 1.3;
  text-align: center;
  color: var(--text-tertiary);
}

.upload-loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  color: #5EB69C;
}

.upload-loading i {
  font-size: 32px;
}

.upload-tips {
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 1.6;
  padding: 12px;
  background: var(--bg-third);
  border-radius: 8px;
}

.upload-tips p {
  margin: 6px 0;
  display: flex;
  align-items: flex-start;
  gap: 8px;
}

.upload-tips i {
  color: #5EB69C;
  margin-top: 2px;
  flex-shrink: 0;
}

/* 模态框按钮 */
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
  
  .product-info {
    flex-direction: column;
    text-align: center;
  }
  
  .product-img {
    width: 120px;
    height: 120px;
    margin: 0 auto;
  }
  
  .quantity-selector {
    flex-wrap: wrap;
  }
  
  .amount-controls {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }
  
  .image-upload {
    justify-content: center;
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