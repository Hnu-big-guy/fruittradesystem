package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 购物车VO
 */
@Data
public class CartVO {

    /**
     * 购物车ID
     */
    private Long id;

    /**
     * 商品ID
     */
    private Long productId;

    /**
     * 商品名称
     */
    private String fruitName;

    /**
     * 商品图片
     */
    private String fruitImage;

    /**
     * 卖家ID
     */
    private Long sellerId;

    /**
     * 店铺名称
     */
    private String shopName;

    /**
     * 价格
     */
    private BigDecimal price;

    /**
     * 数量
     */
    private Integer quantity;

    /**
     * 小计（价格 * 数量）
     */
    private BigDecimal subtotal;

    /**
     * 是否选中：0-否，1-是
     */
    private Integer selected;

    /**
     * 库存
     */
    private Integer stock;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}