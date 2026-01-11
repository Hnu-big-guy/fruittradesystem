package com.js.fruit_trade_system.agent.core;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentResponse {
    private String sessionId;
    private Long userId;
    private boolean success;
    private String message;
    private List<TaskStep> steps;
    private Map<TaskStep, StepResult> stepResults;
    private boolean requiresConfirmation;
    private TaskStep pendingStep;
    private Intent intent;
    private Map<String, Object> metadata;

    public void addStep(TaskStep step) {
        if (this.steps == null) {
            this.steps = new ArrayList<>();
        }
        this.steps.add(step);
    }

    public void addStepResult(TaskStep step, StepResult result) {
        if (this.stepResults == null) {
            this.stepResults = new HashMap<>();
        }
        this.stepResults.put(step, result);
    }

    public void addMetadata(String key, Object value) {
        if (this.metadata == null) {
            this.metadata = new HashMap<>();
        }
        this.metadata.put(key, value);
    }
}
