package com.js.fruit_trade_system.vo;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Data
public class PaymentVO {
    private String paymentNo;           // 支付流水号
    private List<String> orderNos;      // 改为订单号列表
    private Integer payWay;             // 支付方式
    private String payWayText;          // 支付方式文本
    private BigDecimal amount;          // 支付金额
    private String qrCode;              // 支付二维码（base64）
    private String payUrl;              // 支付链接
    private Integer status;             // 支付状态
    private LocalDateTime paymentTime;  // 支付时间
    private LocalDateTime expireTime;   // 过期时间
    private Long remainingSeconds;     // 剩余秒数
    private Boolean expired;           // 是否过期
}
