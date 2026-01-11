<template>
  <div class="myshop-wrapper">
    <h3 class="myheader">我的店铺</h3>
    
    <!-- 店铺头部信息 -->
    <div class="shop-header">
      <div class="shop-basic-info">
        <div class="shop-avatar">
          <img :src="getShopAvatar" :alt="shopData.shopName || userInfo.username" />
        </div>
        <div class="shop-info">
          <div class="shop-name-wrapper">
            <h1 class="shop-name">{{ shopData.shopName || userInfo.username + '的小店' }}</h1>
            
            <!-- 根据认证状态显示不同按钮 -->
            <template v-if="isAuthenticated">
              <button
                class="edit-shop-btn"
                @click="openEditShopModal"
                title="编辑店铺信息"
              >
                <i class="fas fa-edit"></i> 编辑店铺
              </button>
            </template>
            <template v-else>
              <button
                class="auth-btn"
                @click="openLicenseModal"
                title="去认证"
              >
                <i class="fas fa-id-card"></i> 去认证
              </button>
            </template>
          </div>
          
          <!-- 店铺描述 -->
          <div class="shop-slogan" :class="{ 'auth-prompt': !isAuthenticated }">
            <i class="fas fa-quote-left"></i>
            <span v-if="isAuthenticated">{{ shopData.slogan || '快来完善你的店铺描述吧！' }}</span>
            <span v-else>
              {{ getAuthPrompt }}
            </span>
          </div>
          
          <!-- 店铺统计信息 -->
          <div class="shop-stats" v-if="isAuthenticated">
            <div class="stat-item">
              <span class="stat-value">{{ products.length }}</span>
              <span class="stat-label">在售商品</span>
            </div>
            <div class="stat-item">
              <span class="stat-value">{{ totalSales }}</span>
              <span class="stat-label">累计销量</span>
            </div>
          </div>
          
          <!-- 认证状态显示 -->
          <div class="auth-status" v-if="!isAuthenticated">
            <div class="status-item">
              <span class="status-label">用户状态：</span>
              <span class="status-value" :class="getUserStatusClass">
                {{ getUserStatusText }}
              </span>
            </div>
            <div class="status-item">
              <span class="status-label">认证状态：</span>
              <span class="status-value" :class="getLicenseStatusClass">
                {{ getLicenseStatusText }}
              </span>
            </div>
            <div v-if="verifyData.rejectReason" class="reject-reason">
              <i class="fas fa-exclamation-circle"></i>
              <span>拒绝原因：{{ verifyData.rejectReason }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 商品管理区域（仅认证用户显示） -->
    <div v-if="isAuthenticated" class="product-management">
      <!-- 原有商品管理代码保持不变 -->
      <div class="section-header">
        <h2 class="section-title">商品管理</h2>
        <div class="section-actions">
          <button class="add-product-btn" @click="goToAddProduct">
            <i class="fas fa-plus"></i> 添加新商品
          </button>
        </div>
      </div>

      <!-- 加载状态 -->
      <div v-if="loading" class="loading-container">
        <i class="fas fa-spinner fa-spin"></i> 加载中...
      </div>

      <!-- 错误状态 -->
      <div v-else-if="error" class="error-container">
        <div class="error-message">
          <i class="fas fa-exclamation-circle"></i>
          <span>{{ error }}</span>
        </div>
        <button class="retry-btn" @click="loadProducts">重试</button>
      </div>

      <!-- 商品列表 -->
      <div v-else-if="filteredProducts.length > 0" class="product-grid">
        <div 
          v-for="product in filteredProducts" 
          :key="product.id" 
          class="product-card"
        >
          <div class="product-image" @click="goToProductDetail(product.id)">
            <img 
              :src="product.mainImage || defaultImage" 
              :alt="product.name"
              @error="handleImageError"
            />
            <!-- 商品标签 -->
            <div v-if="product.tag" class="product-tag" :class="getTagClass(product.tag)">
              {{ product.tag }}
            </div>
          </div>
          <div class="product-info">
            <h3 class="product-name">{{ product.name }}</h3>
            <div class="product-details">
              <div class="product-price">
                <span class="price-label">价格：</span>
                <span class="price-value">¥{{ product.price }}</span>
              </div>
              <div class="product-stock">
                <span class="stock-label">库存：</span>
                <span class="stock-value">{{ product.stock }}</span>
              </div>
              <div class="product-rating">
                <span class="rating-label">星级：</span>
                <el-rate
                  v-model="product.rating"
                  disabled
                  show-score
                  text-color="#ff9900"
                  score-template="{value}"
                  class="rating-stars"
                />
              </div>
            </div>
            <div class="product-actions">
              <button 
                class="edit-inventory-btn"
                @click="openEditInventoryDialog(product)"
              >
                <i class="fas fa-edit"></i> 修改
              </button>
              <button 
                class="view-detail-btn"
                @click="goToDelete(product.id)"
              >
                <i class="fas fa-eye"></i> 删除
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- 空状态 -->
      <div v-else class="empty-state">
        <div class="empty-icon">
          <i class="fas fa-box-open"></i>
        </div>
        <p class="empty-text">暂无商品，快去添加第一个商品吧！</p>
      </div>
    </div>

    <!-- 未认证用户显示认证提示 -->
    <div v-else class="auth-required-section">
      <div class="auth-card">
        <div class="auth-icon">
          <i class="fas fa-id-card"></i>
        </div>
        <div class="auth-content">
          <h3>店铺认证</h3>
          <p>您需要完成营业执照认证才能使用商品管理功能</p>
          <div class="auth-features">
            <div class="feature-item">
              <i class="fas fa-check-circle"></i>
              <span>上传和销售商品</span>
            </div>
            <div class="feature-item">
              <i class="fas fa-check-circle"></i>
              <span>查看销售统计</span>
            </div>
            <div class="feature-item">
              <i class="fas fa-check-circle"></i>
              <span>管理商品库存</span>
            </div>
          </div>
          <button class="auth-action-btn" @click="openLicenseModal">
            <i class="fas fa-upload"></i>
            {{ getAuthButtonText }}
          </button>
          <p class="auth-tips">
            <i class="fas fa-info-circle"></i>
            认证审核通常需要1-3个工作日，请耐心等待
          </p>
        </div>
      </div>
    </div>

    <!-- 编辑店铺信息模态框 -->
    <div class="edit-shop-modal" v-if="showEditShopModal">
      <div class="modal-overlay" @click="closeEditShopModal"></div>
      <div class="modal-content">
        <div class="modal-header">
          <h3>编辑店铺信息</h3>
          <button class="close-btn" @click="closeEditShopModal">
            <i class="fas fa-times"></i>
          </button>
        </div>
        <div class="modal-body">
          <form @submit.prevent="handleSaveShopInfo">
            <div class="form-group">
              <label for="shopName">店铺名称</label>
              <input
                type="text"
                id="shopName"
                v-model="editForm.shopName"
                placeholder="请输入店铺名称"
                maxlength="50"
              />
            </div>
            <div class="form-group">
              <label for="shopSlogan">店铺描述</label>
              <textarea
                id="shopSlogan"
                v-model="editForm.slogan"
                placeholder="请输入店铺简介或特色描述"
                rows="4"
                maxlength="200"
              ></textarea>
              <div class="char-count">{{ editForm.slogan.length }}/200</div>
            </div>
            <div class="form-actions">
              <el-button  class="cancel-btn" @click="closeEditShopModal">
                取消
              </el-button>
              <el-button type="primary" @click="handleSaveShopInfo" class="save-btn" :disabled="!editForm.shopName.trim()">
                保存
              </el-button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- 营业执照上传模态框 -->
    <LicenseUploadModal
      v-model:show="showLicenseModal"
      :verify-data="verifyData"
      @close="closeLicenseModal"
      @success="handleLicenseSuccess"
    />

    <!-- 编辑库存模态框 -->
    <InventoryEditDialog
      v-model:visible="showEditInventoryDialog"
      :product="selectedProduct"
      @submit="handleUpdateInventory"
    />
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { useAuthStore } from '@/stores/authStore'
import { fruitApi } from '@/apis/fruit'
import { userApi } from '@/apis/user'
import InventoryEditDialog from '@/views/user/inventory/InventoryEditDialog.vue'
import LicenseUploadModal from './LicenseUploadModal.vue'
import { ElMessageBox } from 'element-plus'
import { requestUtils } from '@/utils/request'

const router = useRouter()
const authStore = useAuthStore()

// 新增：认证状态数据
const verifyData = ref({
  verified: false,
  licenseStatus: 0, // 0-未提交，1-审核中，2-审核通过，3-审核拒绝
  rejectReason: null,
  userStatus: 2 // 0-封禁，1-正常，2-未认证
})

const showLicenseModal = ref(false)
const showSuccessToast = ref(false)

// 原有响应式数据保持不变
const loading = ref(false)
const error = ref('')
const searchKeyword = ref('')
const showEditShopModal = ref(false)
const showEditInventoryDialog = ref(false)

// 店铺数据
const shopData = reactive({
  id: null,
  shopName: '',
  slogan: '',
  avatar: ''
})

// 编辑表单数据
const editForm = reactive({
  shopName: '',
  slogan: ''
})

// 商品数据
const products = ref([])
const selectedProduct = ref({})
const totalSales = ref(0)

// 默认图片
const defaultImage = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'

// 计算属性
const userInfo = computed(() => {
  return authStore.userInfo || {}
})

const getShopAvatar = computed(() => {
  if (shopData.avatar) {
    return shopData.avatar
  }
  if (userInfo.value.avatar) {
    return userInfo.value.avatar
  }
  return defaultImage
})

// 认证相关计算属性
const isAuthenticated = computed(() => {
  return verifyData.value.verified || 
    (verifyData.value.userStatus === 1 && verifyData.value.licenseStatus === 2)
})

const canReapply = computed(() => {
  return verifyData.value.licenseStatus === 3 // 审核拒绝时可以重新申请
})

const getAuthPrompt = computed(() => {
  const { licenseStatus } = verifyData.value
  switch (licenseStatus) {
    case 0:
      return '请先完成营业执照认证，解锁更多店铺功能'
    case 1:
      return '营业执照审核中，请耐心等待...'
    case 2:
      return '认证成功！可以开始管理您的商品了'
    case 3:
      return '认证未通过，请重新提交营业执照'
    default:
      return '请完成店铺认证'
  }
})

const getAuthButtonText = computed(() => {
  const { licenseStatus } = verifyData.value
  switch (licenseStatus) {
    case 0:
      return '立即认证'
    case 1:
      return '查看审核状态'
    case 3:
      return '重新认证'
    default:
      return '去认证'
  }
})

const getUserStatusText = computed(() => {
  const { userStatus } = verifyData.value
  switch (userStatus) {
    case 0: return '封禁'
    case 1: return '正常'
    case 2: return '未认证'
    default: return '未知'
  }
})

const getUserStatusClass = computed(() => {
  const { userStatus } = verifyData.value
  switch (userStatus) {
    case 0: return 'status-banned'
    case 1: return 'status-normal'
    case 2: return 'status-pending'
    default: return ''
  }
})

const getLicenseStatusText = computed(() => {
  const { licenseStatus } = verifyData.value
  switch (licenseStatus) {
    case 0: return '未提交'
    case 1: return '审核中'
    case 2: return '已通过'
    case 3: return '已拒绝'
    default: return '未知'
  }
})

const getLicenseStatusClass = computed(() => {
  const { licenseStatus } = verifyData.value
  switch (licenseStatus) {
    case 0: return 'status-pending'
    case 1: return 'status-reviewing'
    case 2: return 'status-approved'
    case 3: return 'status-rejected'
    default: return ''
  }
})

const filteredProducts = computed(() => {
  if (!searchKeyword.value.trim()) {
    return products.value
  }
  
  const keyword = searchKeyword.value.toLowerCase()
  return products.value.filter(product =>
    product.name.toLowerCase().includes(keyword) ||
    (product.description && product.description.toLowerCase().includes(keyword))
  )
})

// 方法
// 加载认证状态
const loadVerifyStatus = async () => {
  try {
    // 清除认证状态相关的缓存，确保获取最新数据
    requestUtils.clearCacheForUrl('/user/verify-status')
    
    const response = await userApi.getVertifyStatus()
    if (response.code === 1 && response.data) {
      verifyData.value = {
        verified: response.data.verified,
        licenseStatus: response.data.licenseStatus,
        rejectReason: response.data.rejectReason,
        userStatus: response.data.userStatus
      }
      
      // 检查是否刚刚认证通过（第一次查看）
      const previousStatus = localStorage.getItem('previousLicenseStatus')
      const currentStatus = response.data.licenseStatus
      
      if (previousStatus === '1' && currentStatus === 2) {
        showSuccessToast.value = true
        ElMessage.success({
          message: '恭喜！您的营业执照已通过审核',
          duration: 5000
        })
      }
      
      // 保存当前状态
      localStorage.setItem('previousLicenseStatus', currentStatus.toString())
    }
  } catch (error) {
    console.error('获取认证状态失败:', error)
    // 可以在这里添加重试逻辑
  }
}

// 打开营业执照模态框
const openLicenseModal = () => {
  loadVerifyStatus().finally(() => {
    showLicenseModal.value = true
  })
}

// 关闭营业执照模态框
const closeLicenseModal = () => {
  showLicenseModal.value = false
}

// 营业执照提交成功处理
const handleLicenseSuccess = async () => {
  try {
    // 乐观更新：立即显示为审核中状态
    verifyData.value = {
      ...verifyData.value,
      licenseStatus: 1, // 审核中
      verified: false
    }
    // 关闭模态框
    closeLicenseModal()
    
    // 延迟一段时间后重新获取实际状态
    setTimeout(async () => {
      await loadVerifyStatus()
    }, 2000)
    
  } catch (error) {
    console.error('处理营业执照成功事件失败:', error)
    ElMessage.error('状态更新失败，请刷新页面查看')
  }
}

// 初始化店铺数据
const initShopData = () => {
  if (userInfo.value) {
    shopData.id = userInfo.value.id
    shopData.shopName = userInfo.value.shopName || ''
    shopData.slogan = userInfo.value.slogan || ''
    shopData.avatar = userInfo.value.avatar || ''
    
    // 初始化编辑表单数据
    editForm.shopName = shopData.shopName
    editForm.slogan = shopData.slogan
  }
}

// 加载商品列表（仅认证用户可加载）
const loadProducts = async () => {
  if (!isAuthenticated.value) {
    products.value = []
    return
  }
  
  loading.value = true
  error.value = ''
  
  try {
    const sellerId = userInfo.value.id
    if (!sellerId) {
      error.value = '用户未登录'
      return
    }
    
    const response = await fruitApi.getFruitsBySellerId(sellerId)
    if (response.code === 1 && response.data) {
      products.value = Array.isArray(response.data) ? response.data : []
      
      // 格式化商品数据 - 修复 price 类型问题
      products.value.forEach(product => {
        // 确保 price 是数字类型，然后格式化为两位小数
        const priceNum = Number(product.price)
        product.price = !isNaN(priceNum) ? priceNum.toFixed(2) : '0.00'
        
        // 确保 rating 和 stock 是数字类型
        product.rating = Number(product.rating) || 0
        product.stock = Number(product.stock) || 0
        product.quality = product.quality || 'good'
        product.tag = getProductTag(product)
        product.mainImage = product.mainImage || defaultImage

      })
      
      // 计算总销量 - 确保 sales 是数字类型
      totalSales.value = products.value.reduce((sum, product) => {
        const sales = Number(product.sales) || 0
        return sum + sales
      }, 0)
    } else {
      error.value = response.msg || '加载商品列表失败'
      products.value = []
    }
  } catch (err) {
    error.value = '加载商品列表失败，请重试'
    console.error('加载商品列表失败:', err)
    products.value = []
  } finally {
    loading.value = false
  }
}

const getProductTag = (product) => {
  if (product.isHot) return "热销"
  if (product.isNew) return "新品"
  if (product.isDiscount) return "特价"
  if (product.rating >= 4.5) return "爆款"
  return ""
}

const getTagClass = (tag) => {
  const tagClassMap = {
    '热销': 'hot',
    '新品': 'new',
    '特价': 'discount',
    '爆款': 'popular'
  }
  return tagClassMap[tag] || ''
}

const handleImageError = (event) => {
  event.target.src = defaultImage
}

const handleSearch = () => {
  // 搜索逻辑已经在计算属性中处理
}

const openEditShopModal = () => {
  // 确保表单数据是最新的
  editForm.shopName = shopData.shopName
  editForm.slogan = shopData.slogan
  showEditShopModal.value = true
}

const closeEditShopModal = () => {
  showEditShopModal.value = false
}

const handleSaveShopInfo = async () => {
  try {
    if (!editForm.shopName.trim()) {
      ElMessage.error('请输入店铺名称')
      return
    }
    
    const updateData = {
      id: shopData.id,
      shopName: editForm.shopName,
      slogan: editForm.slogan
    }
    
    const response = await authStore.updateUserInfo(updateData)
    
    if (response.success) {
      // 更新本地数据
      shopData.shopName = editForm.shopName
      shopData.slogan = editForm.slogan
      
      // 更新用户信息
      await authStore.fetchUserInfo()
      
      ElMessage.success('店铺信息更新成功！')
      closeEditShopModal()
    } else {
      ElMessage.error(`更新失败：${response.message}`)
    }
  } catch (error) {
    console.error('更新店铺信息失败:', error)
    ElMessage.error('更新失败，请稍后重试')
  }
}

const openEditInventoryDialog = (product) => {
  selectedProduct.value = { ...product }
  showEditInventoryDialog.value = true
}

const handleUpdateInventory = async (updateData) => {
  try {
    // 确保发送给后端的数据类型正确
    const formattedUpdateData = {
      ...updateData,
      price: Number(updateData.price) || 0,
      stock: Number(updateData.stock) || 0
    }
    
    const response = await fruitApi.updateFruit(formattedUpdateData)
    
    if (response.code === 1) {
      ElMessage.success('商品信息更新成功')
      
      // 更新本地商品列表
      const index = products.value.findIndex(p => p.id === updateData.id)
      if (index !== -1) {
        // 格式化价格显示
        const priceNum = Number(updateData.price)
        products.value[index].price = !isNaN(priceNum) ? priceNum.toFixed(2) : '0.00'
        
        products.value[index].stock = Number(updateData.stock) || 0
        products.value[index].name = updateData.name
      }
    } else {
      ElMessage.error(response.msg || '更新失败')
    }
  } catch (err) {
    console.error('更新商品信息失败:', err)
    ElMessage.error('更新失败，请重试')
  }
}

const goToProductDetail = (productId) => {
  router.push(`/detail/${productId}`)
}
const goToDelete=async (id)=>{
  try {
    await ElMessageBox.confirm(`确定要删除商品吗？删除后无法恢复`, '提示', {
      type: 'warning'
    })
    
    const response = await fruitApi.deleteFruit(id)
    
    if (response.code === 1) {
      ElMessage.success('商品删除成功')
      
      // 从本地列表中移除
      const index = products.value.findIndex(p => p.id === id)
      if (index !== -1) {
        products.value.splice(index, 1)
      }
    } else {
      ElMessage.error(response.msg || '商品删除失败')
    }
  } catch (error) {
    if (error === 'cancel') {
      // 用户取消操作
    } else {
      console.error('删除商品失败:', error)
      ElMessage.error('删除商品失败，请重试')
    }
  }
}
const goToAddProduct = () => {
  router.push('/sell')
}

// 生命周期
onMounted(async () => {
  if (!authStore.isLoggedIn) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }
  
  initShopData()
  
  // 加载认证状态
  await loadVerifyStatus()
  
  // 根据认证状态决定是否加载商品
  if (isAuthenticated.value) {
    await loadProducts()
  }
})
// 监听认证状态变化
watch(isAuthenticated, async (newVal) => {
  if (newVal) {
    // 认证通过后加载商品列表
    await loadProducts()
  }
})
</script>

<style scoped>
.myshop-wrapper {
  min-height: 100vh;
  background-color: transparent;
}
.myshop-wrapper .myheader {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}
/* 店铺头部样式 */
.shop-header {
  background-color: var(--bg-card);
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 30px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.shop-basic-info {
  display: flex;
  gap: 25px;
  align-items: flex-start;
}

.shop-avatar {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  overflow: hidden;
  border: 4px solid #27ba9b;
  flex-shrink: 0;
}

.shop-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.shop-info {
  flex: 1;
}

.shop-name-wrapper {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 15px;
  flex-wrap: wrap;
}

.shop-name {
  font-size: 2rem;
  font-weight: bold;
  color: var(--text-primary);
  margin: 0;
}

.edit-shop-btn {
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  padding: 10px 20px;
  font-size: 0.95rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.edit-shop-btn:hover {
  background: #1e9e85;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
}

.shop-slogan {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  margin-bottom: 25px;
  color: #666;
  font-style: italic;
  font-size: 1.05rem;
  line-height: 1.6;
  max-width: 800px;
  padding: 15px;
  background-color: #f8f9fa;
  border-radius: 8px;
}

.shop-slogan i {
  color: #27ba9b;
  font-size: 1rem;
  margin-top: 2px;
}

.shop-stats {
  display: flex;
  gap: 40px;
  padding-top: 15px;
  border-top: 1px solid #eee;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.stat-value {
  font-size: 2rem;
  font-weight: bold;
  color: #27ba9b;
  margin-bottom: 5px;
}

.stat-label {
  font-size: 0.9rem;
  color: #666;
}

/* 商品管理区域 */
.product-management {
  background-color: var(--bg-card);
  border-radius: 12px;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid var(--bd-card);
}

.section-title {
  font-size: 1.5rem;
  font-weight: bold;
  color: var(--text-primary);
  margin: 0;
}

.section-actions {
  display: flex;
  gap: 15px;
}

.add-product-btn {
  background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
  color: white;
  border: none;
  border-radius: 6px;
  padding: 10px 20px;
  font-size: 0.95rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.add-product-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(39, 186, 155, 0.4);
}

/* 搜索框 */
.search-box {
  display: flex;
  gap: 10px;
  margin-bottom: 25px;
}

.search-input {
  flex: 1;
  padding: 12px 15px;
  border: 1px solid var(--bd-card);
  border-radius: 6px;
  font-size: 0.95rem;
  color: var(--text-primary);
  background: var(--bg-primary);
  transition: border-color 0.3s;
}

.search-input:focus {
  outline: none;
  border-color: #27ba9b;
}

.search-btn {
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  padding: 12px 20px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.search-btn:hover {
  background: #1e9e85;
}

/* 加载和错误状态 */
.loading-container,
.error-container {
  text-align: center;
  padding: 40px 0;
  color: #666;
}

.error-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.error-message {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #f56c6c;
  font-size: 1rem;
}

.retry-btn {
  padding: 8px 20px;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.retry-btn:hover {
  background: #1e9e85;
  transform: translateY(-1px);
}

/* 商品网格 */
.product-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 25px;
  padding: 10px 0;
}

/* 商品卡片 */
.product-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  border: 1px solid var(--bd-card);
  display: flex;
  flex-direction: column;
}

.product-card:hover {
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

.product-image {
  position: relative;
  width: 100%;
  height: 180px;
  overflow: hidden;
  background-color: #f5f5f5;
  cursor: pointer;
}

.product-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.product-card:hover .product-image img {
  transform: scale(1.05);
}

.product-tag {
  position: absolute;
  top: 10px;
  left: 10px;
  padding: 4px 10px;
  border-radius: 4px;
  font-size: 0.75rem;
  font-weight: 600;
  color: white;
  z-index: 1;
}

.product-tag.hot {
  background-color: #ff6b6b;
}

.product-tag.new {
  background-color: #4ecdc4;
}

.product-tag.discount {
  background-color: #ff9f43;
}

.product-tag.popular {
  background-color: #a155b9;
}

.product-info {
  padding: 20px;
  flex: 1;
  display: flex;
  flex-direction: column;
}

.product-name {
  font-size: 16px;
  font-weight: 600;
  color: var(--text-primary);
  line-height: 1.4;
  height: 2.8rem;
  overflow: hidden;
  display: -webkit-box;
  /* -webkit-line-clamp: 2; */
  -webkit-box-orient: vertical;
}

.product-details {
  flex: 1;
}

.product-price,
.product-stock,
.product-rating {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
  font-size: 0.9rem;
}

.price-label,
.stock-label,
.rating-label {
  color: var(--text-secondary);
  min-width: 50px;
  font-weight: 500;
}

.price-value {
  color: #e60012;
  font-weight: 600;
  font-size: 1.1rem;
}

.stock-value {
  color: var(--text-primary);
  font-weight: 500;
}

.rating-stars {
  margin-left: 4px;
}

.rating-stars :deep(.el-rate__icon) {
  font-size: 14px;
}

.rating-stars :deep(.el-rate__text) {
  font-size: 12px;
  margin-left: 5px;
}

.product-actions {
  display: flex;
  gap: 10px;
  margin-top: auto;
}

.edit-inventory-btn,
.view-detail-btn {
  flex: 1;
  padding: 10px 12px;
  border: none;
  border-radius: 6px;
  font-size: 0.85rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  white-space: nowrap;
}

.edit-inventory-btn {
  background: #e5f3ef;
  color: #27ba9b;
}

.edit-inventory-btn:hover {
  background: #aff2cf;
  transform: translateY(-1px);
}

.view-detail-btn {
  background: #fff1f0;
  color: #ff4d4f;
}

.view-detail-btn:hover {
  background: #ffccc7;
  transform: translateY(-1px);
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  background: #f8f9fa;
  border-radius: 12px;
  border: 2px dashed #ddd;
  margin-top: 20px;
}

.empty-icon {
  font-size: 4rem;
  color: #ccc;
  margin-bottom: 20px;
}

.empty-text {
  font-size: 1.1rem;
  color: #666;
  margin-bottom: 25px;
}

.add-first-product-btn {
  background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
  color: white;
  border: none;
  border-radius: 6px;
  padding: 12px 30px;
  font-size: 1rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 10px;
}

.add-first-product-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(39, 186, 155, 0.4);
}

/* 编辑店铺信息模态框样式 */
.edit-shop-modal {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 1000;
  display: flex;
  align-items: center;
  justify-content: center;
}

.modal-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.5);
}

.modal-content {
  position: relative;
  width: 90%;
  max-width: 500px;
  background: var(--bg-card);
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  z-index: 1001;
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 24px;
  border-bottom: 1px solid var(--bd-card);
}

.modal-header h3 {
  font-size: 1.25rem;
  font-weight: 600;
  color: var(--text-primary);
  margin: 0;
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
  padding: 24px;
}

.form-group {
  margin-bottom: 20px;
}

.form-group label {
  display: block;
  margin-bottom: 8px;
  font-weight: 500;
  color: var(--text-primary);
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid var(--bd-card);
  border-radius: 6px;
  font-size: 0.95rem;
  color: var(--text-primary);
  background: var(--bg-primary);
  transition: border-color 0.2s;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #27ba9b;
}

.form-group textarea {
  resize: vertical;
}

.char-count {
  text-align: right;
  font-size: 0.8rem;
  color: #999;
  margin-top: 4px;
}

.form-actions {
  display: flex;
  margin-top: 24px;
  justify-content: end;
}
.cancel-btn {
  background: #f8f9fa;
  color: #666;
  border: 1px solid #ddd;
}

.cancel-btn:hover {
  background: #e5f3ef;
  color: #27ba9b;
}

.save-btn {
  background: #27ba9b;
  color: #fff;
  border: none;
}

.save-btn:hover {
  background: #1e9e85;
}
.save-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
}
/* 认证按钮 */
.auth-btn {
  background: linear-gradient(135deg, #ff9500 0%, #ff6b00 100%);
  color: white;
  border: none;
  border-radius: 6px;
  padding: 10px 20px;
  font-size: 0.95rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.auth-btn:hover {
  background: linear-gradient(135deg, #ff6b00 0%, #ff4d00 100%);
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 107, 0, 0.3);
}

/* 认证提示 */
.shop-slogan.auth-prompt {
  background: #fff8e1;
  color: #ff6f00;
}

.reapply-link {
  background: none;
  border: none;
  color: #27ba9b;
  text-decoration: underline;
  cursor: pointer;
  padding: 0;
  margin-left: 5px;
  font-weight: 600;
}

.reapply-link:hover {
  color: #1e9e85;
  text-decoration: none;
}

/* 认证状态显示 */
.auth-status {
  background: #f8f9fa;
  border-radius: 8px;
  padding: 15px;
  margin-top: 20px;
  border: 1px solid #eaeaea;
}

.status-item {
  display: flex;
  align-items: center;
  margin-bottom: 10px;
}

.status-item:last-child {
  margin-bottom: 0;
}

.status-label {
  color: #666;
  font-size: 0.9rem;
  min-width: 80px;
}

.status-value {
  font-weight: 600;
  font-size: 0.95rem;
  margin-right: 10px;
}

.status-value.status-banned {
  color: #e74c3c;
}

.status-value.status-normal {
  color: #27ba9b;
}

.status-value.status-pending {
  color: #ff9500;
}

.status-value.status-reviewing {
  color: #3498db;
}

.status-value.status-approved {
  color: #27ba9b;
}

.status-value.status-rejected {
  color: #e74c3c;
}

.status-action-btn {
  background: none;
  border: 1px solid #27ba9b;
  color: #27ba9b;
  border-radius: 4px;
  padding: 4px 8px;
  font-size: 0.8rem;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 4px;
  transition: all 0.3s ease;
}

.status-action-btn:hover {
  background: #27ba9b;
  color: white;
}

.reject-reason {
  display: flex;
  align-items: flex-start;
  gap: 8px;
  margin-top: 10px;
  padding: 10px;
  background: rgba(231, 76, 60, 0.1);
  border-radius: 4px;
  color: #c0392b;
  font-size: 0.85rem;
  line-height: 1.4;
}

.reject-reason i {
  margin-top: 2px;
  flex-shrink: 0;
}

/* 认证提示区域 */
.auth-required-section {
  background: var(--bg-card);
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 30px;
}

.auth-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  max-width: 500px;
  margin: 0 auto;
}

.auth-icon {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: linear-gradient(135deg, #ff9500 0%, #ff6b00 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 20px;
}

.auth-icon i {
  font-size: 36px;
  color: white;
}

.auth-content h3 {
  font-size: 1.5rem;
  color: var(--text-primary);
  margin-bottom: 10px;
}

.auth-content p {
  color: var(--text-secondary);
  margin-bottom: 25px;
  font-size: 1.05rem;
}

.auth-features {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 30px;
  text-align: left;
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  width: 100%;
}

.feature-item {
  display: flex;
  align-items: center;
  gap: 10px;
  color: var(--text-primary);
}

.feature-item i {
  color: #27ba9b;
}

.auth-action-btn {
  background: linear-gradient(135deg, #ff9500 0%, #ff6b00 100%);
  color: white;
  border: none;
  border-radius: 8px;
  padding: 12px 30px;
  font-size: 1.1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
  margin: 0 auto;
}

.auth-action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(255, 107, 0, 0.3);
}

.auth-tips {
  color: #666;
  font-size: 0.9rem;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  margin-top: 20px;
}

.auth-tips i {
  color: #3498db;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .product-grid {
    /* 移动端改为两列布局 */
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
  }
  .shop-basic-info{
    display: block;
  }
  /* 商品卡片在移动端调整 */
  .product-card {
    min-height: 280px;
  }
  
  .product-image {
    height: 140px;
  }
  
  .product-info {
    padding: 12px;
  }
  
  .product-name {
    font-size: 14px;
    height: 2.5rem;
    margin-bottom: 8px;
  }
  
  .product-details {
    margin-bottom: 10px;
  }
  
  .product-price,
  .product-stock,
  .product-rating {
    margin-bottom: 6px;
    font-size: 0.8rem;
  }
  
  .price-label,
  .stock-label,
  .rating-label {
    min-width: 40px;
    font-size: 0.75rem;
  }
  
  .price-value {
    font-size: 0.95rem;
  }
  
  /* 确保按钮并排显示 */
  .product-actions {
    display: flex;
    flex-direction: row;
    gap: 8px;
    margin-top: 10px;
  }
  
  .edit-inventory-btn,
  .view-detail-btn {
    flex: 1;
    padding: 8px 6px;
    font-size: 0.75rem;
    min-height: 36px;
  }
  
  /* 调整评分组件在移动端的大小 */
  .rating-stars :deep(.el-rate__icon) {
    font-size: 12px;
  }
  
  .rating-stars :deep(.el-rate__text) {
    font-size: 10px;
  }
}

@media (max-width: 480px) {
  .product-grid {
    /* 在更小的屏幕上保持两列，但间隙更小 */
    gap: 10px;
  }
  
  .product-card {
    min-height: 260px;
  }
  
  .product-image {
    height: 120px;
  }
  
  .product-info {
    padding: 10px;
  }
  
  .edit-inventory-btn,
  .view-detail-btn {
    padding: 6px 4px;
    font-size: 0.7rem;
    min-height: 32px;
  }
  
  /* 调整按钮图标大小 */
  .edit-inventory-btn i,
  .view-detail-btn i {
    font-size: 0.8rem;
  }
}

/* 超小屏幕适配 */
@media (max-width: 360px) {
  .product-grid {
    /* 在非常小的屏幕上可以考虑一列布局 */
    grid-template-columns: 1fr;
  }
  
  .product-card {
    min-height: auto;
  }
  
  .product-image {
    height: 160px;
  }
  
  .product-actions {
    flex-direction: row; /* 仍然保持并排 */
  }
}
</style>