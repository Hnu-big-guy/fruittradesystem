package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 订单VO
 */
@Data
public class OrderVO {

    /**
     * 订单ID
     */
    private Long id;

    /**
     * 订单号
     */
    private String orderNo;

    /**
     * 卖家ID
     */
    private Long sellerId;

    /**
     * 买家ID
     */
    private Long customerId;


    /**
     * 店铺名称
     */
    private String sellerName;

    /**
     * 订单总金额
     */
    private BigDecimal totalAmount;

    /**
     * 实际支付金额
     */
    private BigDecimal payAmount;

    /**
     * 优惠金额
     */
    private BigDecimal discountAmount;

    /**
     * 运费
     */
    private BigDecimal shippingFee;

    /**
     * 收货人姓名
     */
    private String receiverName;

    /**
     * 收货人手机号
     */
    private String receiverPhone;

    /**
     * 收货地址
     */
    private String receiverAddress;

    /**
     * 买家留言
     */
    private String buyerMessage;

    /**
     * 订单状态：1-待付款，2-待发货，3-待收货，4-待评价，5-已完成，6-已取消，7-售后中
     */
    private Integer orderStatus;

    /**
     * 订单状态文本
     */
    private String orderStatusText;

    /**
     * 支付状态：0-未支付，1-已支付
     */
    private Integer payStatus;

    /**
     * 支付方式：1-支付宝，2-微信，3-银行卡
     */
    private Integer payWay;

    /**
     * 支付时间
     */
    private LocalDateTime payTime;

    /**
     * 快递公司
     */
    private String deliveryCompany;

    /**
     * 快递单号
     */
    private String deliveryNo;

    /**
     * 订单商品列表
     */
    private List<OrderItemVO> items;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 过期时间
     */
    private LocalDateTime expireTime;
    /**
     * 剩余秒数
     */
    private Long remainingSeconds;

    /**
     * 是否可支付
     */
    private Boolean canPay;
}