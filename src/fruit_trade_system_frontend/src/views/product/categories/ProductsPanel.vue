<template>
  <div class="products-panel">
    <div class="products-bg">
      <div class="products-header">
        <!-- 显示筛选后的商品数量 -->
        <div class="products-title">精选水果 ({{ filteredCount }}个商品)</div>
        <div class="sort-options">
          <span>排序:</span>
          <select v-model="localSortOption" @change="updateSort">
            <option value="default">默认排序</option>
            <option value="price-low">价格从低到高</option>
            <option value="price-high">价格从高到低</option>
            <option value="rating">评分最高</option>
            <option value="sales">销量最高</option>
          </select>
        </div>
      </div>

      <div class="bd">
        <!-- 加载状态 -->
        <div v-if="loading" class="loading-container">
          <el-skeleton :rows="10" animated />
        </div>
        <div v-else-if="products.length === 0" class="empty-container">
          <el-empty description="暂无商品数据" />
        </div>
        <ul v-else>
          <CateProductCard 
            v-for="product in products" 
            :key="product.id" 
            :product="product"
            :is-selected="isInCompare(product.id)"
            :is-max-selected="compareItems.length >= 5"
            @add-to-cart="addToCart"
            @toggle-evaluate="toggleEvaluate"
          />
        </ul>
      </div>
    </div>
  </div>
</template>
<script setup>
import { ref, watch,computed } from 'vue'
import CateProductCard from './CateProductCard.vue'
import { useCartStore } from '@/stores/cartStore'
import { ElMessage } from 'element-plus'
const cartStore = useCartStore()
const props = defineProps({
  products: {
    type: Array,
    required: true
  },
  sortOption: {
    type: String,
    default: 'default'
  },
  compareItems: {
    type: Array,
    default: () => []
  },
  loading: {
    type: Boolean,
    default: false
  }
})

const emit = defineEmits(['update-sort', 'add-to-cart', 'toggle-evaluate'])

// 本地排序选项
const localSortOption = ref(props.sortOption)

// 监听父组件sortOption的变化
watch(() => props.sortOption, (newOption) => {
  localSortOption.value = newOption
})
// 计算筛选后的商品数量
const filteredCount = computed(() => {
  return props.products.length
})
// 更新排序
const updateSort = () => {
  emit('update-sort', localSortOption.value)
}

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
  // 添加到购物车
  const addToCart = async (fruit) => {
    console.log(fruit);
    
  if (!fruit.stock || fruit.stock <= 0) {
    ElMessage.warning('该商品暂无库存')
    return
  }
  
  // 检查用户是否登录
  const userInfo = getUserInfo()

  try {
    // 确保使用原始值
    const addToCartData = {
      userId: userInfo.id,
      productId: fruit.id,
      quantity: 1
    }
    
    const response = await cartStore.addToCart(addToCartData)
    if (response.code === 1) {
      ElMessage.success(`已成功将 ${fruit.name} 加入购物车`)
    } else {
      ElMessage.error(response?.msg || '加入购物车失败')
    }
  } catch (error) {
    console.error('提交失败:', error)
    ElMessage.error('加入购物车失败，请重试')
  }
}

// 切换评估状态
const toggleEvaluate = (product) => {
  emit('toggle-evaluate', product.id)
}

// 检查商品是否在对比列表中
const isInCompare = (productId) => {
  return props.compareItems.some(item => item.id === productId)
}
</script>

<style scoped>
.products-panel {
  background-color: #e1f9de;
  padding: 20px 0;
}

.products-bg {
  margin: 0 auto;
  width: 1240px;
}

.products-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.products-title {
  font-size: 1.3rem;
  font-weight: bold;
  color: var(--text-primary);
}

.sort-options {
  display: flex;
  align-items: center;
  gap: 10px;
}

.sort-options select {
  background: var(--bg-third);
  border: 1px solid var(--bd-card);
  color: var(--text-primary);
  width: auto;
  min-width: 150px;
  padding: 10px 15px;
  font-size: 0.95rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.sort-options select:focus {
  outline: none;
  border-color: #27ba9b;
  box-shadow: 0 0 0 2px rgba(39, 186, 155, 0.2);
}

.bd ul {
  display: grid;
  grid-template-columns: repeat(5, 1fr); /* PC端4列 */
  gap: 20px;
  list-style: none;
  padding: 0;
  margin: 0;
}
.loading-container {
  padding: 40px 0;
}

.empty-container {
  padding: 60px 0;
}
/* 平板端：3列 */
@media (max-width: 1200px) {
  .products-bg {
    width: 90%;
  }
  
  .bd ul {
    grid-template-columns: repeat(3, 1fr);
  }
}

/* 移动端：2列 */
@media (max-width: 768px) {
  .products-panel {
    padding: 16px 0;
  }
  
  .products-bg {
    width: 100%;
    padding: 0 16px;
  }
  .sort-options{
    max-width: 50%;
  }
  .products-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
    margin-bottom: 16px;
  }
  .loading-container,
  .empty-container {
    padding: 30px 0;
  }
  .products-title {
    font-size: 1.1rem;
  }
  
  .sort-options {
    width: 100%;
  }
  
  .sort-options select {
    width: 100%;
    min-width: auto;
    padding: 8px 12px;
    font-size: 0.9rem;
  }
  
  .bd ul {
    grid-template-columns: repeat(2, 1fr);
    gap: 12px;
  }
}

/* 小屏幕手机：2列，间隙更小 */
@media (max-width: 480px) {
  .products-panel {
    padding: 12px 0;
  }
  
  .products-bg {
    padding: 0 12px;
  }
  
  .products-header {
    gap: 10px;
    margin-bottom: 12px;
  }
  
  .products-title {
    font-size: 1rem;
  }
  
  .bd ul {
    grid-template-columns: repeat(2, 1fr);
    gap: 10px;
  }
}

/* 超小屏幕手机：1列 */
@media (max-width: 320px) {
  .bd ul {
    grid-template-columns: 1fr;
    gap: 12px;
  }
}
</style>