package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

@Data
public class CommentDTO {

    /**
     * 评论ID
     */
    private Long id;

    /**
     * 订单号
     */
    @NotBlank(message = "订单号不能为空")
    private String orderNo;

    /**
     * 买家ID
     */
    @NotNull(message = "买家ID不能为空")
    private Long customerId;

    /**
     * 卖家ID
     */
    @NotNull(message = "卖家ID不能为空")
    private Long sellerId;

    /**
     * 商品ID
     */
    @NotNull(message = "商品ID不能为空")
    private Long fruitId;

    /**
     * 评论
     */
    private String comment;


}
