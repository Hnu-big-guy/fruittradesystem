package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.AddCartDTO;
import com.js.fruit_trade_system.dto.UpdateCartDTO;
import com.js.fruit_trade_system.service.CartService;
import com.js.fruit_trade_system.vo.CartSettlementVO;
import com.js.fruit_trade_system.vo.CartSummaryVO;
import com.js.fruit_trade_system.vo.CartVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import java.util.List;

/**
 * 购物车Controller
 */
@Slf4j
@RestController
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private CartService cartService;

    /**
     * 添加商品到购物车
     */
    @PostMapping("/add")
    public Result addCart(@Valid @RequestBody AddCartDTO dto) {
        cartService.addCart(dto);
        return Result.success();
    }

    /**
     * 获取购物车列表
     */
    @GetMapping("/list")
    public Result getCartList(@RequestParam Long userId) {
        List<CartVO> cartList = cartService.getCartList(userId);
        return Result.success(cartList);
    }

    /**
     * 更新购物车中商品数量（比如加或者减）
     */
    @PutMapping("/quantity")
    public Result updateQuantity(@Valid @RequestBody UpdateCartDTO dto) {
        cartService.updateCartQuantity(dto);
        return Result.success();
    }

    /**
     * 更新购物车选中状态（取消选中商品）
     */
    @PutMapping("/selected/{productId}/{selected}")
    public Result updateSelected(@RequestParam Long userId,
                                 @PathVariable Long productId,
                                 @PathVariable Integer selected) {
        cartService.updateCartSelected(userId, productId, selected);
        return Result.success();
    }

    /**
     * 删除单个商品
     */
    @DeleteMapping("/{productId}")
    public Result deleteCart(@RequestParam Long userId, @PathVariable Long productId) {
        cartService.deleteCart(userId, productId);
        return Result.success();
    }

    /**
     * 批量删除商品
     */
    @DeleteMapping("/batch")
    public Result deleteBatch(@RequestParam Long userId, @RequestBody List<Long> productIds) {
        cartService.deleteBatchCart(userId, productIds);
        return Result.success();
    }

    /**
     * 获取购物车统计信息（选中商品的总件数和总金额）
     */
    @GetMapping("/summary")
    public Result getCartSummary(@RequestParam Long userId) {
        CartSummaryVO summary = cartService.getCartSummary(userId);
        return Result.success(summary);
    }

    /**
     * 获取购物车结算信息（点击结算后展示）
     */
    @PostMapping("/settlement")
    public Result getCartSettlement(@RequestParam Long userId, @RequestBody List<Long> productIds) {
        CartSettlementVO settlementVO = cartService.getCartSettlement(userId, productIds);
        return Result.success(settlementVO);
    }
}


