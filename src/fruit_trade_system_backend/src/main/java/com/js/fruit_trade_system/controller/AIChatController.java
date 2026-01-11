package com.js.fruit_trade_system.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.dto.AiMessageDTO;
import com.js.fruit_trade_system.service.AIChatService;
import com.js.fruit_trade_system.util.UserContext;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/ai")
public class AIChatController {

  @Autowired
  private AIChatService aiChatService;

  @PostMapping("/chat")
  public Result chat(@RequestBody AiConversationDTO conversationDTO) {
    log.info("AI chat request: {}", conversationDTO.getMessage());
    AiConversationDTO response = aiChatService.chat(conversationDTO);
    if (response != null) {
      return Result.success(response);
    } else {
      return Result.error("聊天处理失败");
    }
  }

  @GetMapping("/conversations")
  public Result getUserConversations() {
    try {
      Long userId = UserContext.getCurrentUserId();
      List<AiConversationDTO> conversations = aiChatService.getUserConversations(userId);
      return Result.success(conversations);
    } catch (Exception e) {
      log.error("获取用户对话列表失败: {}", e.getMessage());
      return Result.error("获取对话列表失败");
    }
  }

  @GetMapping("/conversations/{sessionId}/messages")
  public Result getConversationMessages(@PathVariable String sessionId) {
    try {
      List<AiMessageDTO> messages = aiChatService.getConversationMessages(sessionId);
      return Result.success(messages);
    } catch (Exception e) {
      log.error("获取对话消息失败: {}", e.getMessage());
      return Result.error("获取消息失败");
    }
  }

  @DeleteMapping("/conversations/{sessionId}")
  public Result deleteConversation(@PathVariable String sessionId) {
    try {
      boolean success = aiChatService.deleteConversation(sessionId);
      if (success) {
        return Result.success();
      } else {
        return Result.error("对话删除失败");
      }
    } catch (Exception e) {
      log.error("删除对话失败: {}", e.getMessage());
      return Result.error("删除对话失败");
    }
  }

  // 原有的其他测试接口保持不变
  @GetMapping("/health")
  public Result healthCheck() {
    try {
      boolean health = aiChatService.healthCheck();
      return Result.success(health);
    } catch (Exception e) {
      return Result.error("健康检查失败");
    }
  }

  @GetMapping("/test/env")
  public Result testEnvironmentVariable() {
    try {
      Object result = aiChatService.testEnvironmentVariable();
      return Result.success(result);
    } catch (Exception e) {
      return Result.error("环境变量测试失败");
    }
  }

  @GetMapping("/test/connection")
  public Result testConnection() {
    try {
      Object result = aiChatService.testConnection();
      return Result.success(result);
    } catch (Exception e) {
      return Result.error("连接测试失败");
    }
  }

  // 移除不存在的方法调用
  // 统计信息功能可以通过getConversationStats方法实现
  // 清除会话功能已通过deleteConversation方法实现
}