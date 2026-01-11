<template>
  <el-dialog
    v-model="showDialog"
    :title="editingAddress ? '编辑地址' : '新增收货地址'"
    width="500px"
    class="address-dialog"
  >
    <div class="dialog-content">
      <form @submit.prevent="handleSave">
        <div class="form-item">
          <label>收货人：</label>
          <el-input
            v-model="formData.receiverName"
            placeholder="请输入收货人姓名"
            clearable
            required
          />
        </div>
        
        <div class="form-item">
          <label>所在地区：</label>
          <el-cascader
            v-model="formData.selectedArea"
            :options="regionData"
            @change="handleAreaChange"
            placeholder="请选择省市区"
            style="width: 100%"
            clearable
            :props="{ value: 'value', label: 'label', children: 'children' }"
          />
        </div>
        
        <div class="form-item">
          <label>详细地址：</label>
          <el-input
            v-model="formData.detailAddress"
            type="textarea"
            placeholder="请输入详细地址"
            :rows="3"
            required
          />
        </div>
        
        <div class="form-item">
          <label>手机号：</label>
          <el-input
            v-model="formData.receiverPhone"
            placeholder="请输入手机号码"
            maxlength="11"
            clearable
            required
          />
        </div>
        
        <div class="form-item">
          <label>地址标签：</label>
          <el-input
            v-model="formData.tag"
            placeholder="如：家、公司、学校（可选）"
            maxlength="20"
            clearable
          />
        </div>
        
        <div class="form-item">
          <el-checkbox v-model="formData.isDefault">
            设为默认地址
          </el-checkbox>
        </div>
      </form>
    </div>

    <template #footer>
      <div class="dialog-footer">
        <el-button @click="handleClose" class="btn-cancel">取消</el-button>
        <el-button 
          type="primary" 
          @click="handleSave" 
          class="btn-confirm"
          :loading="loading"
        >
          保存
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { ElMessage } from 'element-plus'
import { regionData, codeToText, formatRegionFromCodes, parseRegionToCodes } from '@/utils/areaData'

const props = defineProps({
  modelValue: {
    type: Boolean,
    default: false
  },
  editingAddress: {
    type: Object,
    default: null
  }
})

const emit = defineEmits(['update:modelValue', 'save', 'close'])

const loading = ref(false)

// 表单数据结构 - 与 AddressDTO 保持一致
const formData = reactive({
  id: undefined,
  receiverName: '',
  selectedArea: [], // 地区代码数组 [省代码, 市代码, 区代码]
  detailAddress: '',
  receiverPhone: '',
  tag: '',
  isDefault: false
})

const showDialog = ref(false)

// 监听props变化
watch(() => props.modelValue, (newVal) => {
  showDialog.value = newVal
  if (newVal) {
    resetForm()
    if (props.editingAddress) {
      loadEditingAddress()
    }
  }
})

// 监听对话框显示状态
watch(showDialog, (newVal) => {
  emit('update:modelValue', newVal)
})

// 加载编辑地址数据
const loadEditingAddress = () => {
  const address = props.editingAddress
  console.log('加载编辑地址数据:', address)
  
  if (address) {
    // 填充基本字段
    formData.id = address.id
    formData.receiverName = address.name || address.receiverName || ''
    formData.detailAddress = address.detail || address.detailAddress || ''
    formData.receiverPhone = address.phone || address.receiverPhone || ''
    formData.tag = address.tag || ''
    formData.isDefault = address.isDefault === true || address.isDefault === 1
    
    // 处理地区信息
    if (address.region) {
      // 解析地区字符串，例如 "广东省 广州市 天河区"
      const areaCodes = parseRegionToCodes(address.region)
      console.log('解析出的地区代码:', areaCodes, '从地区字符串:', address.region)
      formData.selectedArea = areaCodes
    }
    
    console.log('加载后的表单数据:', formData)
  }
}

// 地区选择变化
const handleAreaChange = (value) => {
  console.log('选择的地区代码:', value)
  // 不需要额外处理，formData.selectedArea 会自动更新
}

// 保存地址
const handleSave = async () => {
  // 表单验证
  if (!formData.receiverName.trim()) {
    ElMessage.error('请输入收货人姓名')
    return
  }
  
  if (formData.selectedArea.length !== 3) {
    ElMessage.error('请选择完整的省市区')
    return
  }
  
  if (!formData.detailAddress.trim()) {
    ElMessage.error('请输入详细地址')
    return
  }
  
  if (!formData.receiverPhone.trim()) {
    ElMessage.error('请输入手机号码')
    return
  }
  
  // 手机号格式验证
  const phoneRegex = /^1[3-9]\d{9}$/
  if (!phoneRegex.test(formData.receiverPhone)) {
    ElMessage.error('请输入正确的手机号码')
    return
  }

  loading.value = true
  try {
    // 构建保存数据 - 与 AddressDTO 保持一致
    const saveData = {
      id: formData.id,
      receiverName: formData.receiverName.trim(),
      receiverPhone: formData.receiverPhone.trim(),
      // 使用 formatRegionFromCodes 将代码数组转换为地区字符串
      region: formatRegionFromCodes(formData.selectedArea),
      detailAddress: formData.detailAddress.trim(),
      isDefault: formData.isDefault,
      tag: formData.tag?.trim() || undefined
    }
    
    console.log('保存地址数据:', saveData)
    emit('save', saveData)
  } catch (error) {
    console.error('保存地址失败:', error)
    ElMessage.error('操作失败，请重试')
  } finally {
    loading.value = false
  }
}

// 关闭对话框
const handleClose = () => {
  emit('close')
  showDialog.value = false
}

// 重置表单
const resetForm = () => {
  Object.assign(formData, {
    id: undefined,
    receiverName: '',
    selectedArea: [],
    detailAddress: '',
    receiverPhone: '',
    tag: '',
    isDefault: false
  })
}
</script>

<style scoped>
.dialog-content {
  padding: 0;
}

.form-item {
  margin-bottom: 20px;
}

.form-item label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: var(--text-primary);
}

.dialog-footer {
  display: flex;
  gap: 15px;
  justify-content: flex-end;
}

.btn-cancel {
  background: #f8f9fa;
  color: #666;
  border: 1px solid #ddd;
}

.btn-cancel:hover {
  background: #e9ecef;
}

.btn-confirm {
  background: #27ba9b;
  color: white;
  border: none;
}

.btn-confirm:hover {
  background: #1e9e85;
}
</style>