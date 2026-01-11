package com.js.fruit_trade_system.agent.tools.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.service.OrderService;
import com.js.fruit_trade_system.vo.OrderVO;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ViewOrderTool implements AgentTool {

    @Autowired
    private OrderService orderService;

    @Override
    public String getName() {
        return "viewOrder";
    }

    @Override
    public String getDescription() {
        return "查看订单";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            Integer status = (Integer) parameters.get("status");

            List<OrderVO> orderList = orderService.getUserOrderList(userId, status);

            log.info("查看订单 - 用户ID: {}, 状态: {}, 订单数量: {}", userId, status, orderList.size());

            if (orderList.isEmpty()) {
                String statusText = getStatusText(status);
                return StepResult.success("没有" + statusText + "订单", orderList);
            }

            StringBuilder message = new StringBuilder();
            message.append("您的订单列表：\n\n");

            for (int i = 0; i < orderList.size(); i++) {
                OrderVO order = orderList.get(i);
                message.append(i + 1).append(". 订单号: ").append(order.getOrderNo())
                       .append("\n   状态: ").append(getStatusText(order.getOrderStatus()))
                       .append("\n   金额: ¥").append(order.getTotalAmount())
                       .append("\n   时间: ").append(order.getCreatedAt())
                       .append("\n");
            }

            return StepResult.success(message.toString(), orderList);

        } catch (Exception e) {
            log.error("查看订单失败", e);
            return StepResult.failure("VIEW_ORDER_ERROR", "查看订单失败: " + e.getMessage());
        }
    }

    private String getStatusText(Integer status) {
        if (status == null) return "全部";
        switch (status) {
            case 0: return "待支付";
            case 1: return "待发货";
            case 2: return "待收货";
            case 3: return "已完成";
            case 4: return "已取消";
            default: return "未知";
        }
    }
}
