package com.js.fruit_trade_system.agent.core;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AgentState {
    private String sessionId;
    private Long userId;
    private Intent currentIntent;
    private TaskStep currentStep;
    private TaskStep pendingStep;
    private Map<String, Object> context;
    private LocalDateTime lastActivityTime;
    private int stepIndex;
    private boolean awaitingConfirmation;
    private ReActThought thought;

    public void addToContext(String key, Object value) {
        if (this.context == null) {
            this.context = new HashMap<>();
        }
        this.context.put(key, value);
    }

    public Object getFromContext(String key) {
        if (this.context == null) {
            return null;
        }
        return this.context.get(key);
    }

    public <T> T getFromContext(String key, Class<T> type) {
        Object value = getFromContext(key);
        if (value != null && type.isInstance(value)) {
            return type.cast(value);
        }
        return null;
    }

    public void saveThought(ReActThought thought) {
        this.thought = thought;
    }

    public ReActThought getThought() {
        return this.thought;
    }
}
