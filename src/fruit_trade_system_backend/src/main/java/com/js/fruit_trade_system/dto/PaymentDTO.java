package com.js.fruit_trade_system.dto;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import java.util.List;

@Data
public class PaymentDTO {

    @NotNull(message = "用户ID不能为空")
    private Long userId;

    /**
     * 订单号列表（支持多个订单合并支付）
     */
    @NotEmpty(message = "订单号不能为空")
    private List<String> orderNos;

    @NotNull(message = "支付方式不能为空")
    private Integer payWay;
}