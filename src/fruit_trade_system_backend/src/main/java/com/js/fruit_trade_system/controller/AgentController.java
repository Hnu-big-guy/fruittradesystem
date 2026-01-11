package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.agent.core.AgentResponse;
import com.js.fruit_trade_system.agent.FruitTradeAgent;
import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.AgentRequestDTO;
import com.js.fruit_trade_system.util.UserContext;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/agent")
public class AgentController {

    @Autowired
    private FruitTradeAgent fruitTradeAgent;

    @PostMapping("/process")
    public Result processRequest(@RequestBody AgentRequestDTO request) {
        try {
            Long userId = UserContext.getCurrentUserId();
            String sessionId = request.getSessionId();
            String userMessage = request.getMessage();

            log.info("智能体处理请求 - 用户ID: {}, 会话ID: {}, 消息: {}", userId, sessionId, userMessage);

            AgentResponse response = fruitTradeAgent.processUserRequest(sessionId, userId, userMessage);

            return Result.success(response);

        } catch (Exception e) {
            log.error("智能体处理请求失败", e);
            return Result.error("处理失败: " + e.getMessage());
        }
    }

    @PostMapping("/continue")
    public Result continueTask(@RequestBody AgentRequestDTO request) {
        try {
            Long userId = UserContext.getCurrentUserId();
            String sessionId = request.getSessionId();
            String userMessage = request.getMessage();

            log.info("智能体继续任务 - 用户ID: {}, 会话ID: {}, 消息: {}", userId, sessionId, userMessage);

            AgentResponse response = fruitTradeAgent.continueTask(sessionId, userId, userMessage);

            return Result.success(response);

        } catch (Exception e) {
            log.error("智能体继续任务失败", e);
            return Result.error("继续任务失败: " + e.getMessage());
        }
    }

    @GetMapping("/state/{sessionId}")
    public Result getState(@PathVariable String sessionId) {
        try {
            Long userId = UserContext.getCurrentUserId();

            log.info("获取智能体状态 - 用户ID: {}, 会话ID: {}", userId, sessionId);

            var state = fruitTradeAgent.getStateManager().getState(sessionId);

            if (state == null) {
                return Result.error("会话不存在");
            }

            return Result.success(state);

        } catch (Exception e) {
            log.error("获取智能体状态失败", e);
            return Result.error("获取状态失败: " + e.getMessage());
        }
    }

    @DeleteMapping("/state/{sessionId}")
    public Result clearState(@PathVariable String sessionId) {
        try {
            Long userId = UserContext.getCurrentUserId();

            log.info("清除智能体状态 - 用户ID: {}, 会话ID: {}", userId, sessionId);

            fruitTradeAgent.getStateManager().clearState(sessionId);

            return Result.success();

        } catch (Exception e) {
            log.error("清除智能体状态失败", e);
            return Result.error("清除状态失败: " + e.getMessage());
        }
    }

    @GetMapping("/health")
    public Result healthCheck() {
        try {
            log.info("智能体健康检查");
            return Result.success(Map.of(
                    "status", "healthy",
                    "timestamp", System.currentTimeMillis()
            ));
        } catch (Exception e) {
            log.error("健康检查失败", e);
            return Result.error("健康检查失败");
        }
    }
}
