<template>
  <div class="cart-page">
    <!-- 顶部导航 -->
    <header class="cart-header">
      <div class="logo">
        <img src="../../assets/img/logo.png" alt="" @click="goToHome">
      </div>
      <div class="carttitle">
        <span>购物车({{ totalItems }})</span>
      </div>
      <Searchbox v-model="searchKeyword" @search="handleSearch" class="searchbox"/>
    </header>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-container">
      <el-skeleton :rows="5" animated />
    </div>

    <!-- 操作栏 -->
    <div v-else class="cart-toolbar" v-if="shops.length > 0">
      <label class="select-all">
        <el-checkbox 
          v-model="selectAll"
          @change="handleSelectAll"
          size="large"
        >
          全选
        </el-checkbox>
      </label>
      <button @click="handleDeleteSelected">删除</button>
      <button @click="handleClearCart">清理购物车</button>
    </div>

    <div class="cart-main" v-if="!loading">
      <!-- 店铺列表 -->
      <div class="shop" v-for="shop in shops" :key="shop.id">
        <!-- 店铺标题 -->
        <div class="shop-header">
          <label class="shop-select">
            <el-checkbox 
              v-model="shop.selected"
              @change="handleShopSelect(shop)"
            >
              {{ shop.shopName }}
            </el-checkbox>
          </label>
        </div>

        <!-- 店铺下的商品列表 -->
        <div class="shop-items">
          <!-- 商品项 -->
          <div 
            class="cart-item" 
            v-for="item in shop.items" 
            :key="item.id"
            :class="{ selected: item.selected }"
          >
            <div class="select">
              <el-checkbox 
                v-model="item.selected"
                @change="handleItemSelect(item, shop)"
              />
            </div>
            
            <!-- 其他商品信息保持不变 -->
            <div class="product-info">
              <img :src="getImageUrl(item.fruitImage)" :alt="item.fruitName" @error="handleImageError">
              <div class="info-text">
                <h3>{{ item.fruitName }}</h3>
                <p>{{ item.detail || '暂无描述' }}</p>
              </div>
            </div>
            <div class="right">
              <div class="price">
                <span class="now">¥{{ item.price }}</span>
              </div>

              <!-- 数量选择器 -->
              <div class="quantity">
                <div class="quantity-controls">
                  <button 
                    class="minus" 
                    @click="decreaseQuantity(item)"
                    :disabled="item.quantity <= 1"
                  >-</button>
                  <input 
                    type="text" 
                    v-model.number="item.quantity" 
                    @change="updateQuantity(item)"
                    min="1"
                  >
                  <button 
                    class="plus" 
                    @click="increaseQuantity(item)"
                  >+</button>
                </div>
              </div>

              <div class="actions">
                <a href="#" @click.prevent="removeItem(item, shop)">删除</a>
              </div>
            </div>
          </div>
        </div>
      </div>
      
      <!-- 空购物车状态 -->
      <div class="empty-cart" v-if="shops.length === 0">
        <div class="empty-icon">
          <i class="iconfont icon-gouwuche"></i>
        </div>
        <p>购物车空空如也</p>
        <button class="go-shopping" @click="goShopping">去逛逛</button>
      </div>
    </div>

    <!-- 底部结算栏 -->
    <div class="cart-footer" v-if="shops.length > 0 && !loading">
      <div class="footer-left">
        <label class="footer-select">
          <el-checkbox 
            v-model="selectAll"
            @change="handleSelectAll"
            size="large"
          >
            全选
          </el-checkbox>
        </label>
        <div class="total">
          合计：<span class="price">¥{{ totalPrice.toFixed(2) }}</span>
        </div>
      </div>
      <button class="checkout" @click="handleCheckout">
        去结算({{ selectedItemsCount }})
      </button>
    </div>
    
    <!-- 移动端底部菜单栏 -->
    <MobileBottomNav />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElCheckbox,ElLoading, ElMessageBox } from 'element-plus'
import Searchbox from '@/components/common/Searchbox.vue'
import { useCartStore } from '@/stores/cartStore'
import { useAuthStore } from '@/stores/authStore'
import MobileBottomNav from '@/components/layout/MobileBottomNav.vue'

const router = useRouter()
const cartStore = useCartStore()
const authStore = useAuthStore()

// 搜索关键词
const searchKeyword = ref('')
const loading = ref(false)

// 从store获取购物车数据
const cartItems = computed(() => cartStore.cartItems)
//将购物车数据转换为店铺分组格式
const shops = computed(() => {
  // 按卖家分组
  const sellerMap = new Map()
  
  cartItems.value.forEach(item => {
    const sellerId = item.sellerId
    const shopName = item.shopName
    
    if (!sellerMap.has(sellerId)) {
      sellerMap.set(sellerId, {
        id: sellerId,
        shopName: shopName || `卖家${sellerId}的小店`,
        selected: false, // 初始化为false
        items: []
      })
    }
    
    const shop = sellerMap.get(sellerId)
    const itemSelected = item.selected === 1 // 后端返回 0/1，转换为 boolean
    
    shop.items.push({
      id: item.id,
      cartId: item.id,
      productId: item.productId,
      name: item.fruitName,
      fruitName: item.fruitName,
      description: item.detail,
      image: item.fruitImage,
      fruitImage: item.fruitImage,
      price: item.price,
      quantity: item.quantity,
      selected: itemSelected,
      sellerId: item.sellerId,
      shopName: item.shopName
    })
    
    // 修复：实时计算店铺选中状态
    shop.selected = shop.items.every(shopItem => shopItem.selected)
  })
  
  return Array.from(sellerMap.values())
})

// 全选状态
const selectAll = ref(false)

// 计算总商品数量
const totalItems = computed(() => {
  return cartStore.totalCount
})

// 计算选中商品数量
const selectedItemsCount = computed(() => {
  return shops.value.flatMap(shop => shop.items)
    .filter(item => item.selected).length
})

// 计算总价格
const totalPrice = computed(() => {
  // 优先使用后端返回的统计信息，如果没有则使用前端计算
  return cartStore.summaryTotalAmount || cartStore.selectedTotalPrice
})

const goToHome=()=>{
  router.push('/home')
}
//监听 shops 变化，自动更新全选状态
watch(shops, (newShops) => {
  updateSelectAllState()
}, { deep: true })

//监听选中状态变化，更新后端统计信息
watch([shops, cartItems], async () => {
  // 当选中状态或购物车数据变化时，更新后端统计信息
  await updateCartSummary()
}, { deep: true })

// 更新购物车统计信息
const updateCartSummary = async () => {
  try {
    await cartStore.getCartSummary()
  } catch (error) {
    console.error('更新购物车统计信息失败:', error)
  }
}

// 获取图片URL
const getImageUrl = (imagePath) => {
  if (!imagePath) return '/src/assets/img/default-fruit.jpg'
  if (imagePath.startsWith('http')) return imagePath
  return imagePath
}

// 图片加载失败处理
const handleImageError = (event) => {
  event.target.src = '/src/assets/img/default-fruit.jpg'
}

// 处理全选/取消全选
const handleSelectAll = async () => {
  const selectedValue = selectAll.value ? 1 : 0
  
  try {
    // 获取所有商品ID
    const allProductIds = shops.value.flatMap(shop => 
      shop.items.map(item => item.productId)
    )
    
    // 批量更新所有商品的选中状态
    const updatePromises = allProductIds.map(productId => 
      cartStore.updateCartSelected(productId, selectedValue)
    )
    
    await Promise.all(updatePromises)
    
    // 更新本地状态
    shops.value.forEach(shop => {
      shop.selected = selectAll.value
      shop.items.forEach(item => {
        item.selected = selectAll.value
      })
    })
    
    ElMessage.success(selectAll.value ? '已全选' : '已取消全选')
  } catch (error) {
    ElMessage.error('操作失败')
    // 恢复状态
    await loadCartData()
  }
}

//处理店铺选择
const handleShopSelect = async (shop) => {
  const selectedValue = shop.selected ? 1 : 0
  
  try {
    // 更新该店铺下所有商品的选中状态
    const updatePromises = shop.items.map(item => 
      cartStore.updateCartSelected(item.productId, selectedValue)
    )
    
    await Promise.all(updatePromises)
    
    // 更新本地状态 - 确保一致性
    shop.items.forEach(item => {
      item.selected = shop.selected
    })
    
    // 更新全选状态
    updateSelectAllState()
    
    ElMessage.success(shop.selected ? `已选择${shop.name}所有商品` : `已取消选择${shop.name}所有商品`)
  } catch (error) {
    ElMessage.error('操作失败')
    await loadCartData()
  }
}

// 修复：处理商品选择
const handleItemSelect = async (item, shop) => {
  const selectedValue = item.selected ? 1 : 0
  
  try {
    // 更新单个商品的选中状态
    await cartStore.updateCartSelected(item.productId, selectedValue)
    
    // 修复：重新计算店铺选中状态
    const allSelected = shop.items.every(shopItem => shopItem.selected)
    shop.selected = allSelected
    
    // 更新全选状态
    updateSelectAllState()
  } catch (error) {
    ElMessage.error('操作失败')
    await loadCartData()
  }
}

// 修复：更新全选状态
const updateSelectAllState = () => {
  if (shops.value.length === 0) {
    selectAll.value = false
    return
  }
  
  const allItemsSelected = shops.value.every(shop => 
    shop.items.length > 0 && shop.items.every(item => item.selected)
  )
  selectAll.value = allItemsSelected
}

// 更新商品数量
const updateQuantity = async (item) => {
  const result = await cartStore.updateCartQuantity(
    item.productId, 
    item.quantity
  )
  console.log(result);
  
  if (result.success) {
    ElMessage.success('数量更新成功')
  } else {
    ElMessage.error(result.msg || '更新数量失败')
    await loadCartData() // 失败时重新加载数据
  }
}

// 增加商品数量
const increaseQuantity = async (item) => {
  item.quantity++
  await updateQuantity(item)
}

// 减少商品数量
const decreaseQuantity = async (item) => {
  if (item.quantity <= 1) return
  item.quantity--
  await updateQuantity(item)
}

// 删除商品
const removeItem = async (item, shop) => {
  try {
    await cartStore.deleteCartItem(item.productId)
    ElMessage.success('删除成功')
    
    // 从本地数据中移除
    const index = shop.items.findIndex(i => i.id === item.id)
    if (index !== -1) {
      shop.items.splice(index, 1)
    }
    
    // 如果店铺没有商品了，删除店铺
    if (shop.items.length === 0) {
      const shopIndex = shops.value.findIndex(s => s.id === shop.id)
      if (shopIndex !== -1) {
        shops.value.splice(shopIndex, 1)
      }
    }
    
    updateSelectAllState()
  } catch (error) {
    ElMessage.error('删除失败')
  }
}

// 删除选中商品 - 优化为批量删除
const handleDeleteSelected = async () => {
  const selectedItems = shops.value.flatMap(shop => 
    shop.items.filter(item => item.selected)
  )
  
  if (selectedItems.length === 0) {
    ElMessage.warning('请先选择要删除的商品')
    return
  }
  
  try {
    // 使用批量删除接口
    const selectedProductIds = selectedItems.map(item => item.productId)
    await cartStore.deleteBatchCart(selectedProductIds)
    ElMessage.success('删除成功')
    await loadCartData() // 重新加载数据确保一致性
  } catch (error) {
    ElMessage.error('删除失败')
  }
}

// 清空购物车
const handleClearCart = async () => {
  await ElMessageBox.confirm('确定要清空购物车吗？', '提示', {
      type: 'warning'
    })
    try {
      // 获取所有商品的productId
      const allProductIds = shops.value.flatMap(shop => 
        shop.items.map(item => item.productId)
      )
      
      if (allProductIds.length === 0) {
        ElMessage.warning('购物车已为空')
        return
      }
      
      // 使用批量删除接口清空购物车
      await cartStore.deleteBatchCart(allProductIds)
      ElMessage.success('购物车已清空')
      await loadCartData()
    } catch (error) {
      ElMessage.error('清空失败')
    }
}

// 处理搜索
const handleSearch = () => {
  if (searchKeyword.value.trim()) {
    console.log('搜索关键词:', searchKeyword.value)
    ElMessage.info(`搜索: ${searchKeyword.value}`)
  }
}

//去结算
const handleCheckout = () => {
  if (selectedItemsCount.value === 0) {
    ElMessage.warning('请选择要结算的商品')
    return
  }
  
  // 获取选中的商品ID列表
  const selectedProductIds = shops.value.flatMap(shop => 
    shop.items.filter(item => item.selected).map(item => item.productId)
  )
  
  console.log('去结算，选中商品ID:', selectedProductIds)
  
  // 跳转到结算页面，传递选中的商品ID
  router.push({
    path: '/settle',
    query: {
      productIds: JSON.stringify(selectedProductIds)
    }
  })
}

// 去购物
const goShopping = () => {
  router.push('/home')
}

// 加载购物车数据
const loadCartData = async () => {
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    loading.value = true
    
    // 从 localStorage 直接获取用户ID
    const userInfoStr = localStorage.getItem('userInfo')
    let userId = null
    
    if (userInfoStr) {
      try {
        const userInfo = JSON.parse(userInfoStr)
        userId = userInfo.id
      } catch (error) {
        console.error('解析 userInfo 失败:', error)
      }
    }
    
    // 如果从 localStorage 获取失败，尝试从 authStore 获取
    if (!userId && authStore.userInfo?.id) {
      userId = authStore.userInfo.id
    }
    
    if (userId) {
      await cartStore.fetchCartList(userId)
      // 初始化全选状态
      updateSelectAllState()
    } else {
      console.error('无法获取用户ID')
      ElMessage.error('请先登录')
      router.push('/')
    }
  } catch (error) {
    console.error('加载购物车数据失败:', error)
    if (error.response?.status === 401) {
      ElMessage.error('登录已过期，请重新登录')
      router.push('/')
    } else {
      ElMessage.error('加载购物车数据失败')
    }
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

onMounted(async () => {
  await loadCartData()
})
</script>
<style scoped>
/* 基础样式 */
.cart-page {
  background-color: var(--bg-main);
  min-height: 100vh;
  position: relative;
  padding-bottom: 140px; /* 为底部结算栏和菜单栏留出空间 */
}

.cart-main {
  width: 1200px;
  margin: 0 auto;
  border: 1px solid var(--bd-card);
  border-radius: 10px;
}

:deep(.el-checkbox) {
  margin-right: 8px;
}

:deep(.el-checkbox__input) {
  font-size: 16px;
}

:deep(.el-checkbox__label) {
  font-size: 14px;
  color: #333;
}

/* 顶部导航 */
.cart-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px;
  background-color: var(--bg-card);
  border-bottom: 1px solid #eee;
  margin: 0 auto;
  width: 1240px;
  background-color: rgba(0,0,0,0);
  position: relative;
}

.logo img {
  width: 175px;
  height: 80px;
  cursor: pointer;
}

.carttitle {
  font-size: 18px;
  font-weight: bold;
  position: absolute;
  left: 210px;
  border-left: 2px solid #5EB69C;
}

.carttitle span {
  margin-left: 15px;
}
.searchbox{
  width: 30%;
}
/* 操作栏 */
.cart-toolbar {
  width: 1200px;
  margin: 10px auto;
  display: flex;
  align-items: center;
  padding: 10px 15px;
  background-color: var(--bg-card);
  border-bottom: 1px solid #eee;
}

.cart-toolbar label,
.footer-select {
  display: flex;
  align-items: center;
  margin-right: 15px;
  cursor: pointer;
}

.cart-toolbar input,
.footer-select input {
  display: none;
}

.checkbox-icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  margin-right: 5px;
}

.checkbox-icon.checked {
  color: #5EB69C;
}

.cart-toolbar button {
  margin-right: 10px;
  padding: 5px 10px;
  border: 1px solid #ddd;
  background: white;
  border-radius: 4px;
  cursor: pointer;
}

.cart-toolbar button:hover {
  background: #f5f5f5;
}

/* 店铺 */
.shop {
  background: var(--bg-third);
  margin-bottom: 10px;
  border-radius: 8px;
  overflow: hidden;
}

.shop-header {
  padding: 12px 15px;
  border-bottom: 1px solid var(--bd-card);
  font-weight: bold;
}

.shop-select {
  display: flex;
  align-items: center;
  cursor: pointer;
}

/* 商品项 */
.cart-item {
  display: flex;
  align-items: center;
  padding: 15px;
  background: var(--bg-card);
  border-bottom: 1px solid var(--bd-card);
}

.cart-item:last-child {
  border-bottom: none;
}

.cart-item .select {
  margin-right: 10px;
}

.cart-item .select label {
  display: flex;
  align-items: center;
  cursor: pointer;
}

.product-info {
  display: flex;
  flex: 0.7;
}

.product-info img {
  width: 80px;
  height: 80px;
  object-fit: cover;
  border-radius: 8px;
  margin-right: 10px;
}

.info-text {
  flex: 1;
}

.info-text h3 {
  margin: 0 0 5px 0;
  font-size: 14px;
  font-weight: normal;
}

.info-text p {
  margin: 0;
  color: #999;
  font-size: 12px;
}

.right {
  display: flex;
  flex: 0.4;
  justify-content: space-between;
}

.price {
  width: 100px;
  text-align: center;
}

.price .now {
  color: #e4393c;
  font-weight: bold;
  font-size: 16px;
}

.price .old {
  color: #999;
  text-decoration: line-through;
  font-size: 12px;
  margin-left: 5px;
}

/* 数量选择器 */
.quantity {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100px;
}

.quantity-controls {
  display: flex;
  align-items: center;
}

.quantity-controls button {
  width: 28px;
  height: 28px;
  border: 1px solid #ddd;
  background: white;
  cursor: pointer;
}

.quantity-controls button:disabled {
  color: #ccc;
  cursor: not-allowed;
}

.quantity-controls input {
  width: 40px;
  height: 26px;
  border: 1px solid #ddd;
  text-align: center;
  margin: 0 5px;
}

.quantity .limit {
  margin: 5px 0 0 0;
  font-size: 12px;
  color: #999;
}

.actions {
  width: 60px;
  text-align: center;
}

.actions a {
  color: #ff4d4f;
  text-decoration: none;
  font-size: 14px;
}

/* 空购物车 */
.empty-cart {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  text-align: center;
}

.empty-icon {
  font-size: 80px;
  color: #ddd;
  margin-bottom: 20px;
}

.empty-cart p {
  color: #999;
  margin-bottom: 20px;
}

.go-shopping {
  background: #5EB69C;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 20px;
  cursor: pointer;
}

/* 底部结算栏 */
.cart-footer {
  position: fixed;
  bottom: 0px;
  left: 0;
  right: 0;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 15px;
  background: var(--bg-card);
  border-top: 1px solid #eee;
  z-index: 100;
  box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.footer-left {
  display: flex;
  align-items: center;
  flex: 1;
  justify-content: flex-end;
  margin-right: 15px;
}

.footer-select {
  display: flex;
  align-items: center;
  cursor: pointer;
  margin-right: 15px;
}

.total {
  font-size: 16px;
}

.total .price {
  color: #e4393c;
  font-weight: bold;
}

.checkout {
  background: #5EB69C;
  color: white;
  border: none;
  padding: 12px 24px;
  border-radius: 20px;
  cursor: pointer;
  font-size: 16px;
  white-space: nowrap;
  min-width: 120px;
}

.checkout:disabled {
  background: #ccc;
  cursor: not-allowed;
}
@media (max-width: 1024px){
  .cart-header,
  .cart-main,
  .cart-toolbar{
    width: 100%;
  }
}
/* ==================== 移动端响应式样式 ==================== */
@media (max-width: 768px) {
  /* 页面整体调整 */
  .cart-page {
    padding-bottom: 120px; /* 调整底部间距 */
  }
  .searchbox{
    display: none;
  }
  /* 顶部导航栏调整 */
  .cart-header {
    width: 100vw;
    max-width: 100vw;
    padding: 10px 15px;
    flex-direction: column;
    align-items: flex-start;
    background-color: var(--bg-card);
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    position: sticky;
    top: 0;
    z-index: 50;
  }
  
  .logo img {
    width: 120px;
    height: auto;
    margin-bottom: 5px;
  }
  
  .carttitle {
    position: static;
    border-left: none;
    font-size: 16px;
    margin-bottom: 10px;
  }
  
  .carttitle span {
    margin-left: 0;
  }
  
  /* 隐藏搜索框（移动端使用导航栏的搜索功能） */
  .cart-header :deep(.search-box) {
    display: none;
  }
  
  /* 主内容区调整 */
  .cart-main {
    width: 100vw;
    max-width: 100vw;
    border: none;
    border-radius: 0;
    margin: 0;
  }
  
  /* 操作栏调整 */
  .cart-toolbar {
    width: 100vw;
    max-width: 100vw;
    padding: 8px 15px;
    justify-content: space-between;
    border-radius: 0;
    position: sticky;
    top: 70px;
    z-index: 40;
    background-color: white;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
  
  .cart-toolbar button {
    font-size: 13px;
    padding: 4px 8px;
  }
  
  /* 店铺样式调整 */
  .shop {
    margin: 10px;
    border-radius: 12px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  }
  
  .shop-header {
    padding: 10px 12px;
  }
  
  /* 商品项调整 - 改为垂直布局 */
  .cart-item {
    flex-direction: column;
    padding: 12px;
    border-bottom: 1px solid #eee;
  }
  
  /* 选择框调整 */
  .cart-item .select {
    width: 100%;
    margin-bottom: 10px;
  }
  
  /* 商品信息调整 */
  .product-info {
    width: 100%;
    flex: 1;
    margin-bottom: 10px;
  }
  
  .product-info img {
    width: 80px;
    height: 80px;
  }
  
  .info-text h3 {
    font-size: 15px;
    line-height: 1.4;
  }
  
  .info-text p {
    font-size: 13px;
    color: #666;
  }
  
  /* 右侧信息调整 */
  .right {
    width: 100%;
    flex: 1;
    justify-content: space-between;
    align-items: center;
  }
  
  .price {
    width: auto;
    text-align: left;
  }
  
  .price .now {
    font-size: 18px;
    color: #e4393c;
  }
  
  /* 数量选择器调整 */
  .quantity {
    width: auto;
  }
  
  .quantity-controls {
    display: flex;
    align-items: center;
  }
  
  .quantity-controls button {
    width: 32px;
    height: 32px;
    border-radius: 4px;
    font-size: 18px;
  }
  
  .quantity-controls input {
    width: 50px;
    height: 32px;
    font-size: 16px;
  }
  
  /* 删除按钮调整 */
  .actions {
    width: auto;
  }
  
  .actions a {
    font-size: 15px;
    color: #ff4d4f;
    padding: 6px 12px;
    background-color: rgba(255, 77, 79, 0.1);
    border-radius: 6px;
  }
  
  /* 空购物车调整 */
  .empty-cart {
    padding: 40px 15px;
  }
  
  .empty-icon {
    font-size: 60px;
  }
  
  .empty-cart p {
    font-size: 16px;
  }
  
  .go-shopping {
    width: 80%;
    max-width: 200px;
    padding: 12px 20px;
    font-size: 16px;
  }
  
  /* 底部结算栏调整 */
  .cart-footer {
    bottom: 60px; /* 固定在底部菜单栏上方 */
    padding: 12px 15px;
    flex-wrap: wrap;
  }
  
  .footer-left {
    width: 100%;
    justify-content: space-between;
    margin-right: 0;
    margin-bottom: 8px;
  }
  
  .checkout {
    width: 100%;
    padding: 14px;
    border-radius: 12px;
    font-size: 17px;
    font-weight: bold;
  }
  
  /* Element Plus 复选框调整 */
  :deep(.el-checkbox__label) {
    font-size: 14px !important;
  }
  
  :deep(.el-checkbox) {
    margin-right: 5px;
  }
}

/* 小屏幕手机优化 */
@media (max-width: 480px) {
  .shop {
    margin: 8px;
  }
  
  .cart-item {
    padding: 10px;
  }
  
  .product-info img {
    width: 70px !important;
    height: 70px !important;
  }
  
  .info-text h3 {
    font-size: 14px;
  }
  
  .quantity-controls button {
    width: 28px;
    height: 28px;
    font-size: 16px;
  }
  
  .quantity-controls input {
    width: 40px;
    height: 28px;
  }
  
  .cart-footer {
    padding: 10px 12px;
  }
  
  .checkout {
    padding: 12px;
    font-size: 16px;
  }
}

/* 极窄屏幕（如iPhone SE） */
@media (max-width: 375px) {
  .shop {
    margin: 6px;
  }
  
  
  .product-info img {
    width: 100%;
    height: 160px;
    margin-right: 0;
    margin-bottom: 10px;
  }
  
  .right {
    align-items: flex-start;
    gap: 10px;
  }
  
  .price, .quantity, .actions {
    width: 100%;
  }
  
  .quantity-controls {
    justify-content: center;
  }
}
</style>