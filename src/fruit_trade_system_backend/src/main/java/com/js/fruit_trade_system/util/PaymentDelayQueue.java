package com.js.fruit_trade_system.util;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.time.ZoneId;

import static com.js.fruit_trade_system.util.RedisConstants.PAYMENT_DELAY_KEY;

/**
 * 支付延迟队列
 */
@Slf4j
@Component
public class PaymentDelayQueue {

    @Autowired
    private StringRedisTemplate redisTemplate;

    /**
     * 创建支付时，加入延迟队列
     *
     * @param paymentNo  支付流水号
     * @param expireTime 过期时间
     */
    public void addPaymentToDelayQueue(String paymentNo, LocalDateTime expireTime) {
        long expireTimestamp = expireTime.atZone(ZoneId.systemDefault()).toInstant().toEpochMilli();
        redisTemplate.opsForZSet().add(PAYMENT_DELAY_KEY, paymentNo, expireTimestamp);
        log.info("支付{}加入延迟队列，过期时间：{}", paymentNo, expireTime);
    }

    /**
     * 支付成功后，从队列移除
     *
     * @param paymentNo 支付流水号
     */
    public void removePaymentFromDelayQueue(String paymentNo) {
        Long removed = redisTemplate.opsForZSet().remove(PAYMENT_DELAY_KEY, paymentNo);
        if (removed != null && removed > 0) {
            log.info("支付{}已完成，从延迟队列移除", paymentNo);
        }
    }

    /**
     * 取消支付后，从队列移除
     *
     * @param paymentNo 支付流水号
     */
    public void removePayment(String paymentNo) {
        Long removed = redisTemplate.opsForZSet().remove(PAYMENT_DELAY_KEY, paymentNo);
        if (removed != null && removed > 0) {
            log.info("支付{}已取消，从延迟队列移除", paymentNo);
        }
    }
}
