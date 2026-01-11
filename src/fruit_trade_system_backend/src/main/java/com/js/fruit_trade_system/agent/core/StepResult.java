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
public class StepResult {
    private boolean success;
    private String message;
    private Object data;
    private String errorCode;
    private Map<String, Object> metadata;

    public static StepResult success(String message) {
        return StepResult.builder()
                .success(true)
                .message(message)
                .build();
    }

    public static StepResult success(String message, Object data) {
        return StepResult.builder()
                .success(true)
                .message(message)
                .data(data)
                .build();
    }

    public static StepResult success(String message, Object data, Map<String, Object> metadata) {
        return StepResult.builder()
                .success(true)
                .message(message)
                .data(data)
                .metadata(metadata)
                .build();
    }

    public static StepResult failure(String errorMessage) {
        return StepResult.builder()
                .success(false)
                .message(errorMessage)
                .build();
    }

    public static StepResult failure(String errorCode, String errorMessage) {
        return StepResult.builder()
                .success(false)
                .errorCode(errorCode)
                .message(errorMessage)
                .build();
    }
}
