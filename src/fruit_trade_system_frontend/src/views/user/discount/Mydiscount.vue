<template>
  <div class="mydiscount-page">
    <h3>优惠券</h3>

    <!-- 优惠券标签页 -->
    <div class="coupon-tabs">
      <div 
        v-for="tab in tabs" 
        :key="tab.id"
        class="tab-item"
        :class="{ active: activeTab === tab.id }"
        @click="switchTab(tab.id)"
      >
        {{ tab.name }}
      </div>
    </div>

    <!-- 加载状态 -->
    <!-- <div v-if="loading" class="loading-state">
      <i class="fas fa-spinner fa-spin"></i>
      <p>加载中...</p>
    </div> -->

    <!-- 错误状态 -->
    <!-- <div v-else-if="error" class="error-state">
      <i class="fas fa-exclamation-circle"></i>
      <p>{{ error }}</p>
      <button class="btn-primary" @click="loadCoupons">重新加载</button>
    </div> -->

    <!-- 优惠券列表 -->
    <div class="coupon-list">
      <CouponCard 
        v-for="coupon in filteredCoupons" 
        :key="coupon.userCouponId"
        :coupon="coupon"
      />
      
      <!-- 空状态 -->
      <div v-if="filteredCoupons.length === 0" class="empty-state">
        <i class="fas fa-ticket-alt"></i>
        <p>暂无优惠券</p>
        <button class="btn-primary" @click="goToCouponCenter">去领券</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { useCouponStore } from '@/stores/couponStore'
import CouponCard from '@/views/user/discount/CouponCard.vue'
import { ElLoading } from 'element-plus'
const router = useRouter()
const couponStore = useCouponStore()

// 响应式数据
const activeTab = ref('available')
const loading = ref(false)
const error = ref('')

// 标签页数据
const tabs = ref([
  { id: 'available', name: '可使用' },
  { id: 'used', name: '已使用' },
  { id: 'expired', name: '已过期' }
])

// 计算属性 - 过滤优惠券
const filteredCoupons = computed(() => {
  const now = new Date()
  
  return couponStore.coupons.filter(coupon => {
    const expireTime = new Date(coupon.expireTime)
    
    switch (activeTab.value) {
      case 'available':
        return coupon.status === 1 && expireTime > now
      case 'used':
        return coupon.status === 2
      case 'expired':
        return coupon.status === 3 || expireTime <= now
      default:
        return true
    }
  })
})

// 方法
const switchTab = (tabId) => {
  activeTab.value = tabId
}

const goToCouponCenter = () => {
  router.push('/coupon-center')
}

// 加载优惠券数据
const loadCoupons = async () => {
  loading.value = true
  error.value = ''
  const loadingInstance = ElLoading.service({
    lock: true,
    text: '加载中...',
  })
  try {
    // 根据当前标签获取对应的状态
    let status
    switch (activeTab.value) {
      case 'available':
        status = 1 // 未使用
        break
      case 'used':
        status = 2 // 已使用
        break
      case 'expired':
        status = 3 // 已过期
        break
      default:
        status = undefined
    }
    
    const success = await couponStore.fetchCoupons(status)
    if (!success) {
      error.value = couponStore.error || '获取优惠券失败'
    }
  } catch (err) {
    error.value = '网络错误，请稍后重试'
    console.error('加载优惠券失败:', err)
  } finally {
    loading.value = false
    loadingInstance.close()
  }
}

// 监听标签切换，重新加载数据
watch(activeTab, () => {
  loadCoupons()
})

// 生命周期
onMounted(() => {
  loadCoupons()
})
</script>

<style scoped>
/* 样式保持不变，与之前相同 */
.mydiscount-page {
  min-height: 100vh;
}
.mydiscount-page h3 {
  font-size: 22px;
  color: var(--text-primary);
  margin-bottom: 25px;
  padding-bottom: 15px;
  border-bottom: 1px solid #e9ecef;
}

.btn-primary {
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 6px;
  cursor: pointer;
  font-weight: 500;
  transition: all 0.3s ease;
}

.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
}

/* 标签页样式 */
.coupon-tabs {
  display: flex;
  background: var(--bg-third);
  border-radius: 8px;
  padding: 4px;
  margin-bottom: 20px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.tab-item {
  flex: 1;
  text-align: center;
  padding: 12px;
  cursor: pointer;
  border-radius: 6px;
  transition: all 0.3s ease;
  font-weight: 500;
  color: #666;
}

.tab-item.active {
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  color: white;
  box-shadow: 0 2px 8px rgba(255, 107, 107, 0.3);
}

.tab-item:hover:not(.active) {
  background: rgba(255, 107, 107, 0.1);
}

/* 优惠券列表 */
.coupon-list {
  max-width: 600px;
  margin: 0 auto;
}

/* 加载状态样式 */
/* .loading-state {
  text-align: center;
  padding: 60px 20px;
  background: var(--bg-third);
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.loading-state i {
  font-size: 40px;
  margin-bottom: 20px;
  color: #ff6b6b;
}

.loading-state p {
  font-size: 16px;
  color: #666;
} */

/* 错误状态样式 */
.error-state {
  text-align: center;
  padding: 60px 20px;
  background: var(--bg-third);
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.error-state i {
  font-size: 40px;
  margin-bottom: 20px;
  color: #ff4757;
}

.error-state p {
  font-size: 16px;
  color: #ff4757;
  margin-bottom: 20px;
}

/* 空状态样式 */
.empty-state {
  text-align: center;
  padding: 60px 20px;
  background: var(--bg-third);
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.empty-state i {
  font-size: 60px;
  margin-bottom: 20px;
  color: #ddd;
}

.empty-state p {
  font-size: 16px;
  color: #999;
  margin-bottom: 20px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .mydiscount-page {
    padding: 10px;
  }
  .mydiscount-page h3 {
    display: none;
  }
  
  .tab-item {
    margin-bottom: 5px;
  }
}
</style>