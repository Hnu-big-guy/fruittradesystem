import request from '../utils/request'
import type { 
  Address, 
  AddressDTO, 
  AddressListResponse, 
  AddressResponse, 
  BaseResponse 
} from '../types/addressType'

// 地址管理相关 API
export const addressApi = {
  // 获取地址列表
  getAddressList: (): Promise<AddressListResponse> => {
    return request.get('/addresses/list')
  },

  // 获取单个地址详情
  getAddressById: (addressId: number): Promise<AddressResponse> => {
    return request.get(`/addresses/${addressId}`)
  },

  // 获取默认地址
  getDefaultAddress: (): Promise<AddressResponse> => {
    return request.get('/addresses/default')
  },

  // 添加地址
  addAddress: (data: AddressDTO): Promise<AddressResponse> => {
    return request.post('/addresses', data)
  },

  // 更新地址
  updateAddress: (data: AddressDTO): Promise<AddressResponse> => {
    return request.put('/addresses', data)
  },

  // 删除地址
  deleteAddress: (addressId: number): Promise<BaseResponse> => {
    return request.delete(`/addresses/${addressId}`)
  }
}