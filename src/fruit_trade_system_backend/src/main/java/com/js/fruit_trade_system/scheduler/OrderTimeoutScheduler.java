package com.js.fruit_trade_system.scheduler;

import com.js.fruit_trade_system.mapper.*;
import com.js.fruit_trade_system.pojo.*;
import com.js.fruit_trade_system.service.CouponService;
import com.js.fruit_trade_system.service.OrderService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import java.util.Set;

import static com.js.fruit_trade_system.util.RedisConstants.ORDER_DELAY_KEY;

@Slf4j
@Component
public class OrderTimeoutScheduler {

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Autowired
    private OrderService orderService;

    @Autowired
    private OrderMapper orderMapper;

    /**
     * 每 10 秒检查一次延迟队列
     */
    @Scheduled(fixedRate = 10000)
    public void processExpiredOrders() {
        long now = System.currentTimeMillis();

        // 获取所有已过期的订单号（score <= 当前时间戳）
        Set<String> expiredOrderNos = redisTemplate.opsForZSet()
                .rangeByScore(ORDER_DELAY_KEY, 0, now);

        if (expiredOrderNos == null || expiredOrderNos.isEmpty()) {
            return;
        }

        for (String orderNo : expiredOrderNos) {
            try {
                Order order = orderMapper.selectByOrderNo(orderNo);

                // 订单存在且仍为待付款状态才取消
                if (order != null && order.getOrderStatus() == 1) {
                    orderService.cancelExpiredOrder(order);
                }

                // 从队列移除
                redisTemplate.opsForZSet().remove(ORDER_DELAY_KEY, orderNo);

            } catch (Exception e) {
                log.error("取消超时订单失败: orderNo={}", orderNo, e);
            }
        }

        if (!expiredOrderNos.isEmpty()) {
            log.info("本次处理 {} 个超时订单", expiredOrderNos.size());
        }
    }
}