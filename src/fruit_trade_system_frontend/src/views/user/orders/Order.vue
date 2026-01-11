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
        <span>订单</span>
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
              v-if="(tab.id === '2' || tab.id === '4') && tabCounts[tab.id] > 0" 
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
        <button class="retry-button" @click="loadOrders">重试</button>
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
                <span class="seller-name pc-only">卖家：{{ order.sellerName }}</span>
                <!-- 订单售后状态 -->
                <span 
                  v-if="hasAfterSaleInOrder(order)"
                  class="order-after-sale-status"
                  :class="getOrderAfterSaleStatusClass(order)"
                >
                  售后中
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
                      <!-- 单个商品的售后状态 -->
                      <div v-if="item.afterSaleStatusText" class="item-after-sale-status">
                        <span :class="getItemAfterSaleStatusClass(item.afterSaleStatus)">
                          {{ item.afterSaleStatusText }}
                        </span>
                      </div>
                    </div>
                  </div>
                </div>
              </td>
              <td>
                <div class="buyer-info">
                  <div class="buyer-name">{{ order.receiverName }}</div>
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
                  <!-- 待付款状态：取消订单、立即支付 -->
                  <a 
                    v-if="order.orderStatus === 1" 
                    href="javascript:;" 
                    class="order-cancel"
                    @click="cancelOrder(order)"
                  >
                    取消订单
                  </a>
                  <a 
                    v-if="order.orderStatus === 1" 
                    href="javascript:;" 
                    class="order-pay"
                    @click="payOrder(order)"
                  >
                    立即支付
                  </a>
                  
                  <!-- 待收货状态：确认收货 -->
                  <a 
                    v-if="order.orderStatus === 3" 
                    href="javascript:;" 
                    class="order-confirm"
                    @click="confirmReceipt(order)"
                  >
                    确认收货
                  </a>
                  
                  <!-- 待评价状态：评价 -->
                  <a 
                    v-if="order.orderStatus === 4" 
                    href="javascript:;" 
                    class="order-review"
                    @click="reviewOrder(order)"
                  >
                    评价
                  </a>
                  
                  <!-- 可申请售后的订单状态：申请售后 -->
                  <a 
                    v-if="canApplyAfterSale(order.orderStatus) && !hasAfterSaleInOrder(order)"
                    href="javascript:;" 
                    class="order-after-sale"
                    @click="openOrderAfterSaleModal(order)"
                  >
                    申请售后
                  </a>
                  
                  <!-- 售后中的订单：查看售后 -->
                  <a 
                    v-if="hasAfterSaleInOrder(order)"
                    href="javascript:;" 
                    class="view-after-sale"
                    @click="openOrderAfterSaleModal(order)"
                  >
                    查看售后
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
        <div v-if="!loading && !error" class="order-list-mobile mobile-only">
          <div v-for="order in filteredOrders" :key="order.orderNo" class="order-card-mobile">
            <!-- 订单头部信息 -->
            <div class="order-header-mobile">
              <div class="order-info">
                <span class="order-time">{{ formatDate(order.createdAt) }}</span>
                <span class="order-id">{{ order.orderNo }}</span>
              </div>
              <div class="buyer-status">
                <span class="seller-name-mobile">卖家：{{ order.sellerName }}</span>
                <div class="status-mobile" :class="getStatusClass(order.orderStatus)">
                  {{ order.orderStatusText }}
                </div>
              </div>
            </div>

            <!-- 订单售后状态标签 -->
            <div 
              v-if="hasAfterSaleInOrder(order)"
              class="order-after-sale-status-mobile"
              :class="getOrderAfterSaleStatusClass(order)"
            >
              售后中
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
                      <!-- 单个商品的售后状态 -->
                      <div v-if="item.afterSaleStatus" class="item-after-sale-status-mobile">
                        <span :class="getItemAfterSaleStatusClass(item.afterSaleStatus)">
                          {{ getAfterSaleStatusText(item.afterSaleStatus) }}
                        </span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- 第二列：买家信息和总金额 -->
              <div class="column buyer-column">
                <div class="column-label">收货人/金额</div>
                <div class="buyer-info-mobile">
                  <div class="receiver-info">
                    <div class="receiver-name">{{ order.receiverName }}</div>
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
                  <!-- 待付款状态 -->
                  <button 
                    v-if="order.orderStatus === 1" 
                    class="btn-cancel"
                    @click="cancelOrder(order)"
                  >
                    取消订单
                  </button>
                  <button 
                    v-if="order.orderStatus === 1" 
                    class="btn-pay"
                    @click="payOrder(order)"
                  >
                    立即支付
                  </button>
                  
                  <!-- 待收货状态 -->
                  <button 
                    v-if="order.orderStatus === 3" 
                    class="btn-confirm"
                    @click="confirmReceipt(order)"
                  >
                    确认收货
                  </button>
                  
                  <!-- 待评价状态 -->
                  <button 
                    v-if="order.orderStatus === 4" 
                    class="btn-review"
                    @click="reviewOrder(order)"
                  >
                    评价
                  </button>
                  
                  <!-- 可申请售后 -->
                  <button 
                    v-if="canApplyAfterSale(order.orderStatus) && !hasAfterSaleInOrder(order)"
                    class="btn-after-sale"
                    @click="openOrderAfterSaleModal(order)"
                  >
                    申请售后
                  </button>
                  
                  <!-- 售后中状态 -->
                  <button 
                    v-if="hasAfterSaleInOrder(order)"
                    class="btn-view-after-sale"
                    @click="openOrderAfterSaleModal(order)"
                  >
                    查看售后
                  </button>
                  
                  <!-- 已取消状态 -->
                  <button 
                    v-if="order.orderStatus === 6" 
                    class="btn-delete"
                    @click="deleteOrder(order)"
                  >
                    删除订单
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 订单列表空状态 -->
        <div v-if="!loading && filteredOrders.length === 0" class="empty-state">
          <i class="fas fa-box-open"></i>
          <p>暂无订单</p>
          <button class="go-shopping-btn" @click="goShopping">去购物</button>
        </div>
      </template>
    </div>

    <!-- 订单售后选择模态框 -->
    <OrderAfterSaleModal
      v-if="showOrderAfterSaleModal"
      :show="showOrderAfterSaleModal"
      :order="selectedOrder"
      @close="closeOrderAfterSaleModal"
      @select-item="handleSelectAfterSaleItem"
      @cancel-success="handleCancelSuccess"
    />
    
    <!-- 售后申请模态框 -->
    <AfterSaleModal
      v-if="showAfterSaleModal"
      :show="showAfterSaleModal"
      :order-item="selectedOrderItem"
      :order="selectedOrder"
      @close="closeAfterSaleModal"
      @success="handleAfterSaleSuccess"
    />
    
    <!-- 评论模态框 -->
    <CommentModal 
      v-if="selectedOrder"
      :show="showCommentModal"
      :order="selectedOrder"
      @close="closeCommentModal"
      @refresh="loadOrders"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox, ElLoading } from 'element-plus'
import Searchbox from '@/components/common/Searchbox.vue'
import OrderAfterSaleModal from './OrderAfterSaleModal.vue'
import AfterSaleModal from './AfterSaleModal.vue'
import CommentModal from './CommentModal.vue'
import { useOrderStore } from '@/stores/orderStore'
import { useAuthStore } from '@/stores/authStore'
import { useCommentStore } from '@/stores/commentStore'
import { useAfterSaleStore } from '@/stores/afterSaleStore'
import { requestUtils } from '@/utils/request'

const commentStore = useCommentStore()
const router = useRouter()
const orderStore = useOrderStore()
const authStore = useAuthStore()
const afterSaleStore = useAfterSaleStore()

// 响应式数据
const activeTab = ref('1')
const searchKeyword = ref('')
const showOrderAfterSaleModal = ref(false)
const showAfterSaleModal = ref(false)
const showCommentModal = ref(false)
const selectedOrder = ref(null)
const selectedOrderItem = ref(null)
const loading = ref(false)
const error = ref('')

// 标签页数据
const tabs = ref([
  { id: '1', name: '全部订单' },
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
    // 建立标签ID到状态码的映射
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
    if (activeTab.value === '8') {
      // 售后中标签：过滤出有售后状态的商品
      filtered = filtered.filter(order => 
        order.items.some(item => item.afterSaleStatus && [1, 2, 3, 4, 5].includes(item.afterSaleStatus))
      )
    } else {
      filtered = filtered.filter(order => order.orderStatus === status)
    }
  }
  
  // 根据搜索关键词过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    filtered = filtered.filter(order => 
      order.orderNo.toLowerCase().includes(keyword) ||
      order.sellerName.toLowerCase().includes(keyword) ||
      order.items.some(item => item.productName.toLowerCase().includes(keyword))
    )
  }
  
  return filtered
})

const tabCounts = computed(() => {
  const counts = {
    '2': 0, // 待付款
    '4': 0, // 待收货
    '8': 0  // 售后中
  }
  
  // 遍历所有订单进行统计
  orderStore.orderList.forEach(order => {
    // 统计待付款（orderStatus === 1）
    if (order.orderStatus === 1) {
      counts['2']++
    }
    
    // 统计待收货（orderStatus === 3）
    if (order.orderStatus === 3) {
      counts['4']++
    }
    
    // 统计售后中（有售后状态的商品）
    const hasAfterSale = order.items.some(item => 
      item.afterSaleStatus && [1, 2, 3, 4, 5].includes(item.afterSaleStatus)
    )
    if (hasAfterSale) {
      counts['8']++
    }
  })
  
  return counts
})

// 方法
const switchTab = async (tabId) => {
  activeTab.value = tabId
  await loadOrders()
}

const handleSearch = () => {
  // 搜索逻辑已经在计算属性中处理
}

const clearError = () => {
  error.value = ''
}

const loadOrders = async () => {
  loading.value = true
  error.value = ''
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    let status
    if (activeTab.value !== '1' && activeTab.value !== '8') {
      const tabToStatusMap = {
        '2': 1, // 待付款
        '3': 2, // 待发货
        '4': 3, // 待收货
        '5': 4, // 待评价
        '6': 5, // 已完成
        '7': 6, // 已取消
      }
      status = tabToStatusMap[activeTab.value]
    }
    const success = await orderStore.fetchOrderList(0, status)
    if (!success) {
      error.value = orderStore.error || '加载订单列表失败'
    }
  } catch (err) {
    error.value = '加载订单列表失败，请重试'
    console.error('加载订单列表失败:', err)
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

const formatDate = (dateString) => {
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
  event.target.src = 'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29f5fe22-a883-465d-9140-6323d791b8a4.png'
}

const getPayWayText = (payWay) => {
  const payWayMap = {
    1: '支付宝',
    2: '微信支付',
    3: '余额支付'
  }
  return payWayMap[payWay] || '未知支付方式'
}

const getStatusClass = (status) => {
  const statusClassMap = {
    1: 'pending-payment', // 待付款
    2: 'pending-shipment', // 待发货
    3: 'pending-receipt', // 待收货
    4: 'pending-review', // 待评价
    5: 'completed', // 已完成
    6: 'cancelled', // 已取消
  }
  return statusClassMap[status] || ''
}

// 判断订单状态是否可以申请售后
const canApplyAfterSale = (orderStatus) => {
  // 待评价（4）和已完成（5）的订单可以申请售后
  return orderStatus === 4 || orderStatus === 5
}

// 检查订单是否有售后中的商品
const hasAfterSaleInOrder = (order) => {
  return order.items.some(item => item.afterSaleStatus && [1, 2, 3].includes(item.afterSaleStatus))
}

// 获取订单售后状态样式
const getOrderAfterSaleStatusClass = (order) => {
  // 如果订单中有售后中的商品，显示"售后中"
  return hasAfterSaleInOrder(order) ? 'processing' : ''
}

// 获取售后状态文本
const getAfterSaleStatusText = (status) => {
  const statusMap = {
    1: '待商家审核',
    2: '待管理员审核',
    3: '退款处理中',
    4: '已完成',
    5: '已驳回',
    6: '已取消',
    7: '强制执行中'
  }
  return statusMap[status] || ''
}

// 获取商品售后状态样式类
const getItemAfterSaleStatusClass = (status) => {
  const classMap = {
    1: 'pending',
    2: 'pending',
    3: 'processing',
    4: 'completed',
    5: 'rejected',
    6: 'cancelled',
    7: 'completed'
  }
  return classMap[status] || ''
}

// 打开订单售后选择模态框
const openOrderAfterSaleModal = (order) => {
  selectedOrder.value = order
  showOrderAfterSaleModal.value = true
}

// 关闭订单售后选择模态框
const closeOrderAfterSaleModal = () => {
  showOrderAfterSaleModal.value = false
  selectedOrder.value = null
}

const handleCancelSuccess = () => {
  ElMessage.success('取消售后申请成功')
  // 重新加载订单列表以更新售后状态
  requestUtils.clearCacheForUrl(`/order/user/list`)
  loadOrders()
}

// 处理选择售后商品
const handleSelectAfterSaleItem = async (orderItem) => {
  selectedOrderItem.value = orderItem
  showOrderAfterSaleModal.value = false
  showAfterSaleModal.value = true
}

// 关闭售后申请模态框
const closeAfterSaleModal = () => {
  showAfterSaleModal.value = false
  selectedOrderItem.value = null
}

// 处理售后申请成功
const handleAfterSaleSuccess = (afterSaleNo) => {
  closeAfterSaleModal()
  // 重新加载订单列表以更新售后状态
  requestUtils.clearCacheForUrl(`/order/user/list`)
  loadOrders()
}

// 订单操作
const cancelOrder = async (order) => {
  try {
    await ElMessageBox.confirm('确定要取消这个订单吗？', '提示', {
      type: 'warning'
    })
    
    const reason = await ElMessageBox.prompt('请输入取消原因', '取消原因', {
      inputPlaceholder: '例如：不想买了',
      inputValidator: (value) => {
        if (!value) {
          return '取消原因不能为空'
        }
        return true
      }
    })
    
    const result = await orderStore.cancelOrder(order.orderNo, reason.value)
    if (result.success) {
      ElMessage.success('取消订单成功')
      await loadOrders() // 重新加载订单列表
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    if (error === 'cancel') {
      // 用户取消操作
    } else {
      ElMessage.error('取消订单失败')
    }
  }
}

const payOrder = (order) => {
  router.push({
    path: '/payment',
    query: {
      orderNo: order.orderNo,
      totalAmount: order.payAmount.toFixed(2),
      from: 'order'
    }
  })
}

const confirmReceipt = async (order) => {
  try {
    await ElMessageBox.confirm('确定要确认收货吗？确认后订单将完成', '提示', {
      type: 'warning'
    })
    
    const result = await orderStore.confirmReceipt(order.orderNo)
    if (result.success) {
      ElMessage.success('确认收货成功')
      requestUtils.clearCacheForUrl(`/order/user/list`)
      requestUtils.clearCacheForUrl(`/api/coupon/list`)
      await loadOrders()
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    if (error === 'cancel') {
      // 用户取消操作
    } else {
      ElMessage.error('确认收货失败')
    }
  }
}

const reviewOrder = async (order) => {
  const hasPending = order.items.some(item => item.reviewStatus === 0)
  if (!hasPending) {
    ElMessage.warning('该订单已评价完成')
    return
  }
  
  selectedOrder.value = order
  showCommentModal.value = true
}

const closeCommentModal = () => {
  showCommentModal.value = false
  selectedOrder.value = null
}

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

const goToProductDetail = (productId) => {
  router.push(`/detail/${productId}`)
}

const goToHome = () => {
  router.push('/home')
}

// 返回个人中心
const goBackToMy = () => {
  router.push('/my')
}

const goShopping = () => {
  router.push('/home')
}

onMounted(async () => {
  if (!authStore.userInfo) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }
  
  await loadOrders()
  commentStore.reset()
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

.searchbox {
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

.only-media {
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

.operate a.order-cancel {
  color: #f56c6c;
  border-color: #f56c6c;
}

.operate a.order-cancel:hover {
  background: #f56c6c;
  color: white;
  border-color: #f56c6c;
}

.operate a.order-pay {
  color: #e6a23c;
  border-color: #e6a23c;
}

.operate a.order-pay:hover {
  background: #e6a23c;
  color: white;
  border-color: #e6a23c;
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

.operate a.order-review,
.operate a.order-after-sale,
.operate a.view-after-sale {
  color: #27ba9b;
  border-color: #27ba9b;
}

.operate a.order-review:hover,
.operate a.order-after-sale:hover,
.operate a.view-after-sale:hover {
  background: #27ba9b;
  color: white;
  border-color: #27ba9b;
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

/* 订单头部信息样式 */
.order-time,
.order-id,
.seller-name {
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

.seller-name {
  color: #27ba9b;
  font-weight: 500;
}

/* 售后状态标签 */
.order-after-sale-status {
  display: inline-block;
  padding: 4px 8px;
  border-radius: 4px;
  font-size: 12px;
  margin-left: 10px;
  font-weight: 500;
}

.order-after-sale-status.processing {
  background-color: #fff8e6;
  color: #e67e22;
  border: 1px solid #ffe7ba;
}

/* 商品售后状态 */
.item-after-sale-status {
  margin-top: 5px;
}

.item-after-sale-status span {
  display: inline-block;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 11px;
  font-weight: 500;
}

.item-after-sale-status .pending {
  background-color: #fff8e6;
  color: #e67e22;
}

.item-after-sale-status .processing {
  background-color: #e8f6f1;
  color: #5EB69C;
}

.item-after-sale-status .rejected {
  background-color: #fdeaea;
  color: #e74c3c;
}

.item-after-sale-status .completed {
  background-color: #f0f9eb;
  color: #67c23a;
}

.item-after-sale-status .cancelled {
  background-color: #f4f4f5;
  color: #909399;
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

.go-shopping-btn {
  margin-top: 15px;
  padding: 10px 20px;
  background: #27ba9b;
  color: white;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.go-shopping-btn:hover {
  background: #1e9e85;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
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

.seller-name-mobile {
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

/* 订单售后状态标签 */
.order-after-sale-status-mobile {
  padding: 8px 16px;
  background: #fff8e6;
  color: #e67e22;
  font-size: 12px;
  font-weight: 500;
  border-bottom: 1px solid #ffe7ba;
}

.order-after-sale-status-mobile.processing {
  background: #e8f6f1;
  color: #5EB69C;
  border-color: #c2e7b9;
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

/* 商品售后状态 */
.item-after-sale-status-mobile {
  margin-top: 4px;
}

.item-after-sale-status-mobile span {
  display: inline-block;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 10px;
  font-weight: 500;
}

.item-after-sale-status-mobile .pending {
  background-color: #fff8e6;
  color: #e67e22;
}

.item-after-sale-status-mobile .processing {
  background-color: #e8f6f1;
  color: #5EB69C;
}

.item-after-sale-status-mobile .rejected {
  background-color: #fdeaea;
  color: #e74c3c;
}

.item-after-sale-status-mobile .completed {
  background-color: #f0f9eb;
  color: #67c23a;
}

.item-after-sale-status-mobile .cancelled {
  background-color: #f4f4f5;
  color: #909399;
}

/* 第二列：买家信息和总金额 */
.buyer-column {
  border-right: 1px solid #f0f0f0;
}

.buyer-info-mobile {
  flex: 1;
  display: flex;
  justify-content: center;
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
  text-align: center;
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

.btn-cancel {
  background: linear-gradient(135deg, #f56c6c 0%, #f78989 100%);
  color: white;
  box-shadow: 0 2px 6px rgba(245, 108, 108, 0.2);
}

.btn-cancel:hover {
  background: linear-gradient(135deg, #f78989 0%, #f56c6c 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(245, 108, 108, 0.3);
}

.btn-pay {
  background: linear-gradient(135deg, #e6a23c 0%, #eeb45f 100%);
  color: white;
  box-shadow: 0 2px 6px rgba(230, 162, 60, 0.2);
}

.btn-pay:hover {
  background: linear-gradient(135deg, #eeb45f 0%, #e6a23c 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(230, 162, 60, 0.3);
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

.btn-review,
.btn-after-sale,
.btn-view-after-sale {
  background: linear-gradient(135deg, #27ba9b 0%, #3bd1b0 100%);
  color: white;
  box-shadow: 0 2px 6px rgba(39, 186, 155, 0.2);
}

.btn-review:hover,
.btn-after-sale:hover,
.btn-view-after-sale:hover {
  background: linear-gradient(135deg, #3bd1b0 0%, #27ba9b 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(39, 186, 155, 0.3);
}

.btn-delete {
  background: linear-gradient(135deg, #909399 0%, #a6a9ad 100%);
  color: white;
  box-shadow: 0 2px 6px rgba(144, 147, 153, 0.2);
}

.btn-delete:hover {
  background: linear-gradient(135deg, #a6a9ad 0%, #909399 100%);
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(144, 147, 153, 0.3);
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

.back-text {
  display: none;
  font-weight: 500;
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

  .back-text {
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
  .seller-name {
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

  .order-list-mobile {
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

.order-table,
.empty-state,
.order-card-mobile {
  animation: fadeIn 0.5s ease-out;
}
</style>