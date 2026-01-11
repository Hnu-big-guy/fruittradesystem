package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.PaymentDTO;
import com.js.fruit_trade_system.vo.PaymentVO;
import org.springframework.stereotype.Service;

@Service
public interface PaymentService {
    /**
     * 创建支付
     */
    PaymentVO createPayment(PaymentDTO dto);

    /**
     * 查询支付状态
     */
    PaymentVO getPaymentStatus(String payNo);

    /**
     * 模拟支付回调（用于测试）
     */
    void mockPayCallback(String payNo);

    /**
     * 取消支付
     */
    void cancelPayment(String payNo);

    /**
     * 取消超时支付（供定时任务调用）
     * @param paymentNo 支付流水号
     */
    void cancelExpiredPayment(String paymentNo);
}