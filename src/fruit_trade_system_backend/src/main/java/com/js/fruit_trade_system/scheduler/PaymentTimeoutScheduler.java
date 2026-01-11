package com.js.fruit_trade_system.scheduler;

import com.js.fruit_trade_system.mapper.PaymentMapper;
import com.js.fruit_trade_system.pojo.Payment;
import com.js.fruit_trade_system.service.PaymentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.util.Set;

@Slf4j
@Component
public class PaymentTimeoutScheduler {

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private PaymentMapper paymentMapper;

    @Autowired
    private PaymentService paymentService;

    private static final String PAYMENT_DELAY_KEY = "payment:delay:queue";

    /**
     * 每 10 秒检查一次延迟队列
     */
    @Scheduled(fixedRate = 10000)
    public void processExpiredPayments() {
        long now = System.currentTimeMillis();

        // 获取所有已过期的支付流水号
        Set<String> expiredPaymentNos = redisTemplate.opsForZSet()
                .rangeByScore(PAYMENT_DELAY_KEY, 0, now);

        if (expiredPaymentNos == null || expiredPaymentNos.isEmpty()) {
            return;
        }

        for (String paymentNo : expiredPaymentNos) {
            try {
                Payment payment = paymentMapper.selectByPaymentNo(paymentNo);

                // 支付存在且仍为待支付状态才取消
                if (payment != null && payment.getStatus() == 0) {
                    paymentService.cancelExpiredPayment(paymentNo);
                }

                // 从队列移除
                redisTemplate.opsForZSet().remove(PAYMENT_DELAY_KEY, paymentNo);

            } catch (Exception e) {
                log.error("取消超时支付失败: paymentNo={}", paymentNo, e);
            }
        }

        log.info("本次处理 {} 个超时支付", expiredPaymentNos.size());
    }
}