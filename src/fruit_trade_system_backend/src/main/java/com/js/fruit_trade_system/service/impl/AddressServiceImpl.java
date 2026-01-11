package com.js.fruit_trade_system.service.impl;

import com.js.fruit_trade_system.dto.AddressDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.AddressMapper;
import com.js.fruit_trade_system.pojo.Address;
import com.js.fruit_trade_system.service.AddressService;
import com.js.fruit_trade_system.util.RedisConstants;
import com.js.fruit_trade_system.util.RedisUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.concurrent.TimeUnit;

/**
 * 地址管理服务实现类
 */
@Service
public class AddressServiceImpl implements AddressService {

    @Autowired
    private AddressMapper addressMapper;
    
    @Autowired
    private RedisUtils redisUtils;

    /**
     * 添加收货地址
     * @param addressDTO
     * @return
     */
    @Override
    @Transactional
    public Address addAddress(AddressDTO addressDTO) {
        Address address = new Address();
        address.setUserId(addressDTO.getUserId());
        address.setReceiverName(addressDTO.getReceiverName());
        address.setReceiverPhone(addressDTO.getReceiverPhone());
        address.setDetailAddress(addressDTO.getDetailAddress());
        address.setTag(addressDTO.getTag());

        // 解析地区信息（省份、城市、区县）
        parseRegion(addressDTO.getRegion(), address);

        // 处理默认地址逻辑
        if (Boolean.TRUE.equals(addressDTO.getIsDefault())) {
            address.setIsDefault(1);
            // 将用户其他地址设置为非默认
            addressMapper.updateOtherAddressesToNonDefault(addressDTO.getUserId(), null);
        } else {
            address.setIsDefault(0);
            // 如果是第一个地址，自动设为默认
            List<Address> existingAddresses = addressMapper.findByUserId(addressDTO.getUserId());
            if (existingAddresses == null || existingAddresses.isEmpty()) {
                address.setIsDefault(1);
            }
        }

        addressMapper.insert(address);
        
        // 更新缓存：删除用户地址列表和默认地址缓存
        clearUserAddressCache(addressDTO.getUserId());
        
        return address;
    }

    /**
     * 更新收货地址
     * @param addressDTO
     * @return
     */
    @Override
    @Transactional
    public Address updateAddress(AddressDTO addressDTO) {
        // 验证地址是否存在且属于该用户
        Address existingAddress = addressMapper.findById(addressDTO.getId(), addressDTO.getUserId());
        if (existingAddress == null) {
            throw new BusinessException("地址不存在或无权操作");
        }

        // 更新地址信息
        existingAddress.setReceiverName(addressDTO.getReceiverName());
        existingAddress.setReceiverPhone(addressDTO.getReceiverPhone());
        existingAddress.setDetailAddress(addressDTO.getDetailAddress());
        existingAddress.setTag(addressDTO.getTag());

        // 解析地区信息
        parseRegion(addressDTO.getRegion(), existingAddress);

        // 处理默认地址逻辑
        if (Boolean.TRUE.equals(addressDTO.getIsDefault()) && existingAddress.getIsDefault() != 1) {
            existingAddress.setIsDefault(1);
            // 将用户其他地址设置为非默认
            addressMapper.updateOtherAddressesToNonDefault(addressDTO.getUserId(), existingAddress.getId());
        } else if (Boolean.FALSE.equals(addressDTO.getIsDefault())) {
            existingAddress.setIsDefault(0);
        }

        addressMapper.update(existingAddress);
        
        // 更新缓存：删除单个地址、用户地址列表和默认地址缓存
        clearAddressCache(addressDTO.getUserId(), existingAddress.getId());
        
        return existingAddress;
    }

    /**
     * 删除收货地址
     * @param userId
     * @param addressId
     * @return
     */
    @Override
    @Transactional
    public boolean deleteAddress(Long userId, Long addressId) {
        // 验证地址是否存在
        Address address = addressMapper.findById(addressId, userId);
        if (address == null) {
            throw new BusinessException("地址不存在或无权操作");
        }

        // 执行软删除
        int result = addressMapper.deleteById(addressId, userId);
        
        // 如果删除的是默认地址，将其他地址中的一个设为默认
        if (address.getIsDefault() == 1) {
            List<Address> remainingAddresses = addressMapper.findByUserId(userId);
            if (!remainingAddresses.isEmpty()) {
                // 将第一个地址设为默认
                Address defaultAddress = remainingAddresses.get(0);
                defaultAddress.setIsDefault(1);
                addressMapper.update(defaultAddress);
            }
        }

        // 更新缓存：删除单个地址、用户地址列表和默认地址缓存
        clearAddressCache(userId, addressId);
        
        return result > 0;
    }

    /**
     * 查询收货地址详情
     * @param userId
     * @param addressId
     * @return
     */
    @Override
    public Address getAddressById(Long userId, Long addressId) {
        // 构建缓存键
        String key = RedisConstants.ADDRESS_KEY + addressId;
        
        // 从缓存查询
        Address address = redisUtils.queryWithMutex(key, addressId, Address.class, 
            id -> addressMapper.findById(id, userId), 
            RedisConstants.ADDRESS_EXPIRE_HOURS, TimeUnit.HOURS);
        
        if (address == null) {
            throw new BusinessException("地址不存在或无权查看");
        }
        
        return address;
    }

    /**
     * 查询用户的所有收货地址
     * @param userId
     * @return
     */
    @Override
    public List<Address> getUserAddresses(Long userId) {
        // 构建缓存键
        String key = RedisConstants.ADDRESS_USER_KEY + userId;
        
        // 从缓存查询
        return redisUtils.queryListWithMutex(key, Address.class, 
            () -> addressMapper.findByUserId(userId), 
            RedisConstants.ADDRESS_EXPIRE_HOURS, TimeUnit.HOURS);
    }

    /**
     * 查询用户的默认收货地址
     * @param userId
     * @return
     */
    @Override
    public Address getDefaultAddress(Long userId) {
        // 构建缓存键
        String key = RedisConstants.ADDRESS_DEFAULT_KEY + userId;
        
        // 从缓存查询
        return redisUtils.queryWithMutex(key, userId, Address.class, 
            id -> addressMapper.findDefaultByUserId(id), 
            RedisConstants.ADDRESS_EXPIRE_HOURS, TimeUnit.HOURS);
    }

    /**
     * 解析地区信息（省份、城市、区县）
     */
    private void parseRegion(String region, Address address) {
        // 简单处理，假设地区格式为"省份 城市 区县"
        String[] parts = region.split("\\s+");
        if (parts.length >= 3) {
            address.setProvince(parts[0]);
            address.setCity(parts[1]);
            address.setDistrict(parts[2]);
        } else if (parts.length == 2) {
            address.setProvince(parts[0]);
            address.setCity(parts[1]);
            address.setDistrict("");
        } else if (parts.length == 1) {
            address.setProvince(parts[0]);
            address.setCity("");
            address.setDistrict("");
        }
    }
    
    /**
     * 清除地址相关缓存
     */
    private void clearAddressCache(Long userId, Long addressId) {
        // 清除单个地址缓存
        redisUtils.delete(RedisConstants.ADDRESS_KEY + addressId);
        
        // 清除用户地址列表和默认地址缓存
        clearUserAddressCache(userId);
    }
    
    /**
     * 清除用户地址相关缓存
     */
    private void clearUserAddressCache(Long userId) {
        // 清除用户地址列表缓存
        redisUtils.delete(RedisConstants.ADDRESS_USER_KEY + userId);
        
        // 清除用户默认地址缓存
        redisUtils.delete(RedisConstants.ADDRESS_DEFAULT_KEY + userId);
    }
}