package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 订单商品明细实体类
 */
@Data
public class OrderItem {

    /**
     * 订单商品ID
     */
    private Long id;

    /**
     * 订单ID
     */
    private Long orderId;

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
     * 售后状态：0-无售后，1-申请中，2-处理中，3-已完成
     */
    private Integer afterSaleStatus;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;
}
