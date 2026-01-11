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
public class ConfirmReceiptTool implements AgentTool {

    @Autowired
    private OrderService orderService;

    @Override
    public String getName() {
        return "confirmReceipt";
    }

    @Override
    public String getDescription() {
        return "确认收货";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            String orderNo = (String) parameters.get("orderNo");

            if (orderNo == null || orderNo.isEmpty()) {
                return StepResult.failure("PARAM_ERROR", "订单号不能为空");
            }

            orderService.confirmReceipt(userId, orderNo);

            log.info("确认收货成功 - 用户ID: {}, 订单号: {}", userId, orderNo);

            return StepResult.success("已确认收货，订单完成", Map.of("orderNo", orderNo));

        } catch (Exception e) {
            log.error("确认收货失败", e);
            return StepResult.failure("CONFIRM_RECEIPT_ERROR", "确认收货失败: " + e.getMessage());
        }
    }
}
