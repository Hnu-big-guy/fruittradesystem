package com.js.fruit_trade_system.controller;

import com.js.fruit_trade_system.common.Result;
import com.js.fruit_trade_system.dto.RagQueryDTO;
import com.js.fruit_trade_system.dto.RagConversationDTO;
import com.js.fruit_trade_system.dto.RagMessageDTO;
import com.js.fruit_trade_system.service.RagService;
import com.js.fruit_trade_system.util.UserContext;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * RAG控制器
 */
@Slf4j
@RestController
@RequestMapping("/rag")
public class RagController {

    @Autowired
    private RagService ragService;

    /**
     * 执行RAG查询
     */
    @PostMapping("/query")
    public Result query(@Valid @RequestBody RagQueryDTO queryDTO) {
        try {
            log.info("RAG查询请求: {}", queryDTO.getQuestion());
            RagMessageDTO response = ragService.query(queryDTO);
            return Result.success(response);
        } catch (Exception e) {
            log.error("RAG查询失败: {}", e.getMessage(), e);
            return Result.error("RAG查询失败: " + e.getMessage());
        }
    }

    /**
     * 获取RAG服务健康状态
     */
    @GetMapping("/health")
    public Result healthCheck() {
        try {
            Map<String, Object> healthStatus = ragService.getHealthStatus();
            return Result.success(healthStatus);
        } catch (Exception e) {
            log.error("RAG健康检查失败: {}", e.getMessage());
            return Result.error("健康检查失败: " + e.getMessage());
        }
    }

    /**
     * 获取RAG系统信息
     */
    @GetMapping("/info")
    public Result getSystemInfo() {
        try {
            Map<String, Object> systemInfo = ragService.getSystemInfo();
            return Result.success(systemInfo);
        } catch (Exception e) {
            log.error("获取RAG系统信息失败: {}", e.getMessage());
            return Result.error("获取系统信息失败: " + e.getMessage());
        }
    }

    /**
     * 获取同步状态
     */
    @GetMapping("/sync/status")
    public Result getSyncStatus() {
        try {
            Map<String, Object> syncStatus = ragService.getSyncStatus();
            return Result.success(syncStatus);
        } catch (Exception e) {
            log.error("获取RAG同步状态失败: {}", e.getMessage());
            return Result.error("获取同步状态失败: " + e.getMessage());
        }
    }

    /**
     * 执行数据同步
     */
    @PostMapping("/sync/now")
    public Result syncData(@RequestBody Map<String, Object> request) {
        try {
            boolean force = (boolean) request.getOrDefault("force", false);
            Map<String, Object> syncResult = ragService.syncData(force);
            return Result.success(syncResult);
        } catch (Exception e) {
            log.error("RAG数据同步失败: {}", e.getMessage());
            return Result.error("数据同步失败: " + e.getMessage());
        }
    }

    /**
     * 获取用户的RAG对话列表
     */
    @GetMapping("/conversations")
    public Result getUserConversations() {
        try {
            Long userId = UserContext.getCurrentUserId();
            List<RagConversationDTO> conversations = ragService.getUserConversations(userId);
            return Result.success(conversations);
        } catch (Exception e) {
            log.error("获取用户RAG对话列表失败: {}", e.getMessage());
            return Result.error("获取对话列表失败: " + e.getMessage());
        }
    }

    /**
     * 获取对话的消息列表
     */
    @GetMapping("/conversations/{sessionId}/messages")
    public Result getConversationMessages(@PathVariable String sessionId) {
        try {
            List<RagMessageDTO> messages = ragService.getConversationMessages(sessionId);
            return Result.success(messages);
        } catch (Exception e) {
            log.error("获取RAG对话消息失败: {}", e.getMessage());
            return Result.error("获取消息失败: " + e.getMessage());
        }
    }

    /**
     * 删除对话
     */
    @DeleteMapping("/conversations/{sessionId}")
    public Result deleteConversation(@PathVariable String sessionId) {
        try {
            boolean success = ragService.deleteConversation(sessionId);
            if (success) {
                return Result.success();
            } else {
                return Result.error("对话删除失败");
            }
        } catch (Exception e) {
            log.error("删除RAG对话失败: {}", e.getMessage());
            return Result.error("删除对话失败: " + e.getMessage());
        }
    }

    /**
     * 测试RAG服务连接
     */
    @GetMapping("/test/connection")
    public Result testConnection() {
        try {
            Map<String, Object> testResult = ragService.testConnection();
            return Result.success(testResult);
        } catch (Exception e) {
            log.error("RAG连接测试失败: {}", e.getMessage());
            return Result.error("连接测试失败: " + e.getMessage());
        }
    }
}
