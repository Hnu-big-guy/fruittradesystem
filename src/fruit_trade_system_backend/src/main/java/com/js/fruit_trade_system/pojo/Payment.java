package com.js.fruit_trade_system.pojo;


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Payment {
    private Long id;
    private Long userId;                    // user_id
    private String paymentNo;                // payment_no
    private Integer payWay;                  // pay_way: 支付方式
    private BigDecimal amount;               // amount: 支付金额
    private Integer status;                  // status: 支付状态 '1'表示已支付
    private String thirdPartyTransactionNo;  // third_party_transaction_no: 第三方流水号
    private LocalDateTime paymentTime;       // payment_time: 支付时间
    private BigDecimal refundAmount;         // refund_amount: 退款金额
    private LocalDateTime refundTime;        // refund_time: 退款时间
    private String refundReason;             // refund_reason: 退款原因
    private LocalDateTime expireTime;        // expire_time: 过期时间
    private String notifyData;               // notify_data: 回调数据
    private LocalDateTime createdAt;         // created_at: 创建时间
    private LocalDateTime updatedAt;         // updated_at: 更新时间
}