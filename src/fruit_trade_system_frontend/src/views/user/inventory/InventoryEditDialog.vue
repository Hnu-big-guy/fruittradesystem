<template>
  <el-dialog
    v-model="dialogVisible"
    :title="title"
    width="500px"
    @close="handleClose"
    class="inventory-dialog"
    :append-to-body="true"
    :lock-scroll="true"
  >
    <div class="edit-stock-dialog">
      <div class="product-preview">
        <img 
          :src="product.mainImage || defaultImage" 
          :alt="product.name" 
          class="preview-image"
        >
        <div class="preview-info">
          <h4>{{ product.name }}</h4>
          <p>商品编号: {{ product.productNo }}</p>
          <p>当前库存: {{ product.stock }}</p>
        </div>
      </div>
      
      <el-form ref="formRef" :model="formData" label-width="100px">
        <!-- 商品名称 -->
        <el-form-item 
          label="商品名称" 
          :rules="[{ required: true, message: '请输入商品名称' }]"
          prop="name"
        >
          <input
            v-model="formData.name"
            type="text"
            class="native-input"
            placeholder="请输入商品名称"
          />
        </el-form-item>
        
        <!-- 价格和库存在同一行 -->
        <div class="form-row">
          <el-form-item 
            label="价格" 
            :rules="[{ required: true, message: '请输入价格' }]"
            prop="price"
            class="form-item-half"
          >
            <input
              v-model="formData.price"
              type="number"
              min="0"
              step="0.01"
              class="native-input"
              placeholder="请输入价格"
            />
          </el-form-item>
          
          <el-form-item 
            label="库存" 
            :rules="[{ required: true, message: '请输入库存数量' }]"
            prop="stock"
            class="form-item-half"
          >
            <input
              v-model="formData.stock"
              type="number"
              min="0"
              step="1"
              class="native-input"
              placeholder="请输入数量"
            />
          </el-form-item>
        </div>
        
        <!-- 单位和重量在同一行 -->
        <div class="form-row">
          <el-form-item 
            label="单位" 
            :rules="[{ required: true, message: '请选择单位' }]"
            prop="unit"
            class="form-item-half"
          >
            <select
              v-model="formData.unit"
              class="native-select"
            >
              <option value="" disabled selected>请选择单位</option>
              <option value="斤">斤</option>
              <option value="公斤">公斤</option>
              <option value="个">个</option>
              <option value="箱">箱</option>
              <option value="盒">盒</option>
              <option value="袋">袋</option>
            </select>
          </el-form-item>
          
          <el-form-item 
            label="重量" 
            :rules="[{ required: true, message: '请输入重量' }]"
            prop="weight"
            class="form-item-half"
          >
            <input
              v-model="formData.weight"
              type="text"
              class="native-input"
              placeholder="kg"
            />
          </el-form-item>
        </div>
        
        <!-- 商品详情 -->
        <el-form-item 
          label="商品详情" 
          prop="detail"
        >
          <textarea
            v-model="formData.detail"
            class="native-textarea"
            placeholder="请输入商品详情描述"
            maxlength="500"
          ></textarea>
          <div class="word-count">{{ formData.detail.length }}/500</div>
        </el-form-item>
      </el-form>
    </div>
    
    <template #footer>
      <span class="dialog-footer">
        <el-button @click="handleClose" class="btn-cancel">取消</el-button>
        <el-button type="primary" @click="handleSubmit" :loading="loading" class="btn-confirm">
          保存
        </el-button>
      </span>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, computed, watch } from 'vue'
import { ElMessage } from 'element-plus'

const props = defineProps({
  visible: {
    type: Boolean,
    default: false
  },
  product: {
    type: Object,
    default: () => ({})
  },
  title: {
    type: String,
    default: '修改库存'
  }
})

const emit = defineEmits(['update:visible', 'submit'])

const defaultImage = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'
const loading = ref(false)
const formRef = ref()

const formData = reactive({
  name: '',
  stock: '',
  price: '',
  unit: '',
  weight: '',
  detail: ''
})

const dialogVisible = computed({
  get() {
    return props.visible
  },
  set(value) {
    emit('update:visible', value)
  }
})

// 监听product变化，更新formData
watch(() => props.product, (newProduct) => {
  if (newProduct) {
    formData.name = newProduct.name || ''
    formData.stock = newProduct.stock?.toString() || ''
    formData.price = newProduct.price?.toString() || ''
    formData.unit = newProduct.unit || ''
    formData.weight = newProduct.weight || ''
    formData.detail = newProduct.detail || ''
  }
}, { immediate: true, deep: true })

const handleClose = () => {
  emit('update:visible', false)
}

const handleSubmit = async () => {
  try {
    await formRef.value.validate()
    
    // 验证必填字段
    if (!formData.name.trim()) {
      ElMessage.error('请输入商品名称')
      return
    }
    
    if (!formData.stock) {
      ElMessage.error('请输入库存数量')
      return
    }
    
    if (!formData.price) {
      ElMessage.error('请输入价格')
      return
    }
    
    if (!formData.unit) {
      ElMessage.error('请选择单位')
      return
    }
    
    if (!formData.weight) {
      ElMessage.error('请输入重量')
      return
    }

    // 验证库存和价格是否为有效数字
    const stockNum = Number(formData.stock)
    const priceNum = Number(formData.price)
    
    if (isNaN(stockNum) || stockNum < 0) {
      ElMessage.error('请输入有效的库存数量')
      return
    }

    if (isNaN(priceNum) || priceNum < 0) {
      ElMessage.error('请输入有效的价格')
      return
    }

    loading.value = true
    
    // 构建更新数据，包含商品编号和商家ID
    const updateData = {
      id: props.product.id,
      productNo: props.product.productNo, // 商品编号
      sellerId: props.product.sellerId,   // 商家ID
      quality:props.product.quality,
      name: formData.name,
      stock: stockNum,
      price: priceNum,
      unit: formData.unit,
      weight: formData.weight,
      detail: formData.detail,
      description: props.product.description || '',
      type: props.product.type || '',
      mainImage: props.product.mainImage || defaultImage,
      detailImages: props.product.detailImages || [],
      status: props.product.status || 1
    }
    
    emit('submit', updateData)
    handleClose()
  } catch (error) {
    console.error('表单验证失败:', error)
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.edit-stock-dialog {
  padding: 10px 0;
  max-height: 60vh; /* 限制最大高度 */
  overflow-y: auto; /* 添加滚动条 */
}

/* 自定义对话框的滚动条样式 */
.inventory-edit-dialog :deep(.el-dialog__body) {
  padding: 20px 20px 0 20px; /* 调整内边距 */
  max-height: 65vh; /* 根据对话框高度调整 */
}

/* 为对话框内容添加滚动条样式 */
.edit-stock-dialog::-webkit-scrollbar {
  width: 8px;
}

.edit-stock-dialog::-webkit-scrollbar-track {
  background: var(--bg-third);
  border-radius: 4px;
}

.edit-stock-dialog::-webkit-scrollbar-thumb {
  background: #5EB69C;
  border-radius: 4px;
}

.edit-stock-dialog::-webkit-scrollbar-thumb:hover {
  background: #4CAF89;
}
/* 自定义 Element UI 对话框的样式 */
.inventory-dialog :deep(.el-dialog__body) {
  max-height: 60vh;
  overflow-y: auto;
}

/* 自定义滚动条样式 */
.inventory-dialog :deep(.el-dialog__body)::-webkit-scrollbar {
  width: 8px;
}

.inventory-dialog :deep(.el-dialog__body)::-webkit-scrollbar-track {
  background: var(--bg-third);
  border-radius: 4px;
}

.inventory-dialog :deep(.el-dialog__body)::-webkit-scrollbar-thumb {
  background: #5EB69C;
  border-radius: 4px;
}

.inventory-dialog :deep(.el-dialog__body)::-webkit-scrollbar-thumb:hover {
  background: #4CAF89;
}
.product-preview {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 25px;
  padding: 20px;
  background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  border-radius: 10px;
  border: 1px solid #eaeaea;
}

.preview-image {
  width: 100px;
  height: 100px;
  object-fit: cover;
  border-radius: 8px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  border: 2px solid white;
}

.preview-info h4 {
  margin: 0 0 8px 0;
  color: #333;
  font-size: 18px;
  font-weight: 600;
  line-height: 1.4;
}

.preview-info p {
  margin: 4px 0;
  color: #666;
  font-size: 14px;
  font-weight: 500;
}

.preview-info p:last-child {
  color: #27ba9b;
  font-weight: 600;
}
.btn-cancel {
  background: #f8f9fa;
  color: #666;
  border: 1px solid #ddd;
}

.btn-cancel:hover {
  background: #e5f3ef;
  color: #27ba9b;
}

.btn-confirm {
  background: #27ba9b;
  color: #fff;
  border: none;
}

.btn-confirm:hover {
  background: #1e9e85;
}
/* 原生输入框样式 */
.native-input {
  width: 100%;
  height: 40px;
  padding: 0 12px;
  font-size: 14px;
  color: #606266;
  background-color: #fff;
  border: 1px solid #dcdfe6;
  border-radius: 4px;
  outline: none;
  transition: border-color 0.3s;
  box-sizing: border-box;
}

.native-input:focus {
  border-color: #409eff;
  box-shadow: 0 0 0 2px rgba(64, 158, 255, 0.1);
}

.native-input::placeholder {
  color: #c0c4cc;
}

/* 去除数字输入框的默认箭头 */
.native-input[type="number"]::-webkit-inner-spin-button,
.native-input[type="number"]::-webkit-outer-spin-button {
  -webkit-appearance: none;
  margin: 0;
}


/* 原生下拉框样式 */
.native-select {
  width: 100%;
  height: 40px;
  padding: 0 12px;
  font-size: 14px;
  color: #606266;
  background-color: #fff;
  border: 1px solid #dcdfe6;
  border-radius: 4px;
  outline: none;
  transition: border-color 0.3s;
  cursor: pointer;
  box-sizing: border-box;
  appearance: none;
  background-image: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath fill='%23666' d='M7 10l5 5 5-5z'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 10px center;
  background-size: 16px;
}

.native-select:focus {
  border-color: #409eff;
  box-shadow: 0 0 0 2px rgba(64, 158, 255, 0.1);
}

.native-select option {
  padding: 8px;
}

.native-select option[value=""][disabled] {
  color: #c0c4cc;
}

/* 原生文本域样式 */
.native-textarea {
  width: 100%;
  min-height: 80px;
  padding: 12px;
  font-size: 14px;
  color: #606266;
  background-color: #fff;
  border: 1px solid #dcdfe6;
  border-radius: 4px;
  outline: none;
  transition: border-color 0.3s;
  resize: vertical;
  box-sizing: border-box;
  font-family: inherit;
}

.native-textarea:focus {
  border-color: #409eff;
  box-shadow: 0 0 0 2px rgba(64, 158, 255, 0.1);
}

.native-textarea::placeholder {
  color: #c0c4cc;
}

/* 字数统计 */
.word-count {
  text-align: right;
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
}

/* 表单布局调整 */
.form-row {
  display: flex;
  gap: 20px;
}

.form-item-half {
  flex: 1;
  margin-bottom: 0;
}

.form-item-half:deep(.el-form-item__content) {
  width: 100%;
}

/* 调整表单样式 */
:deep(.el-form-item) {
  margin-bottom: 20px;
}

/* 响应式调整 */
@media (max-width: 520px) {
  .form-row {
    flex-direction: column;
    gap: 0;
  }
  
  .product-preview {
    flex-direction: column;
    text-align: center;
    gap: 15px;
  }
  
  .preview-image {
    width: 120px;
    height: 120px;
  }
}
</style>