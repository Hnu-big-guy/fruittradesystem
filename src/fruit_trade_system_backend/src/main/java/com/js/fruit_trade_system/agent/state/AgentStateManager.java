package com.js.fruit_trade_system.agent.state;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.Intent;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.core.TaskStep;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Component
public class AgentStateManager {

    private final Map<String, AgentState> stateStore = new ConcurrentHashMap<>();

    private static final long STATE_TIMEOUT_MINUTES = 30;

    public AgentState getOrCreateState(String sessionId, Long userId) {
        AgentState state = stateStore.get(sessionId);
        if (state == null) {
            state = AgentState.builder()
                    .sessionId(sessionId)
                    .userId(userId)
                    .context(new ConcurrentHashMap<>())
                    .lastActivityTime(LocalDateTime.now())
                    .stepIndex(0)
                    .awaitingConfirmation(false)
                    .build();
            stateStore.put(sessionId, state);
            log.info("创建新状态 - 会话ID: {}, 用户ID: {}", sessionId, userId);
        } else {
            updateActivityTime(sessionId);
        }
        return state;
    }

    public AgentState getState(String sessionId) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            updateActivityTime(sessionId);
        }
        return state;
    }

    public void updateState(String sessionId, TaskStep step) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setCurrentStep(step);
            state.setStepIndex(state.getStepIndex() + 1);
            state.setLastActivityTime(LocalDateTime.now());
            log.info("更新状态 - 会话ID: {}, 当前步骤: {}", sessionId, step.getStepName());
        }
    }

    public void updateState(String sessionId, TaskStep step, StepResult result) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setCurrentStep(step);
            state.setStepIndex(state.getStepIndex() + 1);
            state.setLastActivityTime(LocalDateTime.now());

            if (result.getData() != null) {
                state.addToContext("lastResult", result.getData());
            }

            if (step.getType() == TaskStep.StepType.SEARCH && result.getData() != null) {
                state.addToContext("lastSearchResult", result.getData());
            }

            log.info("更新状态 - 会话ID: {}, 步骤: {}, 结果: {}", sessionId, step.getStepName(), result.isSuccess());
        }
    }

    public void setPendingStep(String sessionId, TaskStep step) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setPendingStep(step);
            state.setAwaitingConfirmation(true);
            state.setLastActivityTime(LocalDateTime.now());
            log.info("设置待确认步骤 - 会话ID: {}, 步骤: {}", sessionId, step.getStepName());
        }
    }

    public void clearPendingStep(String sessionId) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setPendingStep(null);
            state.setAwaitingConfirmation(false);
            state.setLastActivityTime(LocalDateTime.now());
            log.info("清除待确认步骤 - 会话ID: {}", sessionId);
        }
    }

    public void updateIntent(String sessionId, Intent intent) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setCurrentIntent(intent);
            state.setLastActivityTime(LocalDateTime.now());
            log.info("更新意图 - 会话ID: {}, 意图类型: {}", sessionId, intent.getType());
        }
    }

    public void updateActivityTime(String sessionId) {
        AgentState state = stateStore.get(sessionId);
        if (state != null) {
            state.setLastActivityTime(LocalDateTime.now());
        }
    }

    public void clearState(String sessionId) {
        AgentState removed = stateStore.remove(sessionId);
        if (removed != null) {
            log.info("清除状态 - 会话ID: {}", sessionId);
        }
    }

    public void cleanupExpiredStates() {
        LocalDateTime cutoff = LocalDateTime.now().minusMinutes(STATE_TIMEOUT_MINUTES);
        stateStore.entrySet().removeIf(entry -> {
            if (entry.getValue().getLastActivityTime().isBefore(cutoff)) {
                log.info("清理过期状态 - 会话ID: {}", entry.getKey());
                return true;
            }
            return false;
        });
    }

    public int getActiveSessionCount() {
        return stateStore.size();
    }

    public boolean hasActiveSession(String sessionId) {
        return stateStore.containsKey(sessionId);
    }
}
