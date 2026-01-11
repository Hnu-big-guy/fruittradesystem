package com.js.fruit_trade_system.agent.core;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReActThought {
    private String thought;
    private String action;
    private String actionInput;
    private String observation;
    private boolean isComplete;
    private boolean needsMoreSteps;
    private boolean needsConfirmation;
    private String confirmationMessage;
    private int currentStep;
    private int totalSteps;
    private List<StepInfo> plannedSteps;
    private int maxRetries;
    private int currentRetryCount;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ToolCall {
        private String toolName;
        private String toolInput;
        private String reasoning;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class StepInfo {
        private int stepNumber;
        private String description;
        private String toolName;
        private Map<String, Object> parameters;
        private String reasoning;
        private boolean isExecuted;
        private String result;
        private int retryCount;
    }
}
