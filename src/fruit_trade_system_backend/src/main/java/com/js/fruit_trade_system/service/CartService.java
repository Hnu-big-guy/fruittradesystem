package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AddCartDTO;
import com.js.fruit_trade_system.dto.UpdateCartDTO;
import com.js.fruit_trade_system.vo.CartSettlementVO;
import com.js.fruit_trade_system.vo.CartSummaryVO;
import com.js.fruit_trade_system.vo.CartVO;
import org.springframework.stereotype.Service;
import java.util.List;


/**
 * 购物车Service接口
 */
@Service
public interface CartService {

    /**
     * 添加购物车
     */
    void addCart(AddCartDTO dto);

    /**
     * 获取用户购物车列表
     */
    List<CartVO> getCartList(Long userId);

    /**
     * 更新购物车中商品数量
     */
    void updateCartQuantity(UpdateCartDTO dto);

    /**
     * 更新购物车商品选中状态
     */
    void updateCartSelected(Long userId, Long productId, Integer selected);

    /**
     * 删除购物车
     */
    void deleteCart(Long userId, Long productId);

    /**
     * 批量删除购物车
     */
    void deleteBatchCart(Long userId, List<Long> productIds);


    /**
     * 获取购物车统计信息
     */
    CartSummaryVO getCartSummary(Long userId);

    /**
     * 获取购物车结算信息（用于结算页面）
     */
    CartSettlementVO getCartSettlement(Long userId, List<Long> productIds);
}