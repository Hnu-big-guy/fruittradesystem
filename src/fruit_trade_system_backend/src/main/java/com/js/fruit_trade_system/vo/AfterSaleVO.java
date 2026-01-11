package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 售后申请VO
 */
@Data
public class AfterSaleVO {

    /**
     * 售后ID
     */
    private Long id;

    /**
     * 售后单号
     */
    private String afterSaleNo;

    /**
     * 订单ID
     */
    private Long orderId;

    /**
     * 订单号
     */
    private String orderNo;

    /**
     * 订单商品ID
     */
    private Long orderItemId;

    /**
     * 买家ID
     */
    private Long customerId;

    /**
     * 卖家ID
     */
    private Long sellerId;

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
     * 申请退款数量
     */
    private Integer quantity;

    /**
     * 申请退款金额
     */
    private BigDecimal refundAmount;

    /**
     * 售后类型：1-仅退款，2-退货退款，3-部分退款
     */
    private Integer afterSaleType;

    /**
     * 售后类型文本
     */
    private String afterSaleTypeText;

    /**
     * 售后原因
     */
    private String reason;

    /**
     * 问题描述
     */
    private String description;

    /**
     * 凭证图片列表
     */
    private List<String> proofImageList;

    /**
     * 售后状态：1-待管理员审核，2-管理员审核通过待商家处理，3-商家同意，4-商家拒绝，5-管理员拒绝，6-已完成，7-已取消
     */
    private Integer status;

    /**
     * 状态文本
     */
    private String statusText;

    /**
     * 管理员审核备注
     */
    private String adminRemark;

    /**
     * 管理员审核时间
     */
    private LocalDateTime adminAuditTime;

    /**
     * 商家处理备注
     */
    private String sellerRemark;

    /**
     * 商家处理时间
     */
    private LocalDateTime sellerHandleTime;

    /**
     * 退款时间
     */
    private LocalDateTime refundTime;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;
}