package com.js.fruit_trade_system.agent.core;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TaskStep {
    private String stepId;
    private String stepName;
    private StepType type;
    private Map<String, Object> parameters;
    private boolean requiresConfirmation;
    private String confirmationMessage;
    private String toolName;
    private int order;

    public enum StepType {
        SEARCH,
        FILTER,
        ADD_TO_CART,
        CREATE_ORDER,
        PAYMENT,
        VIEW,
        DELETE,
        UPDATE,
        CONFIRMATION,
        AI_RESPONSE
    }
}
