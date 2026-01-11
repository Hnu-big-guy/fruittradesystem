package com.js.fruit_trade_system.agent.tools.impl;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.service.OrderService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Map;

@Slf4j
@Component
public class CancelOrderTool implements AgentTool {

    @Autowired
    private OrderService orderService;

    @Override
    public String getName() {
        return "cancelOrder";
    }

    @Override
    public String getDescription() {
        return "取消订单";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            String orderNo = (String) parameters.get("orderNo");

            if (orderNo == null || orderNo.isEmpty()) {
                return StepResult.failure("PARAM_ERROR", "订单号不能为空");
            }

            orderService.cancelOrder(userId, orderNo, "用户取消");

            log.info("取消订单成功 - 用户ID: {}, 订单号: {}", userId, orderNo);

            return StepResult.success("订单已成功取消", Map.of("orderNo", orderNo));

        } catch (Exception e) {
            log.error("取消订单失败", e);
            return StepResult.failure("CANCEL_ORDER_ERROR", "取消订单失败: " + e.getMessage());
        }
    }
}
