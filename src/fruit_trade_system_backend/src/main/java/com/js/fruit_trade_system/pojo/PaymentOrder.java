package com.js.fruit_trade_system.pojo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 支付-订单关联实体
 */
@Data
public class PaymentOrder {
    private Long id;
    private Long paymentId;
    private Long orderId;
    private String orderNo;
    private BigDecimal amount;
    private LocalDateTime createdAt;
}
