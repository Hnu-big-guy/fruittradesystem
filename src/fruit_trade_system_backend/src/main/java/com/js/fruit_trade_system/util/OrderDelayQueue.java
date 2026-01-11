package com.js.fruit_trade_system.util;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;
import java.time.LocalDateTime;
import java.time.ZoneId;

@Component
@Slf4j
public class OrderDelayQueue {

    @Autowired
    private StringRedisTemplate redisTemplate;

    private static final String ORDER_DELAY_KEY = "order:delay:queue";

    /**
     * 创建订单时，加入延迟队列
     * score 为过期时间戳
     */
    public void addOrderToDelayQueue(String orderNo, LocalDateTime expireTime) {
        long expireTimestamp = expireTime.atZone(ZoneId.systemDefault()).toInstant().toEpochMilli();
        redisTemplate.opsForZSet().add(ORDER_DELAY_KEY, orderNo, expireTimestamp);
        log.info("订单{}加入延迟队列，过期时间：{}", orderNo, expireTime);
    }

    /**
     * 支付成功后，从队列移除
     */
    public void removeOrderFromDelayQueue(String orderNo) {
        redisTemplate.opsForZSet().remove(ORDER_DELAY_KEY, orderNo);
        log.info("订单{}已支付，从延迟队列移除", orderNo);
    }

    /**
     * 取消订单后，从队列移除
     */
    public void removeOrder(String orderNo) {
        redisTemplate.opsForZSet().remove(ORDER_DELAY_KEY, orderNo);
    }
}