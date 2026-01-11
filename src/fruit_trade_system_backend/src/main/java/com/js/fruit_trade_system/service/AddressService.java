package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AddressDTO;
import com.js.fruit_trade_system.pojo.Address;

import java.util.List;

/**
 * 地址管理服务接口
 */
public interface AddressService {

    /**
     * 添加收货地址
     */
    Address addAddress(AddressDTO addressDTO);

    /**
     * 更新收货地址
     */
    Address updateAddress(AddressDTO addressDTO);

    /**
     * 删除收货地址
     */
    boolean deleteAddress(Long userId, Long addressId);

    /**
     * 查询收货地址详情
     */
    Address getAddressById(Long userId, Long addressId);

    /**
     * 查询用户的所有收货地址
     */
    List<Address> getUserAddresses(Long userId);

    /**
     * 查询用户的默认收货地址
     */
    Address getDefaultAddress(Long userId);
}
