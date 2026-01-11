package com.js.fruit_trade_system.agent.tools.impl;

import java.util.Arrays;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.tools.AgentTool;
import com.js.fruit_trade_system.dto.PaymentDTO;
import com.js.fruit_trade_system.service.PaymentService;
import com.js.fruit_trade_system.vo.PaymentVO;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class PaymentTool implements AgentTool {

    @Autowired
    private PaymentService paymentService;

    @Override
    public String getName() {
        return "payment";
    }

    @Override
    public String getDescription() {
        return "支付订单";
    }

    @Override
    public StepResult execute(Map<String, Object> parameters, Long userId, AgentState state) {
        try {
            String orderNo = (String) parameters.get("orderNo");

            if (orderNo == null || orderNo.isEmpty()) {
                return StepResult.failure("PARAM_ERROR", "订单号不能为空");
            }

            Integer payWay = getIntParameter(parameters, "payWay", 1);

            log.info("支付订单 - 用户ID: {}, 订单号: {}, 支付方式: {}", userId, orderNo, payWay);

            PaymentDTO dto = new PaymentDTO();
            dto.setUserId(userId);
            dto.setOrderNos(Arrays.asList(orderNo));
            dto.setPayWay(payWay);

            PaymentVO paymentVO = paymentService.createPayment(dto);

            log.info("支付创建成功 - 支付流水号: {}, 订单号: {}", paymentVO.getPaymentNo(), orderNo);

            StringBuilder message = new StringBuilder();
            message.append("支付创建成功！\n");
            message.append("支付流水号: ").append(paymentVO.getPaymentNo()).append("\n");
            message.append("订单号: ").append(orderNo).append("\n");
            message.append("支付金额: ¥").append(paymentVO.getAmount()).append("\n");
            message.append("请完成支付");

            Map<String, Object> data = Map.of(
                    "payNo", paymentVO.getPaymentNo(),
                    "orderNo", orderNo,
                    "amount", paymentVO.getAmount(),
                    "status", paymentVO.getStatus()
            );

            return StepResult.success(message.toString(), data);

        } catch (Exception e) {
            log.error("支付失败", e);
            return StepResult.failure("PAYMENT_ERROR", "支付失败: " + e.getMessage());
        }
    }

    private Integer getIntParameter(Map<String, Object> parameters, String key, int defaultValue) {
        Object value = parameters.get(key);
        if (value == null) {
            return defaultValue;
        }
        if (value instanceof Integer) {
            return (Integer) value;
        }
        if (value instanceof Long) {
            return ((Long) value).intValue();
        }
        if (value instanceof String) {
            try {
                return Integer.parseInt((String) value);
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return defaultValue;
    }
}
