import { defineStore } from 'pinia';
import { ref, computed } from 'vue';
import { getGlobalUserId } from '@/utils/globalUserId'
import type { 
  AddToCartDTO,
  CartDetail
} from '@/types/cartType';
import { cartApi } from '@/apis/cart';
import { requestUtils } from '@/utils/request';
export const useCartStore = defineStore('cart', () => {
  // state
  const cartItems = ref<CartDetail[]>([])
  const loading = ref(false)
  const cartSummary = ref<any>(null)
 
  // actions
  const addToCart = async (data: AddToCartDTO): Promise<any> => {
    try {
      loading.value = true
      const response = await cartApi.addToCart(data)
      return response
    } catch (error) {
      console.error('添加购物车失败:', error);
      throw error;
    } finally {
      loading.value = false
    }
  }

  // 获取购物车列表
  const fetchCartList = async (userId: number): Promise<any> => {
    try {
      loading.value = true
      requestUtils.clearCacheForUrl(`/cart/list?userId=${userId}`)
      const response = await cartApi.getCartList(userId)
      if (response.code === 1 && response.data) {
        cartItems.value = response.data
      } else if (response.code !== 1) {
        throw new Error(response.msg || '获取购物车列表失败')
      }
      return response
    } catch (error: any) {
      console.error('获取购物车列表失败:', error)
      
      if (error.response?.status === 401) {
        localStorage.removeItem('token')
        localStorage.removeItem('userInfo')
      }
      
      throw error
    } finally {
      loading.value = false
    }
  }
  // 在 fetchSettlement 方法中添加数据处理
const fetchSettlement = async (productIds: number[]): Promise<any> => {
  try {
    loading.value = true
    
    const userId = getGlobalUserId()
    if (!userId) {
      throw new Error('用户未登录')
    }
    
    console.log('请求结算接口，参数：', { userId, productIds })
    
    const response = await cartApi.getCartSettlement(userId, productIds)
    console.log('结算接口返回：', response)
    
    if (response.code === 1) {
      // 处理返回数据，确保sellerGroups是数组
      let data = response.data
      
      if (data && data.sellerGroups) {
        // 如果sellerGroups是对象，转换为数组
        if (!Array.isArray(data.sellerGroups) && typeof data.sellerGroups === 'object') {
          data.sellerGroups = Object.values(data.sellerGroups)
        }
        
        // 确保每个商家组有必要的字段
        data.sellerGroups = data.sellerGroups.map((group: any) => ({
          sellerId: group.sellerId || group.seller_id || 0,
          sellerName: group.sellerName || group.seller_name || `卖家${group.sellerId}`,
          subtotal: group.subtotal || 0,
          items: Array.isArray(group.items) ? group.items : []
        }))
      }
      
      return { ...response, data }
    } else {
      throw new Error(response.msg || '获取结算信息失败')
    }
  } catch (error: any) {
    console.error('获取结算信息失败:', error)
    throw error
  } finally {
    loading.value = false
  }
}
 //获取购物车统计信息
 const getCartSummary = async (): Promise<any> => {
  try {
    loading.value = true
    
    const userId = getGlobalUserId()
    if (!userId) {
      throw new Error('用户未登录')
    }
    
    const response = await cartApi.getCartSummary(userId)
    
    if (response.code === 1 && response.data) {    
      cartSummary.value = response.data
    } else if (response.code !== 1) {
      throw new Error(response.msg || '获取购物车统计信息失败')
    }
    
    return response
  } catch (error) {
    console.error('获取购物车统计信息失败:', error)
    throw error
  } finally {
    loading.value = false
  }
}

  // 更新购物车数量
  const updateCartQuantity = async (productId: number, quantity: number): Promise<{
    success: boolean;
    data?: any;
    msg?: string;
  }> => {
    try {
      const userId = getGlobalUserId()
      if (!userId) {
        return { success: false, msg: '用户未登录' }
      }
      
      const response = await cartApi.updateQuantity({ 
        userId, 
        productId,
        quantity 
      })
      if (response.code === 1) {
        // 更新本地状态
        const item = cartItems.value.find(item => item.productId === productId)
        if (item) {
          item.quantity = quantity
        }
        return { success: true }
      } else {
        return { success: false, msg: response.msg }
      }
    } catch (error: any) {
      console.error('更新购物车数量失败:', error)
      return { 
        success: false, 
        msg: error.msg || '网络请求失败'
      }
    }
  }

  //更新购物车选中状态
  const updateCartSelected = async (productId: number, selected: number): Promise<any> => {
    try {
      loading.value = true
      
      const userId = getGlobalUserId()
      if (!userId) {
        throw new Error('用户未登录')
      }
      
      const response = await cartApi.updateSelected(userId, productId, selected)
      
      // 更新本地状态
      const item = cartItems.value.find(item => item.productId === productId)
      if (item) {
        item.selected = selected
      }
      
      return response
    } catch (error) {
      console.error('更新购物车选中状态失败:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  // 删除购物车商品
  const deleteCartItem = async (productId: number): Promise<any> => {
    try {
      loading.value = true
      
      const userId = getGlobalUserId()
      if (!userId) {
        throw new Error('用户未登录')
      }
      
      const response = await cartApi.deleteCartItem(userId, productId)
      
      // 更新本地状态
      cartItems.value = cartItems.value.filter(item => item.productId !== productId)
      return response
    } catch (error) {
      console.error('删除购物车商品失败:', error)
      throw error
    } finally {
      loading.value = false
    }
  }
// 批量删除购物车商品
const deleteBatchCart = async (productIds: number[]): Promise<any> => {
  try {
    loading.value = true
    console.log('==========');
    
    const userId = getGlobalUserId()
    console.log(userId)
    if (!userId) {
      throw new Error('用户未登录')
    }
    
    // 调用后端API批量删除
    const response = await cartApi.deleteBatchCart(userId, productIds)
    
    // 更新本地状态
    cartItems.value = cartItems.value.filter(item => !productIds.includes(item.productId))
    
    return response
  } catch (error) {
    console.error('批量删除购物车商品失败:', error)
    throw error
  } finally {
    loading.value = false
  }
}
  // 计算属性
  const totalCount = computed(() => {
    return cartItems.value.reduce((total, item) => total + item.quantity, 0)
  })

  const selectedItems = computed(() => {
    return cartItems.value.filter(item => item.selected === 1)
  })

  const selectedTotalPrice = computed(() => {
    return selectedItems.value.reduce((total, item) => {
      return total + (item.price * item.quantity)
    }, 0)
  })
  //从后端获取的统计信息的计算属性
  const summarySelectedCount = computed(() => {
    return cartSummary.value?.selectedCount || 0
  })

  const summaryTotalQuantity = computed(() => {
    return cartSummary.value?.totalQuantity || 0
  })

  const summaryTotalAmount = computed(() => {
    return cartSummary.value?.totalAmount || 0
  })
  return {
    loading: computed(() => loading.value),
    cartItems,
    cartSummary,
    totalCount,
    selectedItems,
    selectedTotalPrice,
    summarySelectedCount,
    summaryTotalQuantity,
    summaryTotalAmount,
    addToCart,
    fetchCartList,
    updateCartQuantity,
    updateCartSelected,
    deleteBatchCart,
    deleteCartItem,
    getCartSummary,
    fetchSettlement
  }
})