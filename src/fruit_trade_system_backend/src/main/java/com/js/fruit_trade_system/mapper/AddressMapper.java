package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Address;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 地址管理Mapper接口
 */
@Mapper
public interface AddressMapper {

    /**
     * 添加收货地址
     */
    int insert(Address address);

    /**
     * 更新收货地址
     */
    int update(Address address);

    /**
     * 软删除收货地址
     */
    int deleteById(@Param("id") Long id, @Param("userId") Long userId);

    /**
     * 根据ID查询地址
     */
    Address findById(@Param("id") Long id, @Param("userId") Long userId);

    /**
     * 查询用户的所有地址
     */
    List<Address> findByUserId(Long userId);

    /**
     * 将用户的其他地址设置为非默认
     */
    int updateOtherAddressesToNonDefault(@Param("userId") Long userId, @Param("excludeId") Long excludeId);

    /**
     * 查询用户的默认地址
     */
    Address findDefaultByUserId(Long userId);
}