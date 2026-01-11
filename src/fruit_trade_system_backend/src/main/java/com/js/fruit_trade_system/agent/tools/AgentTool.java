package com.js.fruit_trade_system.agent.tools;

import com.js.fruit_trade_system.agent.core.AgentState;
import com.js.fruit_trade_system.agent.core.StepResult;

import java.util.Map;

public interface AgentTool {
    String getName();

    String getDescription();

    StepResult execute(Map<String, Object> parameters, Long userId, AgentState state);
}
