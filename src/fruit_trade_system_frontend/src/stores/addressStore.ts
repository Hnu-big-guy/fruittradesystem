import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { Address, AddressDTO } from '../types/addressType'
import { addressApi } from '../apis/address'
import { useAuthStore } from './authStore'
import { requestUtils } from '@/utils/request'
export const useAddressStore = defineStore('address', () => {
  // 状态
  const addressList = ref<Address[]>([])
  const defaultAddress = ref<Address | null>(null)
  const loading = ref<boolean>(false)
  const error = ref<string>('')
  // 获取 authStore
  const authStore = useAuthStore()
  // 清除错误
  const clearError = () => {
    error.value = ''
  }

   // 从地址对象生成 region 字符串
   const generateRegion = (address: Address): string => {
    return `${address.province} ${address.city} ${address.district}`.trim()
  }

  // 将后端地址格式转换为前端页面格式
  const transformAddressForFrontend = (address: Address): any => {
    return {
      id: address.id,
      name: address.receiverName,
      region: generateRegion(address),
      province: address.province,
      city: address.city,
      district: address.district,
      detail: address.detailAddress,
      phone: address.receiverPhone,
      isDefault: address.isDefault === 1,
      tag: address.tag
    }
  }

  // 将前端表单数据转换为 DTO
  const transformFormToDTO = (formData: any): AddressDTO => {
    console.log('转换表单数据到DTO:', formData)
    return {
      userId: authStore.userInfo?.id || 0,  // 修复：从 authStore 获取 userId
      id: formData.id,
      receiverName: formData.name,
      receiverPhone: formData.phone,
      region: formData.region, // 直接使用组件中转换好的地区字符串
      detailAddress: formData.detail,
      isDefault: formData.isDefault,
      tag: formData.tag
    }
  }

  // 获取地址列表
  const fetchAddressList = async (): Promise<boolean> => {
    loading.value = true
    clearError()
    try {
      console.log('开始获取地址列表...')
      const response = await addressApi.getAddressList()
      console.log('地址列表响应:', response)
      
      if (response.code === 1 && response.data) {
        addressList.value = response.data
        // 查找默认地址
        defaultAddress.value = response.data.find(addr => addr.isDefault === 1) || null
        console.log('成功获取地址列表，数量:', addressList.value.length)
        return true
      } else {
        error.value = response.message || '获取地址列表失败'
        console.error('获取地址列表失败:', response.message)
        return false
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '网络错误'
      error.value = message
      console.error('获取地址列表异常:', error)
      return false
    } finally {
      loading.value = false
    }
  }

  // 获取默认地址
  const fetchDefaultAddress = async (): Promise<boolean> => {
    clearError()
    try {
      console.log('开始获取默认地址...')
      const response = await addressApi.getDefaultAddress()
      console.log('默认地址响应:', response)
      
      if (response.code === 1 && response.data) {
        defaultAddress.value = response.data
        return true
      } else {
        error.value = response.message || '获取默认地址失败'
        console.error('获取默认地址失败:', response.message)
        return false
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '网络错误'
      error.value = message
      console.error('获取默认地址异常:', error)
      return false
    }
  }

  // 添加地址
  const addAddress = async (formData: any): Promise<{ success: boolean; message: string }> => {
    clearError()
    try {
      console.log('开始添加地址，数据:', formData)
      const addressDTO = transformFormToDTO(formData)
      const response = await addressApi.addAddress(addressDTO)
      console.log('添加地址响应:', response)
      
      if (response.code === 1) {
        requestUtils.clearCacheForUrl(`/addresses/list`)
        await fetchAddressList()
        return { success: true, message: '添加成功' }
      } else {
        const message = response.message || '添加失败'
        error.value = message
        return { success: false, message }
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '添加失败'
      error.value = message
      console.error('添加地址异常:', error)
      return { success: false, message }
    }
  }

  // 更新地址
  const updateAddress = async (formData: any): Promise<{ success: boolean; message: string }> => {
    clearError()
    try {
      console.log('开始更新地址，数据:', formData)
      const addressDTO = transformFormToDTO(formData)
      const response = await addressApi.updateAddress(addressDTO)
      console.log('更新地址响应:', response)
      
      if (response.code === 1) {
        requestUtils.clearCacheForUrl(`/addresses/list`)
        await fetchAddressList()
        return { success: true, message: '更新成功' }
      } else {
        const message = response.message || '更新失败'
        error.value = message
        return { success: false, message }
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '更新失败'
      error.value = message
      console.error('更新地址异常:', error)
      return { success: false, message }
    }
  }

  // 删除地址
  const deleteAddress = async (addressId: number): Promise<{ success: boolean; message: string }> => {
    clearError()
    try {
      console.log('开始删除地址，ID:', addressId)
      const response = await addressApi.deleteAddress(addressId)
      console.log('删除地址响应:', response)
      
      if (response.code === 1) {
        await fetchAddressList()
        return { success: true, message: '删除成功' }
      } else {
        const message = response.message || '删除失败'
        error.value = message
        return { success: false, message }
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '删除失败'
      error.value = message
      console.error('删除地址异常:', error)
      return { success: false, message }
    }
  }

  // 设置默认地址
  const setDefaultAddress = async (addressId: number): Promise<{ success: boolean; message: string }> => {
    clearError()
    try {
      // 先获取地址详情
      const addressResponse = await addressApi.getAddressById(addressId)
      if (addressResponse.code !== 1 || !addressResponse.data) {
        return { success: false, message: '地址不存在' }
      }

      const address = addressResponse.data
      const updateDTO: AddressDTO = {
        userId: authStore.userInfo?.id || 0,  // 修复：从 authStore 获取 userId
        id: address.id,
        receiverName: address.receiverName,
        receiverPhone: address.receiverPhone,
        region: generateRegion(address),
        detailAddress: address.detailAddress,
        isDefault: true,
        tag: address.tag
      }

      const response = await addressApi.updateAddress(updateDTO)
      
      if (response.code === 1) {
      requestUtils.clearAllCache()
        await fetchAddressList()
        return { success: true, message: '设置默认地址成功' }
      } else {
        return { success: false, message: response.message || '设置默认地址失败' }
      }
    } catch (error: any) {
      const message = error.response?.data?.msg || error.message || '设置默认地址失败'
      error.value = message
      console.error('设置默认地址失败:', error)
      return { success: false, message }
    }
  }

  // 获取转换后的地址列表（用于前端页面显示）
  const getTransformedAddressList = () => {
    return addressList.value.map(transformAddressForFrontend)
  }

  // 获取转换后的默认地址
  const getTransformedDefaultAddress = () => {
    return defaultAddress.value ? transformAddressForFrontend(defaultAddress.value) : null
  }

  // 初始化
  const init = async () => {
    await fetchAddressList()
  }

  return {
    // 状态
    addressList,
    defaultAddress,
    loading,
    error,
    
    // 计算属性
    getTransformedAddressList,
    getTransformedDefaultAddress,
    
    // 方法
    fetchAddressList,
    fetchDefaultAddress,
    addAddress,
    updateAddress,
    deleteAddress,
    setDefaultAddress,
    clearError,
    init
  }
})