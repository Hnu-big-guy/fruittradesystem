package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;

/**
 * 订单商品VO
 */
@Data
public class OrderItemVO {

    /**
     * 订单商品ID
     */
    private Long id;

    /**
     * 商品ID
     */
    private Long productId;

    /**
     * 商品名称
     */
    private String productName;

    /**
     * 商品图片
     */
    private String productImage;

    /**
     * 购买价格
     */
    private BigDecimal price;

    /**
     * 购买数量
     */
    private Integer quantity;

    /**
     * 小计金额
     */
    private BigDecimal subtotal;

    /**
     * 评价状态：0-未评价，1-已评价
     */
    private Integer reviewStatus;

    /**
     * 售后状态：0-无售后，1-售后申请中，2-售后处理中，3-售后已完成
     */
    private Integer afterSaleStatus;

    /**
     * 售后状态文本
     */
    private String afterSaleStatusText;

    /**
     * 是否可以申请售后
     */
    private Boolean canApplyAfterSale;
}