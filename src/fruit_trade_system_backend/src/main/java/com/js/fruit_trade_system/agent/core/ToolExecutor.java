package com.js.fruit_trade_system.agent.core;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.js.fruit_trade_system.agent.tools.AgentTool;

import jakarta.annotation.PostConstruct;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class ToolExecutor {

    @Autowired
    private List<AgentTool> tools;

    private final Map<String, AgentTool> toolRegistry = new HashMap<>();

    @PostConstruct
    public void init() {
        if (tools != null) {
            for (AgentTool tool : tools) {
                toolRegistry.put(tool.getName(), tool);
                log.info("注册工具: {} - {}", tool.getName(), tool.getDescription());
            }
        }
    }

    public StepResult execute(TaskStep step, Long userId, AgentState state) {
        String toolName = step.getToolName();
        log.info("执行工具: {}, 参数: {}", toolName, step.getParameters());

        AgentTool tool = toolRegistry.get(toolName);
        if (tool == null) {
            log.error("工具未找到: {}", toolName);
            return StepResult.failure("TOOL_NOT_FOUND", "工具未找到: " + toolName);
        }

        try {
            StepResult result = tool.execute(step.getParameters(), userId, state);
            log.info("工具执行结果: {}", result.isSuccess());
            return result;
        } catch (Exception e) {
            log.error("工具执行失败", e);
            return StepResult.failure("TOOL_EXECUTION_ERROR", "工具执行失败: " + e.getMessage());
        }
    }

    public boolean hasTool(String toolName) {
        return toolRegistry.containsKey(toolName);
    }

    public AgentTool getTool(String toolName) {
        return toolRegistry.get(toolName);
    }
}
