package com.js.fruit_trade_system.vo;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 购物车统计信息VO
 */
@Data
public class CartSummaryVO {
    /**
     * 选中商品的总件数
     */
    private Integer totalQuantity;

    /**
     * 选中商品的总金额
     */
    private BigDecimal totalAmount;

    /**
     * 选中的商品数（不同商品种类数）
     */
    private Integer selectedCount;
}
