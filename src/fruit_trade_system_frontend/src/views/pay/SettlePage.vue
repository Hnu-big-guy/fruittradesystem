<template>
  <div class="settle-page">
    <div class="container">
      <h1 class="page-title">
        <i class="fas fa-shopping-cart"></i>
        订单结算
        <span v-if="isDirectBuy" class="source-tag">({{ directBuySource === 'rank' ? '来自排行榜' : '来自商品详情' }})</span>
      </h1>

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
        <button class="retry-button" @click="loadSettlementData">重试</button>
      </div>

      <!-- 正常内容 -->
      <div v-else class="checkout-content">
        <!-- 订单信息 -->
        <OrderInfo 
          :items="orderItems"
          :seller-groups="sellerGroups"
          :is-direct-buy="isDirectBuy"
          :direct-buy-quantity="directBuyQuantity"
          :direct-buy-product="directBuyProduct"
        />
        
        <!-- 配送地址 -->
        <div class="address-section">
          <h3 class="section-title">配送地址</h3>
          
          <button class="newadd" @click="openAddAddressDialog">
            <span class="iconfont icon-add"></span>
            新增收货地址
          </button>

          <!-- 地址列表 -->
          <div class="address-list">
            <div 
              v-for="address in addresses" 
              :key="address.id"
              class="address-item"
              :class="{ selected: address.id === selectedAddress, 'default-address': address.isDefault }"
              @click="selectAddress(address.id)"
            >
              <div class="address-header">
                <span class="recipient">{{ address.name }}</span>
                <span v-if="address.isDefault" class="default-tag">默认地址</span>
                <span class="del" @click.stop="deleteAddress(address.id)">删除</span>
              </div>
              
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
                
                <div class="address-actions">
                  <a href="javascript:;" @click.stop="editAddress(address)" class="edit-link">
                    编辑
                  </a>
                  <a 
                    href="javascript:;" 
                    @click.stop="setDefault(address.id)" 
                    v-if="!address.isDefault"
                    class="set-default-link"
                  >
                    设为默认
                  </a>
                </div>
              </div>
            </div>

            <!-- 空状态 -->
            <div v-if="addresses.length === 0" class="empty-state">
              <span class="iconfont icon-address"></span>
              <h4>暂无收货地址</h4>
              <p>您还没有添加任何收货地址</p>
            </div>
          </div>
        </div>
        
        <!-- 优惠券选择 -->
        <CouponSelection 
          :coupons="availableCoupons"
          :selected-coupon="selectedCoupon"
          :selected-coupon-for-seller-id="selectedCouponForSellerId"
          :seller-groups="sellerGroups"
          :order-amount="orderSummary.subtotal"
          :is-direct-buy="isDirectBuy"
          @select-coupon="selectCoupon"
          @select-seller="handleSelectSellerForCoupon"
          @clear-coupon="clearCoupon"
        />
        
        <!-- 订单汇总与支付按钮 -->
        <OrderSummary 
          :summary="orderSummary"
          :loading="nextStepLoading"
          @pay="handleNextStep"
        />
      </div>
    </div>

    <!-- 添加/编辑地址对话框 -->
    <div v-if="showAddressDialog" class="address-dialog">
      <div class="dialog-content">
        <h3>{{ editingAddress ? '编辑地址' : '新增收货地址' }}</h3>
        <form @submit.prevent="handleSaveAddress">
          <div class="form-item">
            <label>收货人：</label>
            <el-input
              v-model="addressForm.name"
              placeholder="请输入收货人姓名"
              clearable
              required
            />
          </div>
          
          <div class="form-item">
            <label>所在地区：</label>
            <el-cascader
              v-model="addressForm.selectedArea"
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
              v-model="addressForm.detail"
              type="textarea"
              placeholder="请输入详细地址"
              :rows="3"
              required
            />
          </div>
          
          <div class="form-item">
            <label>手机号：</label>
            <el-input
              v-model="addressForm.phone"
              placeholder="请输入手机号码"
              maxlength="11"
              clearable
              required
            />
          </div>
          
          <div class="form-item">
            <label>地址标签：</label>
            <el-input
              v-model="addressForm.tag"
              placeholder="如：家、公司、学校（可选）"
              maxlength="20"
              clearable
            />
          </div>
          
          <div class="form-item">
            <el-checkbox v-model="addressForm.isDefault">
              设为默认地址
            </el-checkbox>
          </div>
          
          <div class="dialog-actions">
            <el-button @click="closeAddressDialog" class="btn-cancel">取消</el-button>
            <el-button 
              type="primary" 
              @click="handleSaveAddress" 
              class="btn-confirm"
              :loading="addressLoading"
            >
              保存
            </el-button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, ElMessageBox, ElLoading } from 'element-plus'
import OrderInfo from './OrderInfo.vue'
import OrderSummary from './OrderSummary.vue'
import CouponSelection from './CouponSelection.vue'
import { useOrderStore } from '@/stores/orderStore'
import { useAddressStore } from '@/stores/addressStore'
import { useCartStore } from '@/stores/cartStore'
import { useAuthStore } from '@/stores/authStore'
import { useCouponStore } from '@/stores/couponStore'
import { fruitApi } from '@/apis/fruit'
import { userApi } from '@/apis/user'
import { requestUtils } from '@/utils/request'
import { regionData, codeToText, formatRegionFromCodes, parseRegionToCodes } from '@/utils/areaData'

const router = useRouter()
const route = useRoute()

const orderStore = useOrderStore()
const addressStore = useAddressStore()
const cartStore = useCartStore()
const authStore = useAuthStore()
const couponStore = useCouponStore()

// 状态
const selectedCouponForSellerId = ref(null)
const loading = computed(() => orderStore.loading)
const error = computed(() => orderStore.error)
const showAddressDialog = ref(false)
const editingAddress = ref(null)
const selectedProductIds = ref([])
const nextStepLoading = ref(false)
const addressLoading = ref(false)

// 直接购买相关状态
const directBuyProduct = ref(null)
const directBuyQuantity = ref(1)

// 地址表单数据
const addressForm = ref({
  id: null,
  name: '',
  selectedArea: [],
  detail: '',
  phone: '',
  tag: '',
  isDefault: false
})

// 计算属性
const orderItems = computed(() => orderStore.orderItems)
const sellerGroups = computed(() => orderStore.settlementData?.sellerGroups || [])
const selectedCoupon = computed(() => orderStore.selectedCoupon)
const orderSummary = computed(() => orderStore.orderSummary)

// 判断是否直接购买
const isDirectBuy = computed(() => {
  return route.query.directBuy === 'true'
})

const directBuySource = computed(() => {
  return route.query.source || 'detail'
})

// 可用优惠券
const availableCoupons = computed(() => {
  return couponStore.availableCoupons || []
})

// 判断是否来自排行榜
const isFromRank = computed(() => {
  return route.query.source === 'rank'
})

// 地址相关
const addresses = computed(() => addressStore.getTransformedAddressList())

// 默认地址（如果存在默认地址则选中，否则选中第一个地址）
const selectedAddress = computed(() => {
  if (addresses.value.length === 0) return null
  
  const defaultAddr = addresses.value.find(addr => addr.isDefault)
  if (defaultAddr) {
    return defaultAddr.id
  }
  
  return addresses.value[0]?.id || null
})

// 方法

// 加载地址数据
const loadAddressData = async () => {
  try {
    // 清除地址相关的缓存，确保获取最新数据
    requestUtils.clearCacheForUrl('/addresses/list')
    requestUtils.clearCacheForUrl('/addresses/default')
    
    await addressStore.fetchAddressList()
  } catch (error) {
    console.error('加载地址数据失败:', error)
    // 不阻止整个页面加载，只是地址部分可能为空
  }
}

// 地址选择变化处理
const handleAreaChange = (value) => {
  console.log('选择的地区代码:', value)
}

// 选择地址
const selectAddress = async (addressId) => {
  try {
    // 清除相关缓存
    requestUtils.clearCacheForUrl('/addresses/list')
    requestUtils.clearCacheForUrl('/addresses/default')
    
    // 设置默认地址
    await addressStore.setDefaultAddress(addressId)
    
    // 重新加载地址列表以确保数据最新
    await loadAddressData()
    
    ElMessage.success('默认地址已更新')
  } catch (error) {
    console.error('设置默认地址失败:', error)
    ElMessage.error('设置默认地址失败，请重试')
  }
}

// 打开添加地址对话框
const openAddAddressDialog = () => {
  editingAddress.value = null
  resetAddressForm()
  showAddressDialog.value = true
}

// 编辑地址
const editAddress = (address) => {
  editingAddress.value = address
  
  // 解析地区字符串为代码数组
  const areaCodes = parseRegionToCodes(address.region)
  
  addressForm.value = {
    id: address.id,
    name: address.name,
    selectedArea: areaCodes,
    detail: address.detail,
    phone: address.phone,
    isDefault: address.isDefault,
    tag: address.tag || ''
  }
  
  showAddressDialog.value = true
}

// 关闭地址对话框
const closeAddressDialog = () => {
  showAddressDialog.value = false
  editingAddress.value = null
  resetAddressForm()
  addressStore.clearError()
}

// 重置地址表单
const resetAddressForm = () => {
  addressForm.value = {
    id: null,
    name: '',
    selectedArea: [],
    detail: '',
    phone: '',
    tag: '',
    isDefault: false
  }
}

// 保存地址
const handleSaveAddress = async () => {
  // 表单验证
  if (!addressForm.value.name.trim()) {
    ElMessage.error('请输入收货人姓名')
    return
  }
  
  if (addressForm.value.selectedArea.length !== 3) {
    ElMessage.error('请选择完整的省市区')
    return
  }
  
  if (!addressForm.value.detail.trim()) {
    ElMessage.error('请输入详细地址')
    return
  }
  
  if (!addressForm.value.phone.trim()) {
    ElMessage.error('请输入手机号码')
    return
  }
  
  // 手机号格式验证
  const phoneRegex = /^1[3-9]\d{9}$/
  if (!phoneRegex.test(addressForm.value.phone)) {
    ElMessage.error('请输入正确的手机号码')
    return
  }

  addressLoading.value = true
  try {
    // 构建保存数据
    const saveData = {
      ...addressForm.value,
      userId: authStore.userInfo?.id || 0,
      selectedAreaCodes: addressForm.value.selectedArea,
      region: formatRegionFromCodes(addressForm.value.selectedArea)
    }
    
    let result
    if (editingAddress.value) {
      result = await addressStore.updateAddress(saveData)
    } else {
      result = await addressStore.addAddress(saveData)
    }
    
    if (result.success) {
      ElMessage.success(result.message)
      closeAddressDialog()
      // 重新加载地址数据
      await loadAddressData()
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    ElMessage.error('操作失败，请重试')
  } finally {
    addressLoading.value = false
  }
}

// 删除地址
const deleteAddress = async (id) => {
  try {
    await ElMessageBox.confirm('确定要删除这个地址吗？', '提示', {
      type: 'warning',
      confirmButtonText: '确定',
      cancelButtonText: '取消'
    })

    // 清除相关缓存
    requestUtils.clearCacheForUrl('/addresses/list')
    requestUtils.clearCacheForUrl('/addresses/default')
    requestUtils.clearCacheForUrl(`/addresses/${id}`)
    
    const result = await addressStore.deleteAddress(id)
    if (result.success) {
      ElMessage.success(result.message)
      // 重新加载地址数据
      await loadAddressData()
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    if (error !== 'cancel') {
      console.error('删除地址失败:', error)
    }
  }
}

// 设为默认地址
const setDefault = async (id) => {
  try {
    // 清除相关缓存
    requestUtils.clearCacheForUrl('/addresses/list')
    requestUtils.clearCacheForUrl('/addresses/default')
    
    const result = await addressStore.setDefaultAddress(id)
    if (result.success) {
      ElMessage.success(result.message)
      // 重新加载地址数据
      await loadAddressData()
    } else {
      ElMessage.error(result.message)
    }
  } catch (error) {
    console.error('设置默认地址失败:', error)
    ElMessage.error('设置默认地址失败，请重试')
  }
}

// 优惠券相关方法
const selectCoupon = (coupon) => {
  // 如果是直接购买，自动设置商家ID
  if (isDirectBuy.value && directBuyProduct.value) {
    selectedCouponForSellerId.value = directBuyProduct.value.sellerId
  }
  
  orderStore.selectCoupon(coupon)
  ElMessage.success(`已选择优惠券: ${coupon.name}`)
}

const clearCoupon = () => {
  orderStore.selectCoupon(null)
  selectedCouponForSellerId.value = null
}

const handleSelectSellerForCoupon = (sellerId) => {
  selectedCouponForSellerId.value = sellerId
  console.log(`优惠券将应用到商家: ${sellerId}`)
}

// 其他方法保持不变...
// (保持原有的 loadSettlementData, handleNextStep, getSelectedProductIdsFromCart, resetOrderState, cleanupCartAfterOrder 等方法)

const getSelectedProductIdsFromCart = () => {
  if (!cartStore.cartItems || cartStore.cartItems.length === 0) {
    console.log('购物车数据为空')
    return []
  }
  
  const selectedItems = cartStore.selectedItems
  console.log('选中的购物车项目:', selectedItems)
  
  const productIds = selectedItems.map(item => item.productId)
  console.log('提取的 productIds:', productIds)
  
  return productIds
}

const resetOrderState = () => {
  console.log('重置订单状态，当前来源:', directBuySource.value)
  orderStore.resetSettlement()
  selectedCouponForSellerId.value = null
  
  directBuyProduct.value = null
  directBuyQuantity.value = 1
  selectedProductIds.value = []
}

const cleanupCartAfterOrder = async () => {
  if (!isFromRank.value && selectedProductIds.value.length > 0) {
    try {
      await cartStore.deleteBatchCart(selectedProductIds.value)
      console.log('已删除购物车中的结算商品，productIds:', selectedProductIds.value)
      
      const userId = authStore.userInfo?.id
      if (userId) {
        await cartStore.fetchCartList(userId)
      }
    } catch (error) {
      console.error('清理购物车失败:', error)
      ElMessage.warning('订单创建成功，但清理购物车失败')
    }
  }
}

const clearError = () => {
  orderStore.clearError()
}

// 加载结算数据
const loadSettlementData = async () => {
  resetOrderState()
  
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  
  try {
    // 检查是否直接购买
    if (isDirectBuy.value) {
      // 直接购买流程
      const productId = route.query.productId
      directBuyQuantity.value = parseInt(route.query.quantity) || 1
      
      console.log('直接购买流程，商品ID:', productId, '数量:', directBuyQuantity.value, '来源:', directBuySource.value)
      
      if (!productId) {
        ElMessage.error('商品信息缺失')
        router.push(directBuySource.value === 'rank' ? '/rank' : '/home')
        return
      }
      
      try {
        // 获取商品详情
        const response = await fruitApi.getFruitDetail(Number(productId))
        console.log('商品详情响应:', response)
        if (response.code === 1 && response.data) {
          directBuyProduct.value = response.data
          
          let sellerName = `卖家${directBuyProduct.value.sellerId}`
          
          try {
            const sellerResponse = await userApi.getUserInfoById(directBuyProduct.value.sellerId)
            if (sellerResponse.code === 1 && sellerResponse.data) {
              sellerName = sellerResponse.data.shopName || sellerName
            }
          } catch (err) {
            console.warn('获取卖家信息失败，使用默认名称:', err)
          }
          
          const settlementData = {
            sellerGroups: [
              {
                sellerId: directBuyProduct.value.sellerId,
                sellerName: sellerName,
                subtotal: directBuyProduct.value.price * directBuyQuantity.value,
                items: [
                  {
                    id: directBuyProduct.value.id,
                    productId: directBuyProduct.value.id,
                    name: directBuyProduct.value.name,
                    fruitName: directBuyProduct.value.name,
                    fruitImage: directBuyProduct.value.mainImage || directBuyProduct.value.image,
                    price: directBuyProduct.value.price,
                    quantity: directBuyQuantity.value,
                    sellerId: directBuyProduct.value.sellerId
                  }
                ]
              }
            ],
            shippingFee: 0,
            discountAmount: 0
          }
          
          console.log('直接购买结算数据:', settlementData)
          orderStore.settlementData = settlementData
          
          if (directBuyProduct.value.sellerId) {
            selectedCouponForSellerId.value = directBuyProduct.value.sellerId
            console.log('直接购买自动设置商家ID:', selectedCouponForSellerId.value)
          }
        } else {
          throw new Error('获取商品详情失败')
        }
      } catch (err) {
        error.value = err.message || '加载商品信息失败'
        return
      }
    } else {
      // 购物车结算流程
      let productIds = []
      
      if (route.query.source === 'rank') {
        if (route.query.productIds) {
          productIds = JSON.parse(route.query.productIds)
        } else {
          ElMessage.error('商品信息缺失')
          router.push('/rank')
          return
        }
      } else if (route.params.productIds) {
        productIds = JSON.parse(route.params.productIds)
      } else if (route.query.productIds) {
        productIds = JSON.parse(route.query.productIds)
      } else {
        productIds = getSelectedProductIdsFromCart()
      }
      
      if (!productIds || productIds.length === 0) {
        ElMessage.error('请先选择要结算的商品')
        router.push(isDirectBuy.value ? '/rank' : '/cart')
        return
      }
      
      selectedProductIds.value = productIds
      
      try {
        const response = await cartStore.fetchSettlement(productIds)
        console.log('购物车结算接口返回数据:', response.data)
        
        if (response.code === 1 && response.data) {
          const settlementData = response.data
          
          if (settlementData.sellerGroups && !Array.isArray(settlementData.sellerGroups)) {
            const groups = Object.values(settlementData.sellerGroups)
            settlementData.sellerGroups = groups
          }
          
          console.log('处理后的sellerGroups:', settlementData.sellerGroups)
          orderStore.settlementData = settlementData
        } else {
          throw new Error(response.msg || '获取结算信息失败')
        }
      } catch (err) {
        console.error('结算数据错误:', err)
        error.value = err.response?.data?.msg || err.message || '初始化结算失败'
        return
      }
    }
    
    // 并行加载地址和优惠券
    try {
      // 加载地址数据
      await loadAddressData()
      
      // 加载优惠券数据
      if (orderStore.settlementData) {
        await couponStore.fetchCoupons(1)
        console.log('可用优惠券数量:', couponStore.availableCoupons.length)
      }
    } catch (err) {
      console.error('加载地址或优惠券失败:', err)
    }
  } catch (err) {
    console.error('加载结算数据失败:', err)
    error.value = err.message || '加载失败'
  } finally {
    loadingInstance.close()
  }
}

const handleNextStep = async () => {
  // 检查用户是否登录
  if (!authStore.userInfo) {
    ElMessage.warning('请先登录')
    router.push('/')
    return
  }

  // 验证地址
  if (!selectedAddress.value) {
    ElMessage.warning('请选择配送地址')
    return
  }

  // 获取选中的地址
  const selectedAddr = addresses.value.find(addr => addr.id === selectedAddress.value)
  if (!selectedAddr) {
    ElMessage.warning('请选择有效的配送地址')
    return
  }

  const totalAmount = orderSummary.value.total
  
  nextStepLoading.value = true
  try {
    console.log('开始创建订单，订单总额:', totalAmount)
    console.log('选择的地址:', selectedAddr)
    console.log('选中的优惠券:', selectedCoupon.value)
    console.log('优惠券应用的商家ID:', selectedCouponForSellerId.value)
    
    if (isDirectBuy.value && directBuyProduct.value) {
      // 直接购买接口
      const result = await orderStore.createDirectOrder({
        productId: directBuyProduct.value.id,
        quantity: directBuyQuantity.value,
        receiverName: selectedAddr.name,
        receiverPhone: selectedAddr.phone,
        receiverAddress: `${selectedAddr.region} ${selectedAddr.detail}`,
        buyerMessage: '',
        userCouponId: selectedCoupon.value?.userCouponId,
        couponForSellerId: selectedCouponForSellerId.value
      })
      
      if (result.success && result.orderNo) {
        router.replace({
          path: '/payment',
          query: {
            orderNo: result.orderNo,
            totalAmount: totalAmount.toFixed(2),
            couponId: selectedCoupon.value?.id || ''
          }
        })
        ElMessage.success('订单创建成功，请完成支付')
      } else {
        ElMessage.error(result.message || '创建订单失败')
      }
    } else {
      // 购物车结算流程
      const result = await orderStore.createOrder({
        couponId: selectedCoupon.value?.userCouponId,
        couponForSellerId: selectedCouponForSellerId.value,
        buyerMessage: ''
      })
      
      if (result.success && result.orderNos && result.orderNos.length > 0) {
        const orderNos = result.orderNos
        
        await cleanupCartAfterOrder()
        
        router.replace({
          path: '/payment',
          query: {
            orderNos: JSON.stringify(orderNos),
            totalAmount: totalAmount.toFixed(2),
            couponId: selectedCoupon.value?.id || ''
          }
        })
        
        ElMessage.success(`订单创建成功，共${orderNos.length}个订单，请完成支付`)
      } else {
        ElMessage.error(result.message || '创建订单失败')
      }
    }
  } catch (err) {
    console.error('创建订单失败:', err)
    ElMessage.error('创建订单失败，请重试')
  } finally {
    nextStepLoading.value = false
  }
}

// 监听路由变化
watch(() => route.query, (newQuery, oldQuery) => {
  console.log('路由查询参数变化:', oldQuery, '->', newQuery)
  if (newQuery.directBuy !== oldQuery.directBuy || 
      newQuery.productId !== oldQuery.productId || 
      newQuery.quantity !== oldQuery.quantity) {
    console.log('检测到购买方式或商品信息变化，重新加载结算数据')
    loadSettlementData()
  }
}, { immediate: false })

// 组件挂载
onMounted(async () => {
  await loadSettlementData()
})

// 组件卸载时重置状态
onUnmounted(() => {
  resetOrderState()
})
</script>

<style scoped>
.settle-page {
  background: var(--bg-main);
  color: var(--text-primary);
  line-height: 1.6;
  min-height: 100vh;
  padding: 20px 0;
}

.container {
  max-width: 1000px;
  margin: 0 auto;
  padding: 0 20px;
}

.page-title {
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 30px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.page-title i {
  margin-right: 10px;
  color: #27ba9b;
}

.source-tag {
  font-size: 14px;
  color: #666;
  margin-left: 10px;
  background: #f0f0f0;
  padding: 2px 8px;
  border-radius: 4px;
}

.checkout-content {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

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
}

.retry-button:hover {
  background: #1e9e85;
}

/* 地址部分样式 */
.address-section {
  background: var(--bg-card);
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  padding: 25px;
}

.section-title {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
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

.address-item {
  border: 1px solid var(--bg-third);
  border-radius: 8px;
  padding: 20px;
  position: relative;
  transition: all 0.3s;
  background: var(--bg-third);
  cursor: pointer;
}

.address-item:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.address-item.selected {
  border-color: #27ba9b;
  background: var(--green-hover);
}

/* 默认地址样式 */
.default-address {
  border-color: #27ba9b;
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

.address-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.recipient {
  font-weight: 600;
  color: var(--text-primary);
  font-size: 16px;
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

.address-actions {
  display: flex;
  gap: 15px;
  justify-content: flex-end;
}

.edit-link,
.set-default-link {
  color: #27ba9b;
  text-decoration: none;
  font-size: 14px;
  cursor: pointer;
}

.edit-link:hover,
.set-default-link:hover {
  text-decoration: underline;
}

/* 空状态样式 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  color: #999;
  border: 1px dashed #ddd;
  border-radius: 8px;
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

/* 响应式设计 */
@media (max-width: 768px) {
  .container {
    padding: 0 15px;
  }
  
  .page-title {
    font-size: 20px;
  }
  
  .address-section {
    padding: 15px;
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
  
  .address-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .default-tag {
    position: static;
    display: inline-block;
  }
  
  .del {
    position: static;
    display: inline-block;
    margin-top: 10px;
  }
}
</style>