package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.vo.CouponVO;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 优惠券Controller
 */
@Slf4j
@RestController
@RequestMapping("/api/coupon")
public class CouponController {

    @Autowired
    private CouponService couponService;

    /**
     * 查询用户优惠券列表
     * @param status 状态：1-未使用，2-已使用，3-已过期，null-全部
     */
    @GetMapping("/list")
    public Result getUserCoupons(HttpServletRequest request,
                                 @RequestParam(required = false) Integer status) {
        // 从request中获取当前登录用户ID
        Long userId = (Long) request.getAttribute("userId");
        log.info("查询用户{}的优惠券列表, status={}", userId, status);
        List<CouponVO> coupons = couponService.getUserCoupons(userId, status);
        return Result.success(coupons);
    }

    /**
     * 查询用户可用优惠券数量
     */
    @GetMapping("/count")
    public Result getUserAvailableCouponCount(HttpServletRequest request) {
        // 从request中获取当前登录用户ID
        Long userId = (Long) request.getAttribute("userId");
        log.info("查询用户{}的可用优惠券数量", userId);
        int count = couponService.getUserAvailableCouponCount(userId);
        return Result.success(count);
    }
}