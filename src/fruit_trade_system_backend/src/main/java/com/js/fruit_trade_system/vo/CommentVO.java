package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class CommentVO {

    /**
     * 评论ID
     */
    private Long id;

    /**
     * 订单号
     */
    private String orderNo;

    /**
     * 买家ID
     */
    private Long customerId;

    /**
     * 卖家ID
     */
    private Long sellerId;

    /**
     * 水果商品ID
     */
    private Long fruitId;

    /**
     * 评论
     */
    private String comment;

    /**
     * 评论时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;
}
