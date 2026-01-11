package com.js.fruit_trade_system.agent;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.core.AgentResponse;
import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.Intent;
import com.js.fruit_trade_system.agent.core.IntentAnalyzer;
import com.js.fruit_trade_system.agent.core.SafetyValidator;
import com.js.fruit_trade_system.agent.core.StepResult;
import com.js.fruit_trade_system.agent.core.TaskPlanner;
import com.js.fruit_trade_system.agent.core.TaskStep;
import com.js.fruit_trade_system.agent.core.ToolExecutor;
import com.js.fruit_trade_system.agent.state.AgentStateManager;
import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.dto.AiMessageDTO;
import com.js.fruit_trade_system.service.AIChatService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
@Lazy
public class FruitTradeAgent {

    @Autowired
    private IntentAnalyzer intentAnalyzer;

    @Autowired
    private TaskPlanner taskPlanner;

    @Autowired
    private ToolExecutor toolExecutor;

    @Autowired
    private AgentStateManager stateManager;

    @Autowired
    private SafetyValidator safetyValidator;

    @Autowired
    private AIChatService aiChatService;

    public AgentResponse processUserRequest(String sessionId, Long userId, String userMessage) {
        log.info("智能体处理请求 - 用户ID: {}, 会话ID: {}, 消息: {}", userId, sessionId, userMessage);

        try {
            AgentState state = stateManager.getOrCreateState(sessionId, userId);

            Intent intent = intentAnalyzer.analyze(userMessage, state);

            List<TaskStep> taskSteps = taskPlanner.plan(intent, state);

            AgentResponse response = new AgentResponse();
            response.setSessionId(sessionId);
            response.setUserId(userId);
            response.setSteps(new ArrayList<>());

            for (TaskStep step : taskSteps) {
                log.info("执行任务步骤: {}", step.getStepName());

                if (step.isRequiresConfirmation()) {
                    response.addStep(step);
                    response.setRequiresConfirmation(true);
                    response.setPendingStep(step);
                    response.setMessage(step.getConfirmationMessage());
                    stateManager.updateState(sessionId, step);
                    return response;
                }

                StepResult stepResult = executeStep(step, userId, state);
                response.addStep(step);
                response.addStepResult(step, stepResult);

                if (stepResult.getMetadata() != null) {
                    for (Map.Entry<String, Object> entry : stepResult.getMetadata().entrySet()) {
                        response.addMetadata(entry.getKey(), entry.getValue());
                    }
                }

                if (!stepResult.isSuccess()) {
                    response.setSuccess(false);
                    response.setMessage(stepResult.getMessage());
                    return response;
                }

                stateManager.updateState(sessionId, step, stepResult);
            }

            String aiResponse = generateAIResponse(userMessage, response, state);
            response.setMessage(aiResponse);
            response.setSuccess(true);

            return response;

        } catch (Exception e) {
            log.error("智能体处理失败", e);
            AgentResponse errorResponse = new AgentResponse();
            errorResponse.setSuccess(false);
            errorResponse.setMessage("智能体处理失败: " + e.getMessage());
            return errorResponse;
        }
    }

    public AgentResponse continueTask(String sessionId, Long userId, String userMessage) {
        log.info("智能体继续任务 - 用户ID: {}, 会话ID: {}, 消息: {}", userId, sessionId, userMessage);

        AgentState state = stateManager.getState(sessionId);
        if (state == null) {
            AgentResponse response = new AgentResponse();
            response.setSuccess(false);
            response.setMessage("会话不存在");
            return response;
        }

        boolean confirmed = userMessage.toLowerCase().contains("是") || 
                          userMessage.toLowerCase().contains("yes") || 
                          userMessage.toLowerCase().contains("确认") ||
                          userMessage.toLowerCase().contains("好的");

        return confirmAction(sessionId, userId, confirmed);
    }

    public AgentStateManager getStateManager() {
        return stateManager;
    }

    public AgentResponse confirmAction(String sessionId, Long userId, boolean confirmed) {
        log.info("用户确认 - 会话ID: {}, 确认: {}", sessionId, confirmed);

        AgentState state = stateManager.getState(sessionId);
        if (state == null || state.getPendingStep() == null) {
            AgentResponse response = new AgentResponse();
            response.setSuccess(false);
            response.setMessage("没有待确认的操作");
            return response;
        }

        AgentResponse response = new AgentResponse();
        response.setSessionId(sessionId);
        response.setUserId(userId);

        if (confirmed) {
            TaskStep pendingStep = state.getPendingStep();
            StepResult stepResult = executeStep(pendingStep, userId, state);
            response.addStep(pendingStep);
            response.addStepResult(pendingStep, stepResult);

            if (stepResult.isSuccess()) {
                stateManager.clearPendingStep(sessionId);
                stateManager.updateState(sessionId, pendingStep, stepResult);
                response.setSuccess(true);
                response.setMessage(stepResult.getMessage());
            } else {
                response.setSuccess(false);
                response.setMessage(stepResult.getMessage());
            }
        } else {
            stateManager.clearPendingStep(sessionId);
            response.setSuccess(true);
            response.setMessage("操作已取消");
        }

        return response;
    }

    private StepResult executeStep(TaskStep step, Long userId, AgentState state) {
        if (!safetyValidator.validate(step, userId, state)) {
            return StepResult.failure("安全验证失败: " + safetyValidator.getValidationMessage());
        }

        return toolExecutor.execute(step, userId, state);
    }

    private String generateAIResponse(String userMessage, AgentResponse agentResponse, AgentState state) {
        StringBuilder context = new StringBuilder();
        context.append("用户请求: ").append(userMessage).append("\n\n");

        if (!agentResponse.getStepResults().isEmpty()) {
            context.append("执行结果:\n");
            for (Map.Entry<TaskStep, StepResult> entry : agentResponse.getStepResults().entrySet()) {
                context.append("- ").append(entry.getKey().getStepName())
                       .append(": ").append(entry.getValue().getMessage()).append("\n");
            }
        }

        List<AiMessageDTO> history = new ArrayList<>();
        AiMessageDTO userMsg = new AiMessageDTO();
        userMsg.setContent(context.toString());
        userMsg.setMessageType(1);
        history.add(userMsg);

        AiConversationDTO dto = new AiConversationDTO();
        dto.setUserId(state.getUserId());
        dto.setSessionId(state.getSessionId());
        dto.setMessage("请基于以上信息生成友好的回复");
        dto.setHistory(history);

        AiConversationDTO aiResponse = aiChatService.chat(dto);
        return aiResponse != null ? aiResponse.getResponseMessage() : "处理完成";
    }
}
