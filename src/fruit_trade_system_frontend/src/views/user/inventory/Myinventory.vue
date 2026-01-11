<template>
  <div class="order-page">
    <!-- 顶部品牌栏 -->
    <header class="order-header">
      <!-- PC端logo，手机端隐藏 -->
      <div class="logo pc-only">
        <img src="@/assets/img/logo.png" alt="" @click="goToHome">
      </div>
      
      <!-- 手机端返回按钮，只在手机端显示 -->
      <div class="mobile-back-btn mobile-only" @click="goBackToMy">
        <!-- <span class="iconfont icon-arrow-left"></span> -->
        <span class="back-text">返回</span>
      </div>
      
      <div class="order-title">
        <span>库存</span>
      </div>
      <Searchbox v-model="searchKeyword" @search="handleSearch" class="searchbox pc-only" />
    </header>
    <div class="main-order">
      <div class="order-tab-nav">
        <div class="order-tab-po">
          <div 
            v-for="tab in tabs" 
            :key="tab.id"
            class="order-tab"
            :class="{ active: activeTab === tab.id }"
            @click="switchTab(tab.id)"
          >
            {{ tab.name }}
            <div 
              v-if="(tab.id === '8' ) && tabCounts[tab.id] > 0" 
              class="count"
            >
              {{ tabCounts[tab.id] }}
            </div>
          </div>
        </div>
      </div>

      <!-- 加载状态 -->
      <div v-if="loading" class="loading-container">
        <el-skeleton :rows="5" animated />
      </div>

      <!-- 错误状态 -->
      <div v-else-if="error" class="error-container">
        <el-alert
          :title="error"
          type="error"
          show-icon
          closable
          @close="clearError"
        />
        <button class="retry-button" @click="loadData">重试</button>
      </div>

      <!-- 待售出标签 - 商品列表 -->
      <div v-else-if="activeTab === '1'" class="product-list">
        <div class="product-grid">
          <div v-for="product in filteredProducts" :key="product.id" class="product-card">
            <div class="product-image">
              <img 
                :src="product.mainImage || defaultImage" 
                :alt="product.name"
                @error="handleProductImageError"
                @click="goToProductDetail(product.id)"
              >
            </div>
            <div class="product-info">
              <h3 class="product-name">{{ product.name }}</h3>
              <div class="product-meta">
                <div class="product-price">
                  <span class="price-label">价格：</span>
                  <span class="price-value">¥{{ formatPrice(product.price) }}</span>
                </div>
                <div class="product-stock">
                  <span class="stock-label">库存：</span>
                  <span class="stock-value">{{ product.stock || 0 }}</span>
                </div>
                <div class="product-rating">
                  <span class="rating-label">星级：</span>
                  <el-rate
                    v-model="product.rating"
                    disabled
                    show-score
                    text-color="#ff9900"
                    score-template="{value}分"
                    class="rating-stars"
                  />
                </div>
              </div>
              <div class="product-actions">
                <button 
                  class="edit-stock-btn"
                  @click="openEditStockDialog(product)"
                >
                 修改库存
                </button>
                <button 
                  class="delete-product-btn"
                  @click="deleteProduct(product)"
                >
                  删除商品
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 空状态 -->
        <div v-if="!loading && filteredProducts.length === 0" class="empty-state">
          <p>暂无商品，快去上架吧！</p>
        </div>
      </div>

      <!-- PC端订单列表（表格布局） -->
      <template v-else>
        <table class="order-table pc-only">
          <thead>
            <tr>
              <th>订单详情</th>
              <th>收货人</th>
              <th>金额</th>
              <th>状态</th>
              <th>操作</th>
            </tr>
          </thead>
          <tbody v-for="order in filteredOrders" :key="order.orderNo">
            <tr class="order-head">
              <td colspan="5">
                <span class="order-time">下单时间：{{ formatDate(order.createdAt) }}&ensp;</span>
                <span class="order-id">订单号：{{ order.orderNo }}&ensp;</span>
                <span class="buyer-name pc-only">买家：{{ order.buyerName || '加载中...' }}</span>
                <span 
                  v-if="order.afterSaleStatus" 
                  class="after-sale-status"
                  :class="order.afterSaleStatus"
                >
                  {{ getAfterSaleStatusText(order.afterSaleStatus) }}
                </span>
              </td>
            </tr>

            <tr class="order-body">
              <td>
                <div class="goods-list">
                  <div 
                    v-for="item in order.items" 
                    :key="item.id" 
                    class="goods-item"
                    @click="goToProductDetail(item.productId)"
                  >
                    <div class="p-img">
                      <img :src="item.productImage" :alt="item.productName" @error="handleImageError">
                    </div>
                    <div class="p-msg">
                      <div class="p-name">{{ item.productName }}</div>
                      <div class="p-spec">
                        <span class="price">¥{{ item.price.toFixed(2) }}</span>
                        <span class="quantity">×{{ item.quantity }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </td>
              <td>
                <div class="buyer-info">
                  <div class="buyer-name">{{ order.receiverName || '加载中...' }}</div>
                  <div class="buyer-phone">{{ order.receiverPhone }}</div>
                </div>
              </td>
              <td>
                <div class="amount">
                  <span class="total-price" style="color: #e60012;">¥{{ order.payAmount.toFixed(2) }}</span><br>
                  <span class="pay-type" v-if="order.payWay">{{ getPayWayText(order.payWay) }}</span>
                  <span class="pay-type" v-else>未支付</span>
                </div>
              </td>
              <td>
                <div class="status" :class="getStatusClass(order.orderStatus)">
                  {{ order.orderStatusText }}
                </div>
              </td>
              <td>
                <div class="operate">
                  <!-- 待发货状态 -->
                  <a 
                    v-if="order.orderStatus === 2" 
                    href="javascript:;" 
                    class="order-confirm"
                    @click="openDeliveryDialog(order)"
                  >
                    物流公司
                  </a>
                  
                  <!-- 已取消状态：删除订单 -->
                  <a 
                    v-if="order.orderStatus === 6" 
                    href="javascript:;" 
                    class="order-delete"
                    @click="deleteOrder(order)"
                  >
                    删除订单
                  </a>
                </div>
              </td>
            </tr>
          </tbody>
        </table>

        <!-- 手机端订单列表（三列布局） -->
        <div v-if="activeTab !== '1'" class="order-list-mobile mobile-only">
          <div v-for="order in filteredOrders" :key="order.orderNo" class="order-card-mobile">
            <!-- 订单头部信息 -->
            <div class="order-header-mobile">
              <div class="order-info">
                <span class="order-time">{{ formatDate(order.createdAt) }}</span>
                <span class="order-id">{{ order.orderNo }}</span>
              </div>
              <div class="buyer-status">
                <span class="buyer-name-mobile">买家：{{ order.buyerName || '加载中...' }}</span>
                <div class="status-mobile" :class="getStatusClass(order.orderStatus)">
                  {{ order.orderStatusText }}
                </div>
              </div>
            </div>

            <!-- 三列布局主体 -->
            <div class="order-body-mobile">
              <!-- 第一列：商品信息 -->
              <div class="column product-column">
                <div class="column-label">商品信息</div>
                <div class="goods-list-mobile">
                  <div 
                    v-for="item in order.items" 
                    :key="item.id" 
                    class="goods-item-mobile"
                    @click="goToProductDetail(item.productId)"
                  >
                    <img 
                      :src="item.productImage" 
                      :alt="item.productName" 
                      @error="handleImageError"
                      class="goods-img-mobile"
                    >
                    <div class="goods-info-mobile">
                      <div class="goods-name-mobile">{{ item.productName }}</div>
                      <div class="goods-price-mobile">
                        <span class="price">¥{{ item.price.toFixed(2) }}</span>
                        <span class="quantity">×{{ item.quantity }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 第二列：买家信息和总金额 -->
              <div class="column buyer-column">
                <div class="column-label">买家/金额</div>
                <div class="buyer-info-mobile">
                  <div class="receiver-info">
                    <div class="receiver-name">{{ order.receiverName || '加载中...' }}</div>
                  </div>
                  <div class="amount-mobile">
                    <div class="total-price-mobile">¥{{ order.payAmount.toFixed(2) }}</div>
                  </div>
                </div>
              </div>

              <!-- 第三列：操作按钮 -->
              <div class="column action-column">
                <div class="column-label">操作</div>
                <div class="actions-mobile">
                  <!-- 待发货状态 -->
                  <button 
                    v-if="order.orderStatus === 2" 
                    class="btn-confirm"
                    @click="openDeliveryDialog(order)"
                  >
                    发货
                  </button>
                  
                  <!-- 已取消状态：删除订单 -->
                  <button 
                    v-if="order.orderStatus === 6" 
                    class="btn-delete"
                    @click="deleteOrder(order)"
                  >
                    删除
                  </button>
                  
                  <!-- 售后状态标签 -->
                  <div 
                    v-if="order.afterSaleStatus" 
                    class="after-sale-status-mobile"
                    :class="order.afterSaleStatus"
                  >
                    {{ getAfterSaleStatusText(order.afterSaleStatus) }}
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 订单列表空状态 -->
        <div v-if="activeTab !== '1' && !loading && filteredOrders.length === 0" class="empty-state">
          <i class="fas fa-box-open"></i>
          <p>暂无订单</p>
        </div>
      </template>
    </div>

    <!-- 修改库存对话框组件 -->
    <InventoryEditDialog
      v-model:visible="editStockDialogVisible"
      :product="selectedProduct"
      @submit="handleUpdateStock"
    />

    <!-- 在物流公司选择对话框中添加重新生成按钮 -->
    <el-dialog
      v-model="deliveryDialogVisible"
      title="选择物流公司"
      width="500px"
    >
      <div class="delivery-dialog">
        <el-form ref="deliveryFormRef" :model="deliveryForm" label-width="100px">
          <el-form-item label="物流公司" required>
            <el-select
              v-model="deliveryForm.company"
              placeholder="请选择物流公司"
              style="width: 100%"
            >
              <el-option
                v-for="company in deliveryCompanies"
                :key="company.value"
                :label="company.label"
                :value="company.value"
              />
            </el-select>
          </el-form-item>
          <!-- 物流公司选择对话框中的快递单号部分 -->
          <el-form-item label="快递单号" required>
            <div style="display: flex; gap: 10px;">
              <div style="flex: 1; position: relative;">
                <input
                  :value="deliveryForm.trackingNumber"
                  type="text"
                  readonly
                  class="native-input readonly-input"
                  placeholder="系统自动生成快递单号"
                />
                <div class="tracking-number-hint">
                  格式：SF + 10位数字（自动生成）
                </div>
              </div>
              <button 
                type="button" 
                class="regenerate-btn"
                @click="regenerateTrackingNumber"
              >
                重新生成
              </button>
            </div>
          </el-form-item>
        </el-form>
      </div>
      
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="deliveryDialogVisible = false">取消</el-button>
          <el-button type="primary" @click="handleDeliverySubmit" :loading="deliveryLoading">
            确认发货
          </el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox,ElLoading } from 'element-plus'
import Searchbox from '@/components/common/Searchbox.vue'
import InventoryEditDialog from '@/views/user/inventory/InventoryEditDialog.vue'
import { useOrderStore } from '@/stores/orderStore'
import { useAuthStore } from '@/stores/authStore'
import { useFruitStore } from '@/stores/fruitStore'
import { userApi } from '@/apis/user'
import { fruitApi } from '@/apis/fruit'
import { requestUtils } from '@/utils/request'

const router = useRouter()
const orderStore = useOrderStore()
const authStore = useAuthStore()
const fruitStore = useFruitStore()

// 响应式数据
const activeTab = ref('1')
const searchKeyword = ref('')
const loading = ref(false)
const error = ref('')

// 商品列表相关
const productList = ref([])
const buyerMap = ref({})
const defaultImage = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'

// 修改库存相关
const editStockDialogVisible = ref(false)
const selectedProduct = ref({})

// 物流相关
const deliveryDialogVisible = ref(false)
const selectedOrder = ref({})
const deliveryForm = ref({
  company: '',
  trackingNumber: ''
})
const deliveryFormRef = ref()
const deliveryLoading = ref(false)

// 常见物流公司列表
const deliveryCompanies = [
  { value: '顺丰速运', label: '顺丰速运' },
  { value: '圆通速递', label: '圆通速递' },
  { value: '申通快递', label: '申通快递' },
  { value: '中通快递', label: '中通快递' },
  { value: '韵达快递', label: '韵达快递' },
  { value: '邮政EMS', label: '邮政EMS' },
  { value: '京东物流', label: '京东物流' },
  { value: '德邦快递', label: '德邦快递' }
]

// 标签页数据
const tabs = ref([
  { id: '1', name: '待售出' },
  { id: '2', name: '待付款' },
  { id: '3', name: '待发货' },
  { id: '4', name: '待收货' },
  { id: '5', name: '待评价' },
  { id: '6', name: '已完成' },
  { id: '7', name: '已取消' },
  { id: '8', name: '售后中' },
])

// 计算属性 - 过滤订单
const filteredOrders = computed(() => {
  let filtered = orderStore.orderList
  
  // 根据标签过滤
  if (activeTab.value !== '1') {
    const tabToStatusMap = {
      '2': 1, // 待付款
      '3': 2, // 待发货
      '4': 3, // 待收货
      '5': 4, // 待评价
      '6': 5, // 已完成
      '7': 6, // 已取消
      '8': 7  // 售后中
    }
    
    const status = tabToStatusMap[activeTab.value]
    filtered = filtered.filter(order => order.orderStatus === status)
  }
  
  // 根据搜索关键词过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filtered = filtered.filter(order => 
      order.orderNo.toLowerCase().includes(keyword) ||
      (order.buyerName && order.buyerName.toLowerCase().includes(keyword)) ||
      order.items.some(item => item.productName.toLowerCase().includes(keyword))
    )
  }
  
  return filtered
})

// 计算属性 - 过滤商品
const filteredProducts = computed(() => {
  let filtered = productList.value
  
  // 根据搜索关键词过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filtered = filtered.filter(product => 
      product.name.toLowerCase().includes(keyword) ||
      (product.description && product.description.toLowerCase().includes(keyword))
    )
  }
  
  return filtered
})
const tabCounts = computed(() => {
  const counts = {
    '3': 0, // 待发货
  }
  
  // 遍历所有订单进行统计
  orderStore.orderList.forEach(order => {
    if (order.orderStatus === 2) {
      counts['3']++
    }
  })
  
  return counts
})
// 方法
const switchTab = async (tabId) => {
  activeTab.value = tabId
  if (tabId === '1') {
    await loadProducts()
  } else {
    await loadOrders()
  }
}
const hasMobileActions = (order) => {
  // 只有待发货(2)和已取消(6)状态有操作
  return order.orderStatus === 2 || order.orderStatus === 6
}
const handleSearch = () => {
  // 搜索逻辑已经在计算属性中处理
}

const clearError = () => {
  error.value = ''
}

const loadData = () => {
  if (activeTab.value === '1') {
    loadProducts()
  } else {
    loadOrders()
  }
}
const goToProductDetail = (productId) => {
  router.push(`/detail/${productId}`)
}
const goToHome=()=>{
  router.push('/home')
}

// 返回个人中心
const goBackToMy = () => {
  router.push('/my')
}
// 加载商品列表
const loadProducts = async () => {
  loading.value = true
  error.value = ''
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    const sellerId = authStore.userInfo?.id
    if (!sellerId) {
      error.value = '用户未登录'
      return
    }
    
    const response = await fruitApi.getFruitsBySellerId(sellerId)
    if (response.code === 1 && response.data) {
      productList.value = Array.isArray(response.data) ? response.data : []
      
      // 为每个商品添加默认的rating（如果后端没有返回rating字段）
      productList.value.forEach(product => {
        if (product.rating === undefined) {
          product.rating = 5 // 默认5星
        }
        // 确保有mainImage字段
        if (!product.mainImage) {
          product.mainImage = defaultImage
        }
      })
    } else {
      error.value = response.msg || '加载商品列表失败'
    }
  } catch (err) {
    error.value = '加载商品列表失败，请重试'
    console.error('加载商品列表失败:', err)
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

// 根据customerId获取用户名
const loadBuyerName = async (customerId) => {
  // 如果已经在缓存中，直接返回
  if (buyerMap.value[customerId]) {
    return buyerMap.value[customerId]
  }
  
  try {
    // 调用单个用户信息接口
    const response = await userApi.getUserInfoById(customerId)
    if (response.code === 1 && response.data) {
      const username = response.data.username || `用户${customerId}`
      buyerMap.value[customerId] = username
      return username
    }
    return `用户${customerId}`
  } catch (err) {
    console.error('获取买家信息失败:', err)
    return `用户${customerId}`
  }
}

// 加载订单列表（根据customerId获取买家名称）
const loadOrders = async () => {
  loading.value = true
  error.value = ''
  
  try {
    let status
    if (activeTab.value !== '1') {
      const tabToStatusMap = {
        '2': 1, // 待付款
        '3': 2, // 待发货
        '4': 3, // 待收货
        '5': 4, // 待评价
        '6': 5, // 已完成
        '7': 6, // 已取消
        '8': 7  // 售后中
      }
      status = tabToStatusMap[activeTab.value]
    }
    
    // 注意：库存页面是卖家视角，所以使用 sellerId
    const sellerId = authStore.userInfo?.id
    
    if (!sellerId) {
      error.value = '用户未登录'
      // 先关闭加载实例
      loadingInstance.close()
      loading.value = false
      return
    }
    
    // 调用订单列表API（卖家视角）
    const success = await orderStore.fetchOrderList(1, status)
    
    if (success && orderStore.orderList.length > 0) {
      // 收集所有需要获取的买家ID（去重）
      const buyerIds = []
      const buyerIdSet = new Set()
      
      orderStore.orderList.forEach(order => {
        if (order.customerId && !buyerIdSet.has(order.customerId)) {
          buyerIdSet.add(order.customerId)
          buyerIds.push(order.customerId)
        }
      })
      
      // 批量获取买家信息（并行）
      await loadBuyersInfo(buyerIds)
      
      // 为每个订单设置买家名称
      orderStore.orderList.forEach(order => {
        if (order.customerId) {
          order.buyerName = buyerMap.value[order.customerId] || `用户${order.customerId}`
        } else {
          order.buyerName = '未知用户'
        }
      })
    } else if (!success) {
      error.value = orderStore.error || '加载订单列表失败'
    }
  } catch (err) {
    error.value = '加载订单列表失败，请重试'
    console.error('加载订单列表失败:', err)
  } finally {
  loading.value = false
  }
}

// 新增：批量获取买家信息
const loadBuyersInfo = async (buyerIds) => {
  if (buyerIds.length === 0) return
  
  // 过滤已缓存的买家
  const uncachedIds = buyerIds.filter(id => !buyerMap.value[id])
  
  if (uncachedIds.length === 0) return
  
  try {
    // 使用 Promise.all 并行请求所有买家信息
    const requests = uncachedIds.map(buyerId => 
      userApi.getUserInfoById(buyerId).then(response => {
        if (response.code === 1 && response.data) {
          buyerMap.value[buyerId] = response.data.username || `用户${buyerId}`
        } else {
          buyerMap.value[buyerId] = `用户${buyerId}`
        }
        return buyerId
      }).catch(error => {
        console.error(`获取买家 ${buyerId} 信息失败:`, error)
        buyerMap.value[buyerId] = `用户${buyerId}`
        return buyerId
      })
    )
    
    await Promise.all(requests)
  } catch (error) {
    console.error('批量获取买家信息失败:', error)
  }
}

const formatDate = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit'
  })
}

const handleImageError = (event) => {
  event.target.src = defaultImage
}

const handleProductImageError = (event) => {
  event.target.src = defaultImage
}

const getStatusClass = (status) => {
  const statusClassMap = {
    1: 'pending-payment',
    2: 'pending-shipment',
    3: 'pending-receipt',
    4: 'pending-review',
    5: 'completed',
    6: 'cancelled',
    7: 'after-sale'
  }
  return statusClassMap[status] || ''
}

const getPayWayText = (payWay) => {
  const payWayMap = {
    1: '支付宝',
    2: '微信支付',
    3: '余额支付'
  }
  return payWayMap[payWay] || '未知支付方式'
}

const getAfterSaleStatusText = (status) => {
  const statusMap = {
    'pending': '售后审核中',
    'approved': '售后已通过',
    'rejected': '售后被拒绝'
  }
  return statusMap[status] || ''
}

// 修改库存相关方法
const openEditStockDialog = (product) => {
  selectedProduct.value = { 
    ...product,
    // 确保有mainImage字段
    mainImage: product.mainImage || defaultImage
  }
  editStockDialogVisible.value = true
}

// 处理更新库存
const handleUpdateStock = async (updateData) => {
  try {
    // 调用更新水果的API
    const response = await fruitApi.updateFruit(updateData)

    if (response.code === 1) {
      ElMessage.success('库存更新成功')
      
      // 更新本地商品列表
      const index = productList.value.findIndex(p => p.id === updateData.id)
      if (index !== -1) {
        productList.value[index].stock = updateData.stock
      }
    requestUtils.clearCacheForUrl('/fruit/list-by-sellerId')
    await loadProducts()
    } else {
      ElMessage.error(response.msg || '库存更新失败')
    }
  } catch (err) {
    console.error('更新库存失败:', err)
    ElMessage.error('更新库存失败，请重试')
  }
}
// 安全的格式化价格方法
const formatPrice = (price) => {
  if (price === null || price === undefined || isNaN(price)) {
    return '0.00'
  }
  // 确保 price 是数字
  const numPrice = typeof price === 'string' ? parseFloat(price) : Number(price)
  return numPrice.toFixed(2)
}
// 删除商品
const deleteProduct = async (product) => {
  try {
    await ElMessageBox.confirm(`确定要删除商品"${product.name}"吗？删除后无法恢复`, '提示', {
      type: 'warning'
    })
    
    const response = await fruitApi.deleteFruit(product.id)
    
    if (response.code === 1) {
      ElMessage.success('商品删除成功')
      
      // 从本地列表中移除
      const index = productList.value.findIndex(p => p.id === product.id)
      if (index !== -1) {
        productList.value.splice(index, 1)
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

// 删除订单
const deleteOrder = async (order) => {
  try {
    await ElMessageBox.confirm('确定要删除这个订单吗？删除后无法恢复', '提示', {
      type: 'warning'
    })
    
    ElMessage.info('删除订单功能暂未实现')
  } catch (error) {
    if (error === 'cancel') {
      // 用户取消操作
    }
  }
}

// 物流相关方法
const openDeliveryDialog = (order) => {
  selectedOrder.value = order
  
  // 自动生成快递单号：SF + 10位随机数字
  const generateTrackingNumber = () => {
    const randomDigits = Math.floor(Math.random() * 10000000000).toString().padStart(10, '0')
    return `SF${randomDigits}`
  }
  
  deliveryForm.value = {
    company: '顺丰速运', // 默认选择顺丰速运
    trackingNumber: generateTrackingNumber() // 自动生成快递单号
  }
  deliveryDialogVisible.value = true
}

const handleDeliverySubmit = async () => {
  try {
    await deliveryFormRef.value.validate()
    
    if (!deliveryForm.value.company || !deliveryForm.value.trackingNumber) {
      ElMessage.error('请填写物流公司和快递单号')
      return
    }
    
    deliveryLoading.value = true
    
    // 调用发货接口
    const result = await orderStore.deliverOrder(
      selectedOrder.value.orderNo,
      authStore.userInfo?.id,
      deliveryForm.value.company,
      deliveryForm.value.trackingNumber
    )
    
    // 根据返回的result对象判断成功与否
    if (result.success) {
      ElMessage.success('发货成功')
      deliveryDialogVisible.value = false
      
      // 重新加载订单列表
      await loadOrders()
    } else {
      // 显示具体的错误信息
      ElMessage.error(result.message || '发货失败')
      console.error('发货失败详情:', result.message)
    }
  } catch (error) {
    console.error('发货过程出错:', error)
    ElMessage.error('发货失败，请重试')
  } finally {
    deliveryLoading.value = false
  }
}
const regenerateTrackingNumber = () => {
  const generateTrackingNumber = () => {
    const randomDigits = Math.floor(Math.random() * 10000000000).toString().padStart(10, '0')
    return `SF${randomDigits}`
  }
  
  deliveryForm.value.trackingNumber = generateTrackingNumber()
}
onMounted(async () => {
  // 检查用户是否登录
  if (!authStore.userInfo) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }
  
  // 根据当前激活的标签加载数据
  if (activeTab.value === '1') {
    await loadProducts()
  } else {
    await loadOrders()
  }
})

// 监听activeTab变化
watch(activeTab, (newTab) => {
  if (newTab === '1') {
    loadProducts()
  } else {
    loadOrders()
  }
})
</script>
<style scoped>
  /* 基础重置和全局样式 */
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
  }
  
  .order-page {
    min-height: 100vh;
    background-color: var(--bg-main);
  }
  
  /* 顶部品牌栏 */
  .order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px;
    background-color: var(--bg-card);
    border-bottom: 1px solid rgba(107, 105, 105, 0.7);
    margin: 0 auto;
    width: 1000px;
    background-color: rgba(0, 0, 0, 0);
    position: relative;
  }
  
  .logo img {
    cursor: pointer;
    width: 175px;
    height: 80px;
  }
  
  .order-title {
    font-size: 18px;
    font-weight: bold;
    position: absolute;
    left: 210px;
    border-left: 2px solid #5EB69C;
  }
  
  .order-title span {
    margin-left: 15px;
  }
  
  .main-order {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
  }
  
  /* 标签页导航 */
  .order-tab-nav {
    display: flex;
    margin-bottom: 20px;
    flex-wrap: wrap;
    position: relative;
  }
  
  .order-tab-po {
    height: 100%;
    display: flex;
    margin: 0 auto;
  }
  
  .order-tab {
    padding: 12px 40px;
    font-size: 15px;
    color: #333;
    cursor: pointer;
    position: relative;
    transition: all 0.3s;
    transition: color 0.3s ease 0.2s;
    z-index: 1;
  }
  
  .order-tab.active {
    color: #fff;
    font-weight: 500;
  }
  
  .order-tab:hover {
    color: #fff;
  }
  
  .order-tab::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 0;
    background-color: #a146bc;
    transition: height 0.5s ease;
    z-index: -1;
  }
  
  .order-tab:hover::before {
    height: 100%;
  }
  
  .order-tab.active:before {
    height: 100%;
    background-color: #27ba8b;
  }
  
  /* 只读输入框样式 */
  .readonly-input {
    background-color: #f8f9fa;
    border-color: #e9ecef;
    color: #495057;
    cursor: not-allowed;
  }
  
  .readonly-input:focus {
    border-color: #e9ecef;
    box-shadow: none;
  }
  
  /* 快递单号提示 */
  .tracking-number-hint {
    font-size: 12px;
    color: #6c757d;
    margin-top: 4px;
  }
  
  /* 重新生成按钮样式 */
  .regenerate-btn {
    padding: 0 15px;
    height: 40px;
    background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: all 0.3s ease;
    white-space: nowrap;
  }
  
  .regenerate-btn:hover {
    background: linear-gradient(135deg, #495057 0%, #6c757d 100%);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(108, 117, 125, 0.2);
  }
  
  .regenerate-btn:active {
    transform: translateY(0);
  }
  
  .regenerate-btn i {
    font-size: 12px;
  }
  
  /* 原生输入框样式（保持与之前一致） */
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
  
  /* 加载和错误状态 */
  .loading-container,
  .error-container {
    text-align: center;
    padding: 40px 0;
  }
  
  .retry-button {
    margin-top: 20px;
    padding: 10px 20px;
    background: #27ba9b;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.3s ease;
  }
  
  .retry-button:hover {
    background: #1e9e85;
    transform: translateY(-1px);
  }
  
  .retry-button:active {
    transform: translateY(0);
  }
  
  /* 商品列表样式 */
  .product-list {
    padding: 20px 0;
  }
  
  .product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 20px;
    padding: 20px 0;
  }
  
  .product-card {
    background: var(--bg-card);
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    transition: all 0.3s ease;
    border: 1px solid var(--bd-card);
    display: flex;
    flex-direction: column;
  }
  
  .product-card:hover {
    /* transform: translateY(-4px); */
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
  }
  
  .product-image {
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
  
  .product-info {
    padding: 16px;
    flex: 1;
    display: flex;
    flex-direction: column;
  }
  
  .product-name {
    font-size: 16px;
    font-weight: 600;
    color: var(--text-primary);
    line-height: 1.4;
    height: 2.8em;
    overflow: hidden;
    display: -webkit-box;
    /* -webkit-line-clamp: 2; */
    -webkit-box-orient: vertical;
  }
  
  .product-meta {
    flex: 1;
  }
  
  .product-price,
  .product-stock,
  .product-rating {
    display: flex;
    align-items: center;
    margin-bottom: 8px;
    font-size: 14px;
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
    font-size: 16px;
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
  
  .edit-stock-btn,
  .delete-product-btn {
    flex: 1;
    padding: 10px 12px;
    border: none;
    border-radius: 6px;
    font-size: 13px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    white-space: nowrap;
  }
  
  .edit-stock-btn {
    background: #27ba9b;
    color: white;
  }
  
  .edit-stock-btn:hover {
    background: #1e9e85;
    transform: translateY(-1px);
  }
  
  .edit-stock-btn:active {
    transform: translateY(0);
  }
  
  .delete-product-btn {
    background: #dc3545;
    color: white;
  }
  
  .delete-product-btn:hover {
    background: #c82333;
    transform: translateY(-1px);
  }
  
  .delete-product-btn:active {
    transform: translateY(0);
  }
  
  .edit-stock-btn i,
  .delete-product-btn i {
    font-size: 12px;
  }
  
  /* 订单表格样式 */
  .order-table {
    width: 100%;
    background-color: var(--bg-card);
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    overflow: hidden;
    border-collapse: collapse;
    margin-bottom: 20px;
  }
  
  .order-table thead {
    background-color: var(--bg-third);
  }
  
  .order-table th {
    padding: 15px;
    text-align: left;
    font-weight: 600;
    color: #555;
    border-bottom: 1px solid var(--bd-card);
  }
  
  .order-table tbody {
    border-bottom: 1px solid #eee;
  }
  
  .order-head {
    background-color: var(--bg-third);
  }
  
  .order-head td {
    padding: 12px 15px;
    font-size: 0.9rem;
    color: #666;
    border-bottom: 1px solid #eee;
  }
  
  .order-body td {
    padding: 15px;
    vertical-align: top;
    border-bottom: 1px solid #f0f0f0;
  }
  
  .order-body:last-child td {
    border-bottom: none;
  }
  
  /* 商品详情样式 */
  .goods-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
  }
  
  .goods-item {
    cursor: pointer;
    display: flex;
    gap: 15px;
    padding: 10px;
    border-radius: 6px;
    background: var(--bg-third);
    transition: background-color 0.3s ease;
  }
  
  .goods-item:hover {
    background: #f0f0f0;
  }
  
  .p-img {
    width: 80px;
    height: 80px;
    border-radius: 8px;
    overflow: hidden;
    flex-shrink: 0;
  }
  
  .p-img img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  
  .p-msg {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: center;
  }
  
  .p-name {
    font-weight: 600;
    margin-bottom: 5px;
    color: #333;
  }
  
  .p-spec {
    display: flex;
    gap: 15px;
    margin-top: 5px;
    font-size: 14px;
  }
  
  .p-spec .price {
    color: #e60012;
    font-weight: bold;
  }
  
  .p-spec .quantity {
    color: #666;
  }
  
  /* 买家信息样式 */
  .buyer-info {
    display: flex;
    flex-direction: column;
    justify-content: center;
  }
  
  .buyer-name {
    font-weight: 500;
    color: var(--text-primary);
    margin-bottom: 5px;
  }
  
  .buyer-phone {
    font-size: 14px;
    color: var(--text-secondary);
  }
  
  /* 金额样式 */
  .amount {
    display: flex;
    flex-direction: column;
    justify-content: center;
  }
  
  .total-price {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 5px;
  }
  
  .pay-type {
    font-size: 14px;
    color: #666;
  }
  
  .searchbox{
    max-width: 30%;
  }
  
  /* 状态样式 */
  .status {
    padding: 6px 12px;
    border-radius: 6px;
    display: inline-block;
    font-size: 13px;
    font-weight: 500;
    text-align: center;
    min-width: 70px;
  }
  
  .status.pending-payment {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  .status.after-sale {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  .status.pending-shipment {
    color: #409eff;
    background: #ecf5ff;
    border: 1px solid #d9ecff;
  }
  
  .status.pending-receipt {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  .status.pending-review {
    color: #67c23a;
    background: #f0f9eb;
    border: 1px solid #e1f3d8;
  }
  
  .status.completed {
    color: #67c23a;
    background: #f0f9eb;
    border: 1px solid #e1f3d8;
  }
  
  .only-media{
    display: none !important;
  }
  
  .status.cancelled {
    color: #909399;
    background: #f4f4f5;
    border: 1px solid #e9e9eb;
  }
  
  /* 操作按钮样式 */
  .operate {
    display: flex;
    flex-direction: column;
    gap: 8px;
    min-height: 60px;
    /* justify-content: center; */
    width: 90px;
  }
  
  .operate a {
    color: #5EB69C;
    text-decoration: none;
    font-size: 13px;
    display: inline-block;
    white-space: nowrap;
    text-align: center;
    padding: 6px 10px;
    border: 1px solid #5EB69C;
    border-radius: 4px;
    transition: all 0.3s;
    background: white;
  }
  
  .operate a:hover {
    background: #5EB69C;
    color: white;
    text-decoration: none;
    transform: translateY(-1px);
    box-shadow: 0 2px 8px rgba(94, 182, 156, 0.2);
  }
  
  .operate a:active {
    transform: translateY(0);
  }
  
  .operate a.order-delete {
    color: #f56c6c;
    border-color: #f56c6c;
  }
  
  .operate a.order-delete:hover {
    background: #f56c6c;
    color: white;
    border-color: #f56c6c;
  }
  
  .operate a.order-confirm {
    color: #409eff;
    border-color: #409eff;
  }
  
  .operate a.order-confirm:hover {
    background: #409eff;
    color: white;
    border-color: #409eff;
  }
  
  /* 订单头部信息样式 */
  .order-time,
  .order-id,
  .buyer-name {
    margin-right: 15px;
    font-size: 14px;
    color: #666;
  }
  
  .order-time {
    color: #888;
  }
  
  .order-id {
    color: #409eff;
    font-weight: 500;
  }
  
  .buyer-name {
    color: #27ba9b;
    font-weight: 500;
  }
  
  /* 售后状态标签 */
  .after-sale-status {
    display: inline-block;
    padding: 4px 8px;
    border-radius: 4px;
    font-size: 12px;
    margin-left: 10px;
    font-weight: 500;
  }
  
  .after-sale-status.pending {
    background-color: #fff8e6;
    color: #e67e22;
    border: 1px solid #ffe7ba;
  }
  
  .after-sale-status.approved {
    background-color: #e8f6f1;
    color: #5EB69C;
    border: 1px solid #c2e7b9;
  }
  
  .after-sale-status.rejected {
    background-color: #fdeaea;
    color: #e74c3c;
    border: 1px solid #fbc4c4;
  }
  
  /* 空状态样式 */
  .empty-state {
    text-align: center;
    padding: 80px 20px;
    color: #999;
    background: var(--bg-card);
    border-radius: 8px;
    margin-top: 20px;
    border: 1px dashed #ddd;
  }
  
  .empty-state i {
    font-size: 60px;
    margin-bottom: 20px;
    opacity: 0.3;
  }
  
  .empty-state p {
    font-size: 16px;
    margin: 0;
  }
  
  .count {
    width: 20px;
    height: 20px;
    line-height: 20px;
    border-radius: 50%;
    right: 15%;
    top: 0;
    background-color: red;
    font-weight: bold;
    text-align: center;
    position: absolute;
    color: #fff;
    font-size: 12px;
    /* 添加动画效果 */
    transition: all 0.3s ease;
    /* 确保数字居中 */
    display: flex;
    align-items: center;
    justify-content: center;
  }
  
  /* 当数字较大时的样式 */
  .count[style*="width"] {
    border-radius: 10px;
    padding: 0 6px;
    min-width: 20px;
    width: auto;
  }
  
  /* 悬停效果 */
  .order-tab:hover .count {
    transform: scale(1.1);
    box-shadow: 0 0 8px rgba(255, 0, 0, 0.3);
  }
  
  /* 对话框样式覆盖 */
  :deep(.el-dialog) {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
  }
  
  :deep(.el-dialog__header) {
    padding: 20px 25px;
    border-bottom: 1px solid #eaeaea;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    margin: 0;
  }
  
  :deep(.el-dialog__title) {
    font-size: 18px;
    font-weight: 600;
    color: #333;
  }
  
  :deep(.el-dialog__body) {
    padding: 25px;
  }
  
  :deep(.el-dialog__footer) {
    padding: 15px 25px;
    border-top: 1px solid #eaeaea;
    background: #f9f9f9;
  }
  
  :deep(.el-button) {
    padding: 10px 20px;
    border-radius: 6px;
    font-weight: 500;
    transition: all 0.3s ease;
  }
  
  :deep(.el-button--primary) {
    background: linear-gradient(135deg, #27ba9b 0%, #1e9e85 100%);
    border: none;
  }
  
  :deep(.el-button--primary:hover) {
    background: linear-gradient(135deg, #1e9e85 0%, #27ba9b 100%);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
  }
  
  :deep(.el-button--default) {
    background: white;
    color: #666;
    border: 1px solid #e0e0e0;
  }
  
  :deep(.el-button--default:hover) {
    background: #f5f5f5;
    color: #333;
    border-color: #ccc;
  }
  
  /* 表单样式 */
  :deep(.el-form-item) {
    margin-bottom: 20px;
  }
  
  :deep(.el-form-item__label) {
    font-weight: 600;
    color: #555;
    padding-right: 15px;
  }
  
  :deep(.el-input-number) {
    width: 100%;
  }
  
  :deep(.el-input-number .el-input__inner) {
    text-align: left;
  }
  
  :deep(.el-select) {
    width: 100%;
  }
  
  :deep(.el-input__inner) {
    /* padding: 12px 15px; */
    border-radius: 8px;
    border: 1px solid #dcdfe6;
    transition: all 0.3s ease;
  }
  
  :deep(.el-input__inner:focus) {
    border-color: #27ba9b;
    box-shadow: 0 0 0 2px rgba(39, 186, 155, 0.2);
  }
  
  /* 物流对话框特定样式 */
  .delivery-dialog {
    padding: 10px 0;
  }
  
  .delivery-dialog :deep(.el-form-item) {
    margin-bottom: 25px;
  }
  
  /* 产品预览样式 */
  .product-preview {
    display: flex;
    align-items: center;
    gap: 20px;
    margin-bottom: 30px;
    padding: 20px;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    border-radius: 10px;
    border: 1px solid #eaeaea;
  }
  
  .back-text{
    display: none;
    font-weight: 500;
  }
  
  .preview-image {
    width: 100px;
    height: 100px;
    object-fit: cover;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  }
  
  .preview-info h4 {
    margin: 0 0 10px 0;
    color: #333;
    font-size: 18px;
    font-weight: 600;
  }
  
  .preview-info p {
    margin: 0;
    color: #666;
    font-size: 14px;
    font-weight: 500;
  }
  
  /* ========== 手机端订单三列布局样式 ========== */
  .order-list-mobile {
    padding: 0;
  }
  
  .order-card-mobile {
    background: var(--bg-card);
    border-radius: 12px;
    margin-bottom: 16px;
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
    overflow: hidden;
    border: 1px solid var(--bd-card);
  }
  
  .order-header-mobile {
    padding: 12px 16px;
    border-bottom: 1px solid #f0f0f0;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
  }
  
  .order-info {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 8px;
    font-size: 12px;
    color: #666;
  }
  
  .order-time {
    color: #888;
    flex: 1;
  }
  
  .order-id {
    color: #409eff;
    font-weight: 500;
    margin-left: 10px;
    text-align: right;
  }
  
  .buyer-status {
    display: flex;
    justify-content: space-between;
    align-items: center;
  }
  
  .buyer-name-mobile {
    color: #27ba9b;
    font-size: 13px;
    font-weight: 500;
  }
  
  .status-mobile {
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 500;
    text-align: center;
    min-width: 60px;
  }
  
  .status-mobile.pending-payment {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  .status-mobile.pending-shipment {
    color: #409eff;
    background: #ecf5ff;
    border: 1px solid #d9ecff;
  }
  
  .status-mobile.pending-receipt {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  .status-mobile.pending-review {
    color: #67c23a;
    background: #f0f9eb;
    border: 1px solid #e1f3d8;
  }
  
  .status-mobile.completed {
    color: #67c23a;
    background: #f0f9eb;
    border: 1px solid #e1f3d8;
  }
  
  .status-mobile.cancelled {
    color: #909399;
    background: #f4f4f5;
    border: 1px solid #e9e9eb;
  }
  
  .status-mobile.after-sale {
    color: #e6a23c;
    background: #fdf6ec;
    border: 1px solid #fde2d0;
  }
  
  /* 三列布局主体 */
  .order-body-mobile {
    display: flex;
    padding: 12px 0;
    border-bottom: 1px solid #f0f0f0;
  }
  
  .column {
    flex: 1;
    padding: 0 12px;
    min-height: 120px;
    display: flex;
    flex-direction: column;
  }
  
  .column-label {
    font-size: 12px;
    color: #999;
    margin-bottom: 8px;
    font-weight: 500;
    text-align: center;
    padding-bottom: 6px;
    border-bottom: 1px dashed #eee;
  }
  
  /* 第一列：商品信息 */
  .product-column {
    border-right: 1px solid #f0f0f0;
  }
  
  .goods-list-mobile {
    flex: 1;
    overflow-y: auto;
    max-height: 140px;
    padding-right: 4px;
  }
  
  .goods-item-mobile {
    display: flex;
    align-items: center;
    padding: 8px 0;
    border-bottom: 1px solid #f8f8f8;
    cursor: pointer;
  }
  
  .goods-item-mobile:last-child {
    border-bottom: none;
  }
  
  .goods-img-mobile {
    width: 40px;
    height: 40px;
    border-radius: 6px;
    object-fit: cover;
    flex-shrink: 0;
    margin-right: 10px;
  }
  
  .goods-info-mobile {
    flex: 1;
    min-width: 0;
  }
  
  .goods-name-mobile {
    font-size: 13px;
    color: #333;
    line-height: 1.3;
    margin-bottom: 4px;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
  
  .goods-price-mobile {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 12px;
  }
  
  .goods-price-mobile .price {
    color: #e60012;
    font-weight: 600;
    font-size: 13px;
  }
  
  .goods-price-mobile .quantity {
    color: #666;
  }
  
  /* 第二列：买家信息和总金额 */
  .buyer-column {
    border-right: 1px solid #f0f0f0;
  }
  
  .buyer-info-mobile {
    flex: 1;
    display: flex;
    flex-direction: column;
  }
  
  .receiver-name {
    font-size: 14px;
    font-weight: 500;
    color: #333;
    margin-bottom: 4px;
    text-align: center;
  }
  
  .receiver-phone {
    font-size: 13px;
    color: #666;
  }
  
  .amount-mobile {
    text-align: center;
    padding: 10px 0;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    border-radius: 8px;
  }
  
  .total-label {
    font-size: 12px;
    color: #666;
    margin-bottom: 4px;
  }
  
  .total-price-mobile {
    font-size: 18px;
    font-weight: 700;
    color: #e60012;
    margin-bottom: 4px;
  }
  
  .pay-type-mobile {
    font-size: 11px;
    color: #666;
    background: #fff;
    padding: 2px 8px;
    border-radius: 10px;
    display: inline-block;
    border: 1px solid #e0e0e0;
  }
  
  /* 第三列：操作按钮 */
  .action-column {
    display: flex;
    flex-direction: column;
  }
  
  .actions-mobile {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: center;
    gap: 10px;
    padding: 0 4px;
  }
  
  .actions-mobile button {
    width: 100%;
    padding: 10px 8px;
    border: none;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    white-space: nowrap;
  }
  
  .btn-confirm {
    background: linear-gradient(135deg, #409eff 0%, #66b1ff 100%);
    color: white;
    box-shadow: 0 2px 6px rgba(64, 158, 255, 0.2);
  }
  
  .btn-confirm:hover {
    background: linear-gradient(135deg, #66b1ff 0%, #409eff 100%);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
  }
  
  .btn-delete {
    background: linear-gradient(135deg, #f56c6c 0%, #f78989 100%);
    color: white;
    box-shadow: 0 2px 6px rgba(245, 108, 108, 0.2);
  }
  
  .btn-delete:hover {
    background: linear-gradient(135deg, #f78989 0%, #f56c6c 100%);
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(245, 108, 108, 0.3);
  }
  
  .after-sale-status-mobile {
    padding: 8px;
    border-radius: 8px;
    font-size: 12px;
    text-align: center;
    font-weight: 500;
    margin-top: 8px;
  }
  
  .after-sale-status-mobile.pending {
    background-color: #fff8e6;
    color: #e67e22;
    border: 1px solid #ffe7ba;
  }
  
  .after-sale-status-mobile.approved {
    background-color: #e8f6f1;
    color: #5EB69C;
    border: 1px solid #c2e7b9;
  }
  
  .after-sale-status-mobile.rejected {
    background-color: #fdeaea;
    color: #e74c3c;
    border: 1px solid #fbc4c4;
  }
  
  /* 滚动条样式 */
  .goods-list-mobile::-webkit-scrollbar {
    width: 3px;
  }
  
  .goods-list-mobile::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 3px;
  }
  
  .goods-list-mobile::-webkit-scrollbar-thumb {
    background: #c1c1c1;
    border-radius: 3px;
  }
  
  .goods-list-mobile::-webkit-scrollbar-thumb:hover {
    background: #a8a8a8;
  }
  
  /* ========== 手机端适配样式 ========== */
  
  /* PC端专属元素 */
  
  /* 手机端专属元素 */
  .mobile-only {
    display: none !important;
  }
  
  /* 手机端返回按钮 */
  .mobile-back-btn {
    display: flex;
    align-items: center;
    background: none;
    border: none;
    color: var(--text-primary, #333333);
    font-size: 16px;
    cursor: pointer;
    padding: 8px 0;
  }
  
  .mobile-back-btn .iconfont {
    font-size: 18px;
    margin-right: 8px;
  }
  @media (max-width:1240px) {
  .order-header{
    width: 100%;
  }
}
  /* 手机端适配 */
  @media (max-width: 768px) {
    /* 隐藏PC端元素，显示手机端元素 */
    .pc-only {
      display: none !important;
    }
    
    .back-text{
      display: block;
    }
    
    .mobile-only {
      display: flex !important;
    }
    
    /* 调整顶部栏 */
    .order-header {
      width: 100%;
      padding: 10px 16px;
      justify-content: flex-start;
    }
    
    .order-title {
      position: static;
      margin-left: 16px;
      border-left: none;
      text-align: end;
    }
    
    .order-title span {
      margin-left: 0;
      font-size: 16px;
    }
    
    .main-order {
      padding: 0 12px;
    }
    
    /* 标签页导航适配 */
    .order-tab-nav {
      overflow-x: auto;
      -webkit-overflow-scrolling: touch;
      margin-bottom: 15px;
    }
    
    .order-tab-po {
      flex-wrap: nowrap;
      padding-bottom: 5px;
    }
    
    .order-tab {
      padding: 10px 20px;
      font-size: 14px;
      white-space: nowrap;
      flex-shrink: 0;
    }
    
    /* ========== 待售出商品两列布局 ========== */
    .product-grid {
      grid-template-columns: repeat(2, 1fr) !important;
      gap: 12px !important;
      padding: 10px 0 !important;
    }
    
    .product-card {
      border-radius: 8px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    }
    
    .product-image {
      height: 120px !important;
    }
    
    .product-info {
      padding: 12px !important;
    }
    
    .product-name {
      font-size: 14px;
      height: 2.8em;
    }
    
    .product-price,
    .product-stock,
    .product-rating {
      font-size: 12px;
      margin-bottom: 4px;
    }
    
    .price-value {
      font-size: 14px;
    }
    
    .price-label,
    .stock-label,
    .rating-label {
      min-width: 40px;
    }
    
    .rating-stars :deep(.el-rate__icon) {
      font-size: 12px;
    }
    
    .product-actions {
      gap: 8px;
      margin-top: 8px;
    }
    
    .edit-stock-btn,
    .delete-product-btn {
      padding: 8px 10px !important;
      font-size: 12px !important;
      width: 100%;
    }
    
    /* ========== PC端订单列表适配 ========== */
    .order-table {
      display: block;
      overflow-x: auto;
      font-size: 14px;
      border-radius: 0;
      box-shadow: none;
    }
    
    .order-table thead {
      display: none;
    }
    
    .order-table tbody,
    .order-table tr {
      display: block;
      width: 100%;
    }
    
    .order-head td {
      padding: 10px 12px;
      font-size: 12px;
    }
    
    .order-body td {
      padding: 12px;
      border-bottom: 1px solid #eee;
    }
    
    /* 订单详情中的商品项 */
    .goods-item {
      padding: 8px;
      gap: 10px;
      align-items: center;
    }
    
    .p-img {
      width: 60px !important;
      height: 60px !important;
      flex-shrink: 0;
    }
    
    .p-msg {
      flex: 1;
      min-width: 0;
    }
    
    .p-name {
      font-size: 14px;
      margin-bottom: 4px;
      line-height: 1.3;
    }
    
    .p-spec {
      gap: 10px;
      font-size: 13px;
    }
    
    /* 买家信息 */
    .buyer-info {
      padding: 8px 0;
    }
    
    .buyer-name {
      font-size: 14px;
    }
    
    .buyer-phone {
      font-size: 13px;
    }
    
    /* 金额 */
    .amount {
      padding: 8px 0;
    }
    
    .total-price {
      font-size: 16px;
    }
    
    .pay-type {
      font-size: 13px;
    }
    
    /* 状态 */
    .status {
      padding: 5px 8px;
      font-size: 12px;
      min-width: 60px;
    }
    
    .goods-item {
      padding-right: 0;
    }
    
    /* 订单头部信息 */
    .order-time,
    .order-id,
    .buyer-name {
      font-size: 12px;
      margin-right: 10px;
      display: inline-block;
    }
    
    /* 空状态 */
    .empty-state {
      padding: 60px 20px;
    }
    
    .empty-state i {
      font-size: 40px;
    }
    
    .empty-state p {
      font-size: 14px;
    }
    .order-list-mobile{
      display: block !important;
    }
    /* 加载和错误状态 */
    .loading-container,
    .error-container {
      padding: 30px 0;
    }
    
    .retry-button {
      padding: 8px 16px;
      font-size: 14px;
    }
    
    /* 对话框适配 */
    :deep(.el-dialog) {
      width: 90% !important;
      margin: 20px auto !important;
    }
    
    /* ========== 手机端订单三列布局适配 ========== */
    .order-body-mobile {
      padding: 8px 0;
    }
    
    .column {
      padding: 0 8px;
    }
    
    .goods-img-mobile {
      width: 35px;
      height: 35px;
      margin-right: 8px;
    }
    
    .goods-name-mobile {
      font-size: 12px;
    }
    
    .goods-price-mobile {
      font-size: 11px;
    }
    
    .receiver-name {
      font-size: 13px;
    }
    
    .receiver-phone {
      font-size: 12px;
    }
    
    .total-price-mobile {
      font-size: 16px;
    }
    
    .actions-mobile button {
      padding: 8px 6px;
      font-size: 12px;
    }
  }
  
  /* 小屏幕手机进一步优化 */
  @media (max-width: 375px) {
    .order-tab {
      padding: 8px 16px;
      font-size: 13px;
    }
    
    .product-grid {
      gap: 8px !important;
    }
    
    .product-image {
      height: 100px !important;
    }
    
    .product-info {
      padding: 10px !important;
    }
    
    .product-name {
      font-size: 13px;
    }
    
    .product-price,
    .product-stock,
    .product-rating {
      font-size: 11px;
    }
    
    .price-value {
      font-size: 13px;
    }
    
    .edit-stock-btn,
    .delete-product-btn {
      padding: 6px 8px !important;
      font-size: 11px !important;
    }
    
    .goods-item {
      padding: 6px;
    }
    
    .p-img {
      width: 50px !important;
      height: 50px !important;
    }
    
    .p-name {
      font-size: 13px;
    }
    
    .p-spec {
      font-size: 12px;
    }
    
    /* 手机端订单三列布局进一步优化 */
    .order-body-mobile {
      padding: 6px 0;
    }
    
    .column {
      padding: 0 6px;
    }
    
    .goods-img-mobile {
      width: 32px;
      height: 32px;
      margin-right: 6px;
    }
    
    .goods-name-mobile {
      font-size: 11px;
    }
    
    .goods-price-mobile {
      font-size: 10px;
    }
    
    .receiver-name {
      font-size: 12px;
    }
    
    .receiver-phone {
      font-size: 11px;
    }
    
    .total-price-mobile {
      font-size: 15px;
    }
    
    .actions-mobile button {
      padding: 6px 4px;
      font-size: 11px;
    }
  }
  
  /* 中屏幕手机优化 */
  @media (min-width: 376px) and (max-width: 768px) {
    .order-body-mobile {
      padding: 10px 0;
    }
    
    .column {
      padding: 0 10px;
    }
    
    .goods-img-mobile {
      width: 45px;
      height: 45px;
    }
  }
  
  /* 滚动条样式 */
  ::-webkit-scrollbar {
    width: 6px;
    height: 6px;
  }
  
  ::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 3px;
  }
  
  ::-webkit-scrollbar-thumb {
    background: #c1c1c1;
    border-radius: 3px;
  }
  
  ::-webkit-scrollbar-thumb:hover {
    background: #a8a8a8;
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
  
  .product-card,
  .order-table,
  .empty-state,
  .order-card-mobile {
    animation: fadeIn 0.5s ease-out;
  }
  </style>