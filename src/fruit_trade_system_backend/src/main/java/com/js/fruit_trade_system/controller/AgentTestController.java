package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.agent.FruitTradeAgent;
import com.js.fruit_trade_system.agent.core.AgentResponse;
import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.service.AIChatService;
import com.js.fruit_trade_system.util.UserContext;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/api/test")
public class AgentTestController {

    @Autowired
    private FruitTradeAgent fruitTradeAgent;

    @Autowired
    private AIChatService aiChatService;

    @Value("${agent.enabled:true}")
    private boolean agentEnabled;

    @PostMapping("/agent")
    public Map<String, Object> testAgent(@RequestBody Map<String, String> request) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String userMessage = request.get("message");
            String sessionId = request.getOrDefault("sessionId", "test_session_" + System.currentTimeMillis());
            Long userId = Long.valueOf(request.getOrDefault("userId", "1"));
            
            log.info("测试Agent - 用户ID: {}, 会话ID: {}, 消息: {}", userId, sessionId, userMessage);
            
            AgentResponse agentResponse = fruitTradeAgent.processUserRequest(sessionId, userId, userMessage);
            
            result.put("success", true);
            result.put("agentEnabled", agentEnabled);
            result.put("intent", agentResponse.getIntent().getType().toString());
            result.put("confidence", agentResponse.getIntent().getConfidence());
            result.put("message", agentResponse.getMessage());
            result.put("requiresConfirmation", agentResponse.isRequiresConfirmation());
            result.put("steps", agentResponse.getSteps());
            result.put("stepResults", agentResponse.getStepResults());
            
        } catch (Exception e) {
            log.error("Agent测试失败", e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        
        return result;
    }

    @PostMapping("/aichat")
    public Map<String, Object> testAIChat(@RequestBody Map<String, String> request) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String userMessage = request.get("message");
            String sessionId = request.getOrDefault("sessionId", "test_session_" + System.currentTimeMillis());
            
            log.info("测试AICHAT - 会话ID: {}, 消息: {}", sessionId, userMessage);
            
            AiConversationDTO conversationDTO = new AiConversationDTO();
            conversationDTO.setSessionId(sessionId);
            conversationDTO.setMessage(userMessage);
            
            AiConversationDTO response = aiChatService.chat(conversationDTO);
            
            result.put("success", response.isSuccess());
            result.put("sessionId", response.getSessionId());
            result.put("message", response.getResponseMessage());
            result.put("agentEnabled", agentEnabled);
            
        } catch (Exception e) {
            log.error("AICHAT测试失败", e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        
        return result;
    }

    @GetMapping("/config")
    public Map<String, Object> getConfig() {
        Map<String, Object> config = new HashMap<>();
        config.put("agentEnabled", agentEnabled);
        config.put("description", "Agent集成测试接口");
        return config;
    }

    @PostMapping("/compare")
    public Map<String, Object> compareAgentAndAI(@RequestBody Map<String, String> request) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            String userMessage = request.get("message");
            String sessionId = request.getOrDefault("sessionId", "test_session_" + System.currentTimeMillis());
            Long userId = Long.valueOf(request.getOrDefault("userId", "1"));
            
            log.info("对比测试 - 消息: {}", userMessage);
            
            long agentStartTime = System.currentTimeMillis();
            AgentResponse agentResponse = fruitTradeAgent.processUserRequest(sessionId, userId, userMessage);
            long agentEndTime = System.currentTimeMillis();
            
            long aiStartTime = System.currentTimeMillis();
            AiConversationDTO conversationDTO = new AiConversationDTO();
            conversationDTO.setSessionId(sessionId + "_ai");
            conversationDTO.setMessage(userMessage);
            AiConversationDTO aiResponse = aiChatService.chat(conversationDTO);
            long aiEndTime = System.currentTimeMillis();
            
            result.put("success", true);
            result.put("userMessage", userMessage);
            
            Map<String, Object> agentResult = new HashMap<>();
            agentResult.put("response", agentResponse.getMessage());
            agentResult.put("intent", agentResponse.getIntent().getType().toString());
            agentResult.put("confidence", agentResponse.getIntent().getConfidence());
            agentResult.put("responseTime", agentEndTime - agentStartTime);
            agentResult.put("requiresConfirmation", agentResponse.isRequiresConfirmation());
            
            Map<String, Object> aiResult = new HashMap<>();
            aiResult.put("response", aiResponse.getResponseMessage());
            aiResult.put("responseTime", aiEndTime - aiStartTime);
            
            result.put("agent", agentResult);
            result.put("ai", aiResult);
            result.put("recommendation", 
                agentResponse.getIntent().getConfidence() > 0.6 ? "Agent" : "AI");
            
        } catch (Exception e) {
            log.error("对比测试失败", e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        
        return result;
    }
}
