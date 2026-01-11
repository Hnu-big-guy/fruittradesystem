package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.AddressDTO;
import com.js.fruit_trade_system.pojo.Address;
import com.js.fruit_trade_system.service.AddressService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 收货地址控制器
 */
@RestController
@RequestMapping("/addresses")
public class AddressController {

    @Autowired
    private AddressService addressService;

    /**
     * 添加新地址
     */
    @PostMapping
    public Result addAddress(@Validated @RequestBody AddressDTO addressDTO) {
        Address newAddress = addressService.addAddress(addressDTO);
        return Result.success(newAddress);
    }

    /**
     * 更新地址信息
     */
    @PutMapping
    public Result updateAddress(@Validated @RequestBody AddressDTO addressDTO) {
        Address updatedAddress = addressService.updateAddress(addressDTO);
        return Result.success(updatedAddress);
    }

    /**
     * 删除地址
     */
    @DeleteMapping("/{addressId}")
    public Result deleteAddress(@RequestHeader("userId") Long userId,
                                                @PathVariable Long addressId) {
        boolean result = addressService.deleteAddress(userId, addressId);
        return result ? Result.success("删除成功") : Result.error("删除失败");
    }

    /**
     * 获取单个地址详情
     */
    @GetMapping("/{addressId}")
    public Result getAddressById(@RequestHeader("userId") Long userId,
                                                 @PathVariable Long addressId) {
        Address address = addressService.getAddressById(userId, addressId);
        return address != null ? Result.success(address) : Result.error("地址不存在");
    }

    /**
     * 获取用户所有地址列表
     */
    @GetMapping("/list")
    public Result getUserAddresses(@RequestHeader("userId") Long userId) {
        List<Address> addresses = addressService.getUserAddresses(userId);
        return Result.success(addresses);
    }

    /**
     * 获取用户默认地址
     */
    @GetMapping("/default")
    public Result getDefaultAddress(@RequestHeader("userId") Long userId) {
        Address defaultAddress = addressService.getDefaultAddress(userId);
        return defaultAddress != null ? Result.success(defaultAddress) : Result.error("默认地址不存在");
    }
}
