<template>
  <div class="my-address">
    <h3>收货地址</h3>
    <button class="newadd" @click="openAddDialog">
      <span class="iconfont icon-add"></span>
      新增收货地址
    </button>

    <!-- 地址列表 -->
    <div class="address-list">
      <div 
        v-for="address in addresses" 
        :key="address.id"
        class="main-content"
        :class="{ 'default-address': address.isDefault }"
      >
        <h3>{{ address.name }}</h3>
        <span class="del" @click="deleteAddress(address.id)">删除</span>
        
        <!-- 默认地址标签 -->
        <span v-if="address.isDefault" class="default-tag">默认地址</span>
        
        <div class="address-info">
          <ul>
            <li>
              收货人：<p>{{ address.name }}</p>
            </li>
            <li>
              所在地区：<p>{{ address.region }}</p>
            </li>
            <li>
              地址：<p>{{ address.detail }}</p>
            </li>
            <li>
              手机号：<p>{{ address.phone }}</p>
            </li>
          </ul>
          <a href="javascript:;" @click="setDefault(address.id)" v-if="!address.isDefault">
            设为默认
          </a>
          <a href="javascript:;" @click="editAddress(address)">编辑</a>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-if="addresses.length === 0" class="empty-state">
        <span class="iconfont icon-address"></span>
        <h4>暂无收货地址</h4>
        <p>您还没有添加任何收货地址</p>
      </div>
    </div>

    <!-- 添加/编辑地址对话框 -->
    <div v-if="showAddDialog" class="address-dialog">
      <div class="dialog-content">
        <h3>{{ editingAddress ? '编辑地址' : '新增收货地址' }}</h3>
        <form @submit.prevent="saveAddress">
          <div class="form-item">
            <label>收货人：</label>
            <el-input
              v-model="formData.name"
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
            />
          </div>
          
          <div class="form-item">
            <label>详细地址：</label>
            <el-input
              v-model="formData.detail"
              type="textarea"
              placeholder="请输入详细地址"
              :rows="3"
              required
            />
          </div>
          
          <div class="form-item">
            <label>手机号：</label>
            <el-input
              v-model="formData.phone"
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
          
          <div class="dialog-actions">
            <el-button @click="closeDialog" class="btn-cancel">取消</el-button>
            <el-button 
              type="primary" 
              @click="saveAddress" 
              class="btn-confirm"
              :loading="loading"
            >
              保存
            </el-button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, computed } from 'vue'
import { useAddressStore } from '@/stores/addressStore'
import { ElMessage, ElLoading } from 'element-plus'
import { regionData, codeToText, formatRegionFromCodes, parseRegionToCodes } from '@/utils/areaData'
import { useAuthStore } from '@/stores/authStore'
import { ElMessageBox } from 'element-plus'
import { requestUtils } from '@/utils/request'
const addressStore = useAddressStore()
const authStore=useAuthStore()
// 对话框显示状态
const showAddDialog = ref(false)
const editingAddress = ref(null)
const loading = ref(false)
const userId=computed(()=>{
  return authStore.userInfo?.id ||null
})
// 表单数据
const formData = reactive({
  userId:userId.value,
  id: null as number | null,
  name: '',
  selectedArea: [] as string[], // 选择的地区代码数组
  detail: '',
  phone: '',
  tag: '',
  isDefault: false
})

// 计算属性获取转换后的地址列表
const addresses = computed(() => addressStore.getTransformedAddressList())

onMounted(async () => {
  await loadAddresses()
})

// 加载地址列表
const loadAddresses = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  
  try {
    const success = await addressStore.fetchAddressList()
    if (!success) {
      ElMessage.error(addressStore.error || '加载地址列表失败')
    }
  } finally {
    loadingInstance.close()
  }
}

// 地区选择变化处理
const handleAreaChange = (value: string[]) => {
  console.log('选择的地区代码:', value)
  if (value && value.length === 3) {
    const regionStr = formatRegionFromCodes(value)
    console.log('转换后的地区字符串:', regionStr)
  }
}

// 打开添加地址对话框
const openAddDialog = () => {
  editingAddress.value = null
  resetForm()
  showAddDialog.value = true
}

// 编辑地址
const editAddress = (address: any) => {
  editingAddress.value = address
  
  // 解析地区字符串为代码数组
  const areaCodes = parseRegionToCodes(address.region)
  console.log('编辑地址地区解析:', {
    region: address.region,
    codes: areaCodes
  })
  
  Object.assign(formData, {
    // userId:userId.value,
    id: address.id,
    name: address.name,
    selectedArea: areaCodes,
    detail: address.detail,
    phone: address.phone,
    isDefault: address.isDefault,
    tag: address.tag || ''
  })
  
  showAddDialog.value = true
}

// 关闭对话框
const closeDialog = () => {
  showAddDialog.value = false
  editingAddress.value = null
  resetForm()
  addressStore.clearError()
}

// 重置表单
const resetForm = () => {
  Object.assign(formData, {
    userId:userId.value,
    id: null,
    name: '',
    selectedArea: [],
    detail: '',
    phone: '',
    tag: '',
    isDefault: false
  })
}

// 保存地址
const saveAddress = async () => {
  // 表单验证
  if (!formData.name.trim()) {
    ElMessage.error('请输入收货人姓名')
    return
  }
  
  if (formData.selectedArea.length !== 3) {
    ElMessage.error('请选择完整的省市区')
    return
  }
  
  if (!formData.detail.trim()) {
    ElMessage.error('请输入详细地址')
    return
  }
  
  if (!formData.phone.trim()) {
    ElMessage.error('请输入手机号码')
    return
  }
  
  // 简单的手机号格式验证
  const phoneRegex = /^1[3-9]\d{9}$/
  if (!phoneRegex.test(formData.phone)) {
    ElMessage.error('请输入正确的手机号码')
    return
  }

  loading.value = true
  try {
    // 构建保存数据，包含地区代码数组和转换后的地区字符串
    const saveData = {
      ...formData,
      userId: authStore.userInfo?.id || 0,  // 确保包含 userId
      selectedAreaCodes: formData.selectedArea,
      region: formatRegionFromCodes(formData.selectedArea)
    }
    
    let result
    if (editingAddress.value) {
      result = await addressStore.updateAddress(saveData)
    } else {
      result = await addressStore.addAddress(saveData)
    }
    
    if (result.success) {
      ElMessage.success(result.message)
      closeDialog()
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    ElMessage.error('操作失败，请重试')
  } finally {
    loading.value = false
  }
}

// 删除地址
const deleteAddress = async (id: number) => {
  await ElMessageBox.confirm('确定要删除这个地址吗？', '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })

  const result = await addressStore.deleteAddress(id)
  if (result.success) {
    ElMessage.success(result.message)
  } else {
    ElMessage.error(result.message)
  }
}

// 设为默认地址
const setDefault = async (id: number) => {
  const result = await addressStore.setDefaultAddress(id)
  if (result.success) {
    ElMessage.success(result.message)
  } else {
    ElMessage.error(result.message)
  }
}
</script>

<style scoped>
.my-address h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}
/* 保持原有的样式不变 */
.form-item {
  margin-bottom: 20px;
}

.form-item label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: var(--text-primary);
}

.dialog-actions {
  display: flex;
  justify-content: flex-end;
  margin-top: 30px;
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
/* 收货地址页面样式 */
.my-address {
  flex: 1;
  background: var(--bg-card);
  border-radius: 8px;
  /* box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  padding: 25px; */
}
/* 新增地址按钮 */
.newadd {
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 4px;
  padding: 12px 20px;
  font-size: 16px;
  cursor: pointer;
  transition: background 0.3s;
  margin-bottom: 25px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.newadd:hover {
  background: #1e9e85;
}

/* 地址列表 */
.address-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.main-content {
  border: 1px solid var(--bg-third);
  border-radius: 8px;
  padding: 20px;
  position: relative;
  transition: all 0.3s;
  background: var(--bg-third);
}

.main-content:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

/* 默认地址样式 */
.default-address {
  border-color: #27ba9b;
  background: var(--green-hover);
}

.default-tag {
  position: absolute;
  top: 20px;
  right: 60px;
  background: #27ba9b;
  color: white;
  padding: 2px 8px;
  border-radius: 3px;
  font-size: 12px;
}

.del {
  position: absolute;
  top: 20px;
  right: 20px;
  color: #ff6b6b;
  cursor: pointer;
  font-size: 14px;
}

.del:hover {
  text-decoration: underline;
}

.address-info ul {
  list-style: none;
  margin-bottom: 15px;
}

.address-info li {
  display: flex;
  margin-bottom: 8px;
  color: var(--text-secondary);
}

.address-info li p {
  margin-left: 10px;
  color: var(--text-primary);
}

.address-info a {
  color: #27ba9b;
  text-decoration: none;
  margin-right: 15px;
  font-size: 14px;
  cursor: pointer;
}

.address-info a:hover {
  text-decoration: underline;
}

/* 空状态样式 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
}

.empty-state .iconfont {
  font-size: 60px;
  margin-bottom: 15px;
  display: block;
}

.empty-state h4 {
  font-size: 18px;
  margin-bottom: 10px;
}

.empty-state p {
  font-size: 14px;
  margin-bottom: 20px;
}

/* 地址对话框样式 */
.address-dialog {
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
}

.dialog-content {
  background: var(--bg-card);
  border-radius: 8px;
  padding: 30px;
  width: 90%;
  max-width: 500px;
  max-height: 90vh;
  overflow-y: auto;
}

.dialog-content h3 {
  font-size: 20px;
  margin-bottom: 20px;
  color: var(--text-primary);
  text-align: center;
}



.form-item input,
.form-item textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid var(--green-hover);
  border-radius: 4px;
  font-size: 14px;
  transition: border-color 0.3s;
}

.form-item input:focus,
.form-item textarea:focus {
  outline: none;
  border-color: #27ba9b;
}

.form-item textarea {
  height: 80px;
  resize: vertical;
}

.checkbox-label {
  display: flex;
  align-items: center;
  cursor: pointer;
}

.checkbox-label input {
  width: auto;
  margin-right: 8px;
}



/* 响应式设计 */
@media (max-width: 768px) {
  .my-address {
    padding: 15px;
  }
  .my-address h3{
    display: none;
  }
  .address-info li {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .address-info li p {
    margin-left: 0;
    margin-top: 5px;
  }
  
  .dialog-content {
    padding: 20px;
    width: 95%;
  }
}
</style>