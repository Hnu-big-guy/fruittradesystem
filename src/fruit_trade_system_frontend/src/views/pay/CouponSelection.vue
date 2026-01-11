<template>
  <div class="card">
    <h2 class="card-title">
      <i class="fas fa-ticket-alt"></i>
      优惠券
      <span v-if="sellerGroupsData && sellerGroupsData.length > 1" class="coupon-hint">
        （只能选择一个订单使用）
      </span>
    </h2>

    <!-- 当前选中的优惠券 -->
    <div class="current-coupon" v-if="selectedCoupon">
      <div class="coupon-info">
        <div class="coupon-value">
          <span v-if="selectedCoupon.type === 1">
            ¥{{ selectedCoupon.discountAmount }}
          </span>
          <span v-else-if="selectedCoupon.type === 2">
            {{ (selectedCoupon.discountPercent * 10).toFixed(0) }}折
          </span>
        </div>
        <div class="coupon-details">
          <div class="coupon-name">{{ selectedCoupon.name }}</div>
          <div v-if="sellerGroupsData && sellerGroupsData.length > 1" class="coupon-apply-to">
            应用到：
            <span class="seller-name">{{ getSelectedSellerName(selectedCouponForSellerId) }}</span>
          </div>
          <div class="coupon-condition">
            <span v-if="selectedCoupon.minAmount > 0">满{{ selectedCoupon.minAmount }}元可用</span>
            <span v-else>无门槛使用</span>
          </div>
          <div class="coupon-expire">有效期至: {{ formatDate(selectedCoupon.expireTime) }}</div>
        </div>
      </div>
      <button class="change-coupon-btn" @click="openCouponModal">更换</button>
    </div>

    <!-- 选择优惠券按钮 -->
    <div class="no-coupon" v-else>
      <button class="select-coupon-btn" @click="openCouponModal">
        <i class="fas fa-ticket-alt"></i>
        选择优惠券
      </button>
      <!-- 修改这里：显示当前结算可用的优惠券数量 -->
      <span class="coupon-count" v-if="availableCouponsForCurrentSettlement.length > 0">
        有 {{ availableCouponsForCurrentSettlement.length }} 张优惠券可用
      </span>
      <span class="coupon-count hint" v-else-if="availableCouponsData.length > 0">
        有 {{ availableCouponsData.length }} 张未使用优惠券，但当前结算无可用
      </span>
    </div>

    <!-- 优惠券选择模态框 -->
    <div class="modal-overlay" v-if="showCouponList" @click="closeCouponModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h3>选择优惠券</h3>
          <span v-if="sellerGroupsData && sellerGroupsData.length > 1" class="coupon-rule-hint">
            只能选择一个订单使用优惠券
          </span>
          <button class="close-btn" @click="closeCouponModal">
            <i class="fas fa-times"></i>
          </button>
        </div>

        <!-- 多商家时显示商家选择 -->
        <div v-if="sellerGroupsData && sellerGroupsData.length > 1" class="seller-selection">
          <h4>选择应用到哪个订单：</h4>
          <div class="seller-options">
            <div 
              v-for="seller in sellerGroupsData" 
              :key="seller.sellerId"
              class="seller-option"
              :class="{ selected: tempSelectedSellerId === seller.sellerId }"
              @click="selectSeller(seller.sellerId)"
            >
              <div class="seller-info">
                <div class="seller-name">{{ seller.sellerName }}</div>
                <div class="seller-subtotal">订单金额：¥{{ seller.subtotal.toFixed(2) }}</div>
              </div>
              <div class="seller-check">
                <i v-if="tempSelectedSellerId === seller.sellerId" class="fas fa-check"></i>
              </div>
            </div>
          </div>
          
          <!-- 商家选择提示 -->
          <div v-if="!tempSelectedSellerId" class="seller-selection-hint">
            <i class="fas fa-info-circle"></i>
            请先选择一个订单
          </div>
        </div>

        <!-- 单商家时显示提示 -->
        <div v-else-if="sellerGroupsData && sellerGroupsData.length === 1" class="single-seller-hint">
          <div class="seller-info">
            <i class="fas fa-store"></i>
            <span>商家：{{ sellerGroupsData[0]?.sellerName }}</span>
          </div>
        </div>

        <!-- 优惠券列表 -->
        <div class="coupon-list" v-if="canShowCouponList">
          <!-- 可用优惠券 -->
          <div 
            class="coupon-item"
            v-for="coupon in filteredCoupons"
            :key="coupon.userCouponId"
            @click="selectCoupon(coupon)"
            :class="{
              'available': canUseCouponForSeller(coupon),
              'disabled': !canUseCouponForSeller(coupon),
              'selected': tempSelectedCoupon?.userCouponId === coupon.userCouponId
            }"
          >
            <div class="coupon-left">
              <div class="coupon-value">
                <span v-if="coupon.type === 1">
                  ¥{{ coupon.discountAmount }}
                </span>
                <span v-else-if="coupon.type === 2">
                  {{ (coupon.discountPercent * 10).toFixed(0) }}折
                </span>
              </div>
              <div class="coupon-type">{{ getCouponTypeText(coupon.type) }}</div>
            </div>
            <div class="coupon-right">
              <div class="coupon-name">{{ coupon.name }}</div>
              <div class="coupon-condition">
                <span v-if="coupon.minAmount > 0">满{{ coupon.minAmount }}元可用</span>
                <span v-else>无门槛使用</span>
              </div>
              <div class="coupon-time">有效期至: {{ formatDate(coupon.expireTime) }}</div>
              <div v-if="sellerGroupsData && sellerGroupsData.length > 1" class="coupon-apply-info">
                将应用于：{{ getSelectedSellerName(tempSelectedSellerId) }}
              </div>
              <div v-else class="coupon-apply-info">
                商家：{{ sellerGroupsData[0]?.sellerName }}
              </div>
              <div class="coupon-discount">
                预计节省: ¥{{ calculateCouponDiscount(coupon).toFixed(2) }}
              </div>
            </div>
            <div class="coupon-status" :class="{ 
              'available': canUseCouponForSeller(coupon), 
              'unavailable': !canUseCouponForSeller(coupon) 
            }">
              {{ canUseCouponForSeller(coupon) ? '可使用' : '不可用' }}
            </div>
            
            <!-- 选中标记 -->
            <div v-if="tempSelectedCoupon?.userCouponId === coupon.userCouponId" class="coupon-selected-mark">
              <i class="fas fa-check-circle"></i>
            </div>
          </div>

          <!-- 无可用优惠券 -->
          <div class="no-available-coupons" v-if="filteredCoupons.length === 0">
            <i class="fas fa-ticket-alt"></i>
            <p>暂无可用优惠券</p>
          </div>
        </div>

        <!-- 加载中 -->
        <div v-else-if="loading" class="coupon-loading">
          <i class="fas fa-spinner fa-spin"></i>
          加载中...
        </div>

        <!-- 底部操作 -->
        <div class="modal-footer" v-if="filteredCoupons.length > 0">
          <button class="btn-cancel" @click="clearCoupon" v-if="selectedCoupon">
            不使用优惠券
          </button>
          <button 
            class="btn-confirm" 
            @click="confirmCouponSelection"
            :disabled="!tempSelectedSellerId && sellerGroupsData && sellerGroupsData.length > 1"
          >
            确认选择
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
  import { ref, computed, watch, nextTick } from 'vue'
  import { useRouter } from 'vue-router'
  import { ElMessage } from 'element-plus'
  
  const router = useRouter()
  
  // Props
  const props = defineProps({
    coupons: {
      type: Array,
      default: () => []
    },
    selectedCoupon: {
      type: Object,
      default: null
    },
    selectedCouponForSellerId: {
      type: Number,
      default: null
    },
    sellerGroups: {
      type: Array,
      default: () => []
    },
    isDirectBuy: {
      type: Boolean,
      default: false
    },
    orderAmount: {
      type: Number,
      default: 0
    }
  })
  
  // Emits
  const emit = defineEmits(['select-coupon', 'clear-coupon', 'select-seller'])
  
  // 状态
  const showCouponList = ref(false)
  const tempSelectedSellerId = ref(null)
  const tempSelectedCoupon = ref(null)
  const loading = ref(false)
  
  // 计算属性 - 处理sellerGroups数据
  const sellerGroupsData = computed(() => {
    // 确保sellerGroups是数组
    if (Array.isArray(props.sellerGroups)) {
      return props.sellerGroups
    }
    return []
  })
  
  // 处理coupons数据
  const availableCouponsData = computed(() => {
    return Array.isArray(props.coupons) ? props.coupons : []
  })
  
  // 是否可以显示优惠券列表
  const canShowCouponList = computed(() => {
    // 如果只有一个商家或没有商家，直接显示优惠券列表
    if (sellerGroupsData.value.length <= 1) {
      return true
    }
    // 如果有多个商家，需要先选择商家
    if (sellerGroupsData.value.length > 1) {
      return tempSelectedSellerId.value !== null
    }
    return false
  })
  
  // 过滤后的优惠券列表
  const filteredCoupons = computed(() => {
    // 直接购买：检查订单总额是否满足优惠券条件
    if (props.isDirectBuy) {
      return availableCouponsData.value.filter(coupon => {
        return props.orderAmount >= (coupon.minAmount || 0)
      })
    }
    
    // 购物车购买：使用结算可用的优惠券
    const couponsForSettlement = availableCouponsForCurrentSettlement.value
    
    // 如果只有一个商家，直接返回该商家可用的优惠券
    if (sellerGroupsData.value.length === 1) {
      const sellerGroup = sellerGroupsData.value[0]
      return couponsForSettlement.filter(coupon => 
        coupon.availableSellers.includes(sellerGroup.sellerId)
      )
    }
    
    // 多商家：根据选择的商家过滤
    if (sellerGroupsData.value.length > 1 && tempSelectedSellerId.value) {
      return couponsForSettlement.filter(coupon => 
        coupon.availableSellers.includes(tempSelectedSellerId.value)
      )
    }
    
    // 默认返回所有结算可用的优惠券
    return couponsForSettlement
  })
  // 计算属性 - 当前结算信息可用的优惠券
  const availableCouponsForCurrentSettlement = computed(() => {
    if (availableCouponsData.value.length === 0 || sellerGroupsData.value.length === 0) {
      return []
    }
    
    // 收集所有可用的优惠券（去重）
    const allAvailableCoupons = new Map()
    
    // 检查每个商家组的优惠券可用性
    sellerGroupsData.value.forEach(sellerGroup => {
      const sellerSubtotal = sellerGroup.subtotal
      const sellerId = sellerGroup.sellerId
      
      availableCouponsData.value.forEach(coupon => {
        // 检查优惠券是否满足该商家的订单金额
        if (sellerSubtotal >= (coupon.minAmount || 0)) {
          // 使用 userCouponId 作为唯一标识
          const key = coupon.userCouponId
          if (!allAvailableCoupons.has(key)) {
            // 添加优惠券，同时记录它在哪些商家可用
            allAvailableCoupons.set(key, {
              ...coupon,
              availableSellers: [sellerId]
            })
          } else {
            // 如果已存在，添加商家到可用列表
            const existingCoupon = allAvailableCoupons.get(key)
            if (!existingCoupon.availableSellers.includes(sellerId)) {
              existingCoupon.availableSellers.push(sellerId)
            }
          }
        }
      })
    })
    console.log(availableCouponsData.value);
    
    // 转换为数组并返回
    return Array.from(allAvailableCoupons.values())
  })
  // 方法
  const getSelectedSellerName = (sellerId) => {
    if (!sellerId) return ''
    const seller = sellerGroupsData.value.find(s => s.sellerId === sellerId)
    return seller?.sellerName || `卖家${sellerId}`
  }
  
  const getCouponTypeText = (type) => {
    const typeMap = {
      1: '满减券',
      2: '折扣券'
    }
    return typeMap[type] || '未知类型'
  }
  
  const formatDate = (dateString) => {
    try {
      if (!dateString) return ''
      const date = new Date(dateString)
      return `${date.getFullYear()}.${(date.getMonth() + 1).toString().padStart(2, '0')}.${date.getDate().toString().padStart(2, '0')}`
    } catch (e) {
      console.error('格式化日期失败:', e)
      return dateString || ''
    }
  }
  
  // 打开优惠券选择模态框
  const openCouponModal = () => {
    // 重置临时选择
    tempSelectedSellerId.value = null
    tempSelectedCoupon.value = null
    
    console.log('打开优惠券模态框，当前选中的优惠券:', props.selectedCoupon, '商家ID:', props.selectedCouponForSellerId)
    
    // 如果之前有选中的优惠券和商家，恢复它们
    if (props.selectedCoupon && props.selectedCouponForSellerId) {
      tempSelectedCoupon.value = props.selectedCoupon
      tempSelectedSellerId.value = props.selectedCouponForSellerId
    }
    
    // 如果只有一个商家，自动选择该商家
    if (sellerGroupsData.value.length === 1) {
      tempSelectedSellerId.value = sellerGroupsData.value[0].sellerId
    }
    
    showCouponList.value = true
  }
  
  // 关闭模态框
  const closeCouponModal = () => {
    showCouponList.value = false
    tempSelectedSellerId.value = null
    tempSelectedCoupon.value = null
  }
  
  // 选择商家
  const selectSeller = (sellerId) => {
    tempSelectedSellerId.value = sellerId
    tempSelectedCoupon.value = null // 切换商家时清空优惠券选择
    console.log(`选择商家: ${sellerId}`)
  }
  
  // 检查优惠券是否可以用于当前商家
  const canUseCouponForSeller = (coupon) => {
    // 直接购买：检查订单总额
    if (props.isDirectBuy) {
      return props.orderAmount >= (coupon.minAmount || 0)
    }
    
    // 单商家
    if (sellerGroupsData.value.length === 1) {
      const sellerGroup = sellerGroupsData.value[0]
      return coupon.availableSellers?.includes(sellerGroup.sellerId) || false
    }
    
    // 多商家
    if (sellerGroupsData.value.length > 1 && tempSelectedSellerId.value) {
      return coupon.availableSellers?.includes(tempSelectedSellerId.value) || false
    }
    
    return false
  }
  
  // 计算优惠券折扣
  const calculateCouponDiscount = (coupon) => {
    if (!coupon) return 0
    
    let orderAmount = 0
    
    // 直接购买
    if (props.isDirectBuy) {
      orderAmount = props.orderAmount
    } else if (sellerGroupsData.value.length === 1) {
      // 单商家
      orderAmount = sellerGroupsData.value[0]?.subtotal || 0
    } else if (sellerGroupsData.value.length > 1 && tempSelectedSellerId.value) {
      // 多商家
      const sellerGroup = sellerGroupsData.value.find(s => s.sellerId === tempSelectedSellerId.value)
      orderAmount = sellerGroup?.subtotal || 0
    }
    
    if (orderAmount < (coupon.minAmount || 0)) return 0
    
    if (coupon.type === 1) {
      // 满减券
      return coupon.discountAmount || 0
    } else if (coupon.type === 2) {
      // 折扣券
      const discountPercent = coupon.discountPercent || 0
      const discount = orderAmount * (1 - discountPercent)
      if (coupon.maxDiscountAmount) {
        return Math.min(discount, coupon.maxDiscountAmount)
      }
      return discount
    }
    return 0
  }
  
  // 选择优惠券
  const selectCoupon = (coupon) => {
    // 检查是否可以选择
    if (sellerGroupsData.value.length > 1 && !tempSelectedSellerId.value) {
      ElMessage.warning('请先选择要应用优惠券的订单')
      return
    }
    
    if (!canUseCouponForSeller(coupon)) {
      ElMessage.warning('该优惠券不满足使用条件')
      return
    }
    
    // 切换选择状态
    if (tempSelectedCoupon.value?.userCouponId === coupon.userCouponId) {
      tempSelectedCoupon.value = null
    } else {
      tempSelectedCoupon.value = coupon
    }
  }
  
  // 确认优惠券选择
  const confirmCouponSelection = () => {
    // 检查条件
    if (sellerGroupsData.value.length > 1 && !tempSelectedSellerId.value) {
      ElMessage.warning('请选择要应用优惠券的订单')
      return
    }
    
    if (!tempSelectedCoupon.value) {
      ElMessage.warning('请选择优惠券')
      return
    }
    
    // 如果没有选择商家但只有一个商家，自动使用第一个商家
    let sellerId = tempSelectedSellerId.value
    if (sellerGroupsData.value.length === 1 && !sellerId) {
      sellerId = sellerGroupsData.value[0].sellerId
    }
    
    // 发射事件
    emit('select-coupon', tempSelectedCoupon.value)
    if (sellerId) {
      emit('select-seller', sellerId)
    }
    
    // 关闭模态框
    closeCouponModal()
  }
  
  // 清除优惠券
  const clearCoupon = () => {
    emit('clear-coupon')
    closeCouponModal()
    ElMessage.info('已取消使用优惠券')
  }
  
  
  
  // 监听商家选择变化
  watch(tempSelectedSellerId, (newVal) => {
    if (newVal && sellerGroupsData.value.length > 1) {
      console.log(`优惠券将应用到商家: ${newVal}`)
    }
  })
  
  // 监听props变化，重置内部状态
  watch(() => props.selectedCoupon, (newCoupon) => {
    console.log('选中的优惠券变化:', newCoupon)
    if (!newCoupon) {
      tempSelectedCoupon.value = null
    }
  })
  
  watch(() => props.selectedCouponForSellerId, (newSellerId) => {
    console.log('选中的商家ID变化:', newSellerId)
    if (!newSellerId) {
      tempSelectedSellerId.value = null
    }
  })
  
  watch(() => props.sellerGroups, (newGroups) => {
    console.log('商家分组数据变化:', newGroups)
    // 重置内部状态
    tempSelectedSellerId.value = null
    tempSelectedCoupon.value = null
    
    // 初始化时设置默认商家（如果只有一个）
    if (newGroups && newGroups.length === 1) {
      nextTick(() => {
        tempSelectedSellerId.value = newGroups[0].sellerId
      })
    }
  }, { immediate: true, deep: true })
  </script>
<style scoped>
.seller-selection-hint {
  margin-top: 10px;
  padding: 8px 12px;
  background-color: #fff3cd;
  border: 1px solid #ffeaa7;
  border-radius: 4px;
  color: #856404;
  font-size: 14px;
  display: flex;
  align-items: center;
}

.seller-selection-hint i {
  margin-right: 8px;
}

.single-seller-hint {
  padding: 15px 20px;
  background-color: #f8f9fa;
  border-bottom: 1px solid #eee;
}

.seller-info {
  display: flex;
  align-items: center;
  gap: 10px;
}

.seller-info i {
  color: #27ba9b;
}

.coupon-selected-mark {
  position: absolute;
  top: 10px;
  right: 10px;
  color: #27ba9b;
  font-size: 20px;
  animation: popIn 0.3s ease;
}

@keyframes popIn {
  0% { transform: scale(0); opacity: 0; }
  70% { transform: scale(1.2); opacity: 0.7; }
  100% { transform: scale(1); opacity: 1; }
}

.coupon-item.selected {
  box-shadow: 0 0 0 2px #27ba9b;
  position: relative;
}

.coupon-loading {
  padding: 40px 20px;
  text-align: center;
  color: #666;
}

.coupon-loading i {
  margin-right: 10px;
  color: #27ba9b;
}
.card {
  background: var(--bg-card);
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  padding: 25px;
  animation: fadeIn 0.5s ease;
}

.card-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 20px;
  color: var(--text-primary);
  display: flex;
  align-items: center;
}

.card-title i {
  margin-right: 8px;
  color: #ff6b6b;
}

/* 当前选中的优惠券 */
.current-coupon {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  color: white;
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 10px;
}

.coupon-info {
  display: flex;
  align-items: center;
  flex: 1;
}

.coupon-value {
  font-size: 24px;
  font-weight: bold;
  margin-right: 15px;
  min-width: 80px;
}

.coupon-details {
  flex: 1;
}

.coupon-name {
  font-weight: 600;
  margin-bottom: 5px;
}

.coupon-condition,
.coupon-expire {
  font-size: 12px;
  opacity: 0.9;
}

.change-coupon-btn {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  border: 1px solid rgba(255, 255, 255, 0.5);
  padding: 8px 15px;
  border-radius: 4px;
  cursor: pointer;
  transition: background 0.3s;
}

.change-coupon-btn:hover {
  background: rgba(255, 255, 255, 0.3);
}

/* 无优惠券状态 */
.no-coupon {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.select-coupon-btn {
  background: #27ba9b;
  color: white;
  border: none;
  padding: 12px 20px;
  border-radius: 6px;
  cursor: pointer;
  display: flex;
  align-items: center;
  transition: background 0.3s;
}

.select-coupon-btn:hover {
  background: #1e9e85;
}

.select-coupon-btn i {
  margin-right: 8px;
}

.coupon-count {
  color: #666;
  font-size: 14px;
}

/* 模态框 */
.modal-overlay {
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

.modal-content {
  background: white;
  border-radius: 12px;
  width: 90%;
  max-width: 500px;
  max-height: 80vh;
  overflow-y: auto;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

.modal-header {
  padding: 20px 25px;
  border-bottom: 1px solid #eaeaea;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.modal-header h3 {
  margin: 0;
  font-size: 1.3rem;
  font-weight: bold;
  color: #333;
}

.close-btn {
  background: none;
  border: none;
  font-size: 1.2rem;
  color: #777;
  cursor: pointer;
  transition: color 0.3s;
}

.close-btn:hover {
  color: #333;
}

/* 优惠券列表 */
.coupon-list {
  padding: 20px;
  max-height: 400px;
  overflow-y: auto;
}

.coupon-item {
  position: relative;
  display: flex;
  height: 120px;
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
  border-radius: 8px;
  margin-bottom: 15px;
  cursor: pointer;
  transition: all 0.3s ease;
  overflow: hidden;
}

.coupon-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
}

.coupon-item.available {
  background: linear-gradient(135deg, #ff6b6b, #ee5a52);
}

.coupon-item.unavailable {
  background: linear-gradient(135deg, #95a5a6, #7f8c8d);
  cursor: not-allowed;
  opacity: 0.7;
}

/* 左侧样式 */
.coupon-left {
  position: relative;
  width: 100px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  color: white;
  padding: 15px;
}

.coupon-left::after {
  content: '';
  position: absolute;
  right: -10px;
  top: 10px;
  bottom: 10px;
  width: 20px;
  background: 
    radial-gradient(circle at 0 10px, transparent 10px, white 10px) 0 10px,
    radial-gradient(circle at 0 30px, transparent 10px, white 10px) 0 30px,
    radial-gradient(circle at 0 50px, transparent 10px, white 10px) 0 50px,
    radial-gradient(circle at 0 70px, transparent 10px, white 10px) 0 70px,
    radial-gradient(circle at 0 90px, transparent 10px, white 10px) 0 90px;
  background-size: 20px 20px;
  background-repeat: repeat-y;
}

.coupon-value {
  font-size: 24px;
  font-weight: bold;
  margin-bottom: 5px;
}

.coupon-type {
  font-size: 12px;
  opacity: 0.9;
}

/* 右侧样式 */
.coupon-right {
  flex: 1;
  padding: 15px;
  background: white;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.coupon-name {
  font-size: 16px;
  font-weight: bold;
  color: #333;
  margin-bottom: 8px;
}

.coupon-condition {
  font-size: 12px;
  color: #666;
  margin-bottom: 5px;
}

.coupon-time {
  font-size: 11px;
  color: #999;
  margin-bottom: 5px;
}

.coupon-discount {
  font-size: 12px;
  color: #e60012;
  font-weight: 600;
}

/* 状态标签 */
.coupon-status {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 2px 8px;
  border-radius: 10px;
  font-size: 10px;
  color: white;
  background: rgba(255, 255, 255, 0.3);
}

/* 无可用优惠券 */
.no-available-coupons {
  text-align: center;
  padding: 40px 20px;
  color: #999;
}

.no-available-coupons i {
  font-size: 48px;
  margin-bottom: 15px;
  color: #ccc;
}

.no-available-coupons p {
  margin-bottom: 20px;
}

/* 模态框底部 */
.modal-footer {
  padding: 20px 25px;
  border-top: 1px solid #eaeaea;
  display: flex;
  gap: 10px;
  justify-content: flex-end;
}

.btn-cancel {
  background: #f5f5f5;
  color: #666;
  border: 1px solid #ddd;
  padding: 10px 20px;
  border-radius: 6px;
  cursor: pointer;
}

.btn-confirm {
  background: #27ba9b;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 6px;
  cursor: pointer;
}

.btn-cancel:hover {
  background: #e8e8e8;
}

.btn-confirm:hover {
  background: #1e9e85;
}
/* 新增样式 */
.coupon-hint {
  font-size: 12px;
  color: #ff6b6b;
  margin-left: 10px;
  font-weight: normal;
}

.coupon-apply-to {
  font-size: 12px;
  color: #666;
  margin: 4px 0;
}

.seller-name {
  font-weight: 600;
  color: #27ba9b;
}

.coupon-rule-hint {
  font-size: 12px;
  color: #ff6b6b;
  margin-left: 10px;
  font-weight: normal;
}
.coupon-count.hint {
    color: #ff9800; /* 橙色提示 */
    font-size: 13px;
  }
.seller-selection {
  padding: 15px 20px;
  border-bottom: 1px solid #eee;
}

.seller-selection h4 {
  margin: 0 0 10px 0;
  font-size: 14px;
  color: #333;
}

.seller-options {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.seller-option {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 15px;
  border: 1px solid #ddd;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s;
}

.seller-option:hover {
  border-color: #27ba9b;
  background: #f0f9f7;
}

.seller-option.selected {
  border-color: #27ba9b;
  background: #f0f9f7;
}


.seller-name {
  font-weight: 600;
  color: #333;
  margin-bottom: 4px;
}

.seller-subtotal {
  font-size: 12px;
  color: #666;
}

.seller-check {
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #27ba9b;
}

.coupon-apply-info {
  font-size: 11px;
  color: #27ba9b;
  margin-bottom: 4px;
}

/* 不可用的优惠券样式 */
.coupon-item.disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.coupon-item.disabled:hover {
  transform: none;
  box-shadow: none;
}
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

/* 响应式设计 */
@media (max-width: 480px) {
  .current-coupon {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .change-coupon-btn {
    align-self: flex-end;
  }
  
  .no-coupon {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .coupon-item {
    height: 100px;
  }
  
  .coupon-left {
    width: 80px;
  }
  
  .coupon-value {
    font-size: 20px;
  }
}
</style>