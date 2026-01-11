package com.js.fruit_trade_system.agent.core;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.util.Map;

@Slf4j
@Component
public class SafetyValidator {

    private static final BigDecimal MAX_SINGLE_PAYMENT = new BigDecimal("10000");
    private static final BigDecimal MAX_DAILY_PAYMENT = new BigDecimal("50000");
    private static final int MAX_ORDER_COUNT_PER_DAY = 20;

    private String validationMessage;

    public boolean validate(TaskStep step, Long userId, AgentState state) {
        log.info("安全验证 - 步骤: {}, 用户ID: {}", step.getStepName(), userId);

        switch (step.getType()) {
            case PAYMENT:
                return validatePayment(step, userId, state);
            case CREATE_ORDER:
                return validateOrderCreation(step, userId, state);
            case DELETE:
                return validateDeleteOperation(step, userId, state);
            case UPDATE:
                return validateUpdateOperation(step, userId, state);
            default:
                return true;
        }
    }

    private boolean validatePayment(TaskStep step, Long userId, AgentState state) {
        Map<String, Object> params = step.getParameters();
        if (params == null) {
            validationMessage = "支付参数缺失";
            return false;
        }

        Object amountObj = params.get("amount");
        if (amountObj == null) {
            validationMessage = "支付金额缺失";
            return false;
        }

        BigDecimal amount;
        if (amountObj instanceof BigDecimal) {
            amount = (BigDecimal) amountObj;
        } else if (amountObj instanceof Number) {
            amount = new BigDecimal(amountObj.toString());
        } else {
            validationMessage = "支付金额格式错误";
            return false;
        }

        if (amount.compareTo(BigDecimal.ZERO) <= 0) {
            validationMessage = "支付金额必须大于0";
            return false;
        }

        if (amount.compareTo(MAX_SINGLE_PAYMENT) > 0) {
            validationMessage = String.format("单笔支付金额不能超过 %s 元", MAX_SINGLE_PAYMENT);
            return false;
        }

        BigDecimal dailyTotal = getDailyPaymentTotal(userId, state);
        if (dailyTotal.add(amount).compareTo(MAX_DAILY_PAYMENT) > 0) {
            validationMessage = String.format("今日累计支付金额不能超过 %s 元", MAX_DAILY_PAYMENT);
            return false;
        }

        return true;
    }

    private boolean validateOrderCreation(TaskStep step, Long userId, AgentState state) {
        int dailyOrderCount = getDailyOrderCount(userId, state);
        if (dailyOrderCount >= MAX_ORDER_COUNT_PER_DAY) {
            validationMessage = String.format("今日订单数量已达上限 %d 单", MAX_ORDER_COUNT_PER_DAY);
            return false;
        }

        return true;
    }

    private boolean validateDeleteOperation(TaskStep step, Long userId, AgentState state) {
        Map<String, Object> params = step.getParameters();
        if (params == null) {
            validationMessage = "删除参数缺失";
            return false;
        }

        if (!params.containsKey("id") && !params.containsKey("orderNo")) {
            validationMessage = "缺少删除目标标识";
            return false;
        }

        return true;
    }

    private boolean validateUpdateOperation(TaskStep step, Long userId, AgentState state) {
        Map<String, Object> params = step.getParameters();
        if (params == null) {
            validationMessage = "更新参数缺失";
            return false;
        }

        if (!params.containsKey("id")) {
            validationMessage = "缺少更新目标标识";
            return false;
        }

        return true;
    }

    private BigDecimal getDailyPaymentTotal(Long userId, AgentState state) {
        Object dailyTotal = state.getFromContext("dailyPaymentTotal");
        if (dailyTotal instanceof BigDecimal) {
            return (BigDecimal) dailyTotal;
        } else if (dailyTotal instanceof Number) {
            return new BigDecimal(dailyTotal.toString());
        }
        return BigDecimal.ZERO;
    }

    private int getDailyOrderCount(Long userId, AgentState state) {
        Object orderCount = state.getFromContext("dailyOrderCount");
        if (orderCount instanceof Integer) {
            return (Integer) orderCount;
        } else if (orderCount instanceof Number) {
            return ((Number) orderCount).intValue();
        }
        return 0;
    }

    public String getValidationMessage() {
        return validationMessage;
    }

    public void reset() {
        validationMessage = null;
    }
}
