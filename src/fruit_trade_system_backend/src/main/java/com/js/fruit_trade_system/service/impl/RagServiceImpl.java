package com.js.fruit_trade_system.service.impl;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.js.fruit_trade_system.dto.RagQueryDTO;
import com.js.fruit_trade_system.dto.RagConversationDTO;
import com.js.fruit_trade_system.dto.RagMessageDTO;
import com.js.fruit_trade_system.mapper.RagConversationMapper;
import com.js.fruit_trade_system.mapper.RagMessageMapper;
import com.js.fruit_trade_system.pojo.RagConversation;
import com.js.fruit_trade_system.pojo.RagMessage;
import com.js.fruit_trade_system.service.RagService;
import com.js.fruit_trade_system.util.RedisConstants;
import com.js.fruit_trade_system.util.RedisUtils;
import com.js.fruit_trade_system.util.UserContext;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.TimeUnit;

/**
 * RAG服务实现类
 */
@Slf4j
@Service
public class RagServiceImpl implements RagService {

    @Value("${rag.service.url:http://123.249.24.44:8001}")
    private String ragServiceUrl;

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private RagConversationMapper ragConversationMapper;

    @Autowired
    private RagMessageMapper ragMessageMapper;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private RedisUtils redisUtils;

    /**
     * 执行RAG查询
     */
    @Override
    public RagMessageDTO query(RagQueryDTO queryDTO) {
        try {
            Long userId = getCurrentUserId();
            queryDTO.setUserId(userId);

            // 处理会话ID
            String sessionId = handleSessionId(queryDTO.getSessionId(), userId);
            queryDTO.setSessionId(sessionId);

            // 调用RAG服务
            Map<String, Object> ragResponse = callRagService(queryDTO);

            // 保存对话会话
            RagConversation conversation = saveOrUpdateConversation(sessionId, userId, queryDTO.getQuestion());

            // 保存消息
            RagMessageDTO messageDTO = saveMessage(conversation, userId, queryDTO, ragResponse);

            // 更新会话消息数量
            updateConversationMessageCount(conversation);

            return messageDTO;

        } catch (Exception e) {
            log.error("RAG查询失败: {}", e.getMessage(), e);
            throw new RuntimeException("RAG查询失败: " + e.getMessage());
        }
    }

    /**
     * 获取RAG服务健康状态
     */
    @Override
    public Map<String, Object> getHealthStatus() {
        try {
            String url = ragServiceUrl + "/health";
            ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
            
            if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("data", response.getBody());
                result.put("serviceUrl", ragServiceUrl);
                return result;
            } else {
                return buildErrorResult("健康检查失败: " + response.getStatusCode());
            }
        } catch (Exception e) {
            log.error("RAG健康检查失败: {}", e.getMessage());
            return buildErrorResult("健康检查失败: " + e.getMessage());
        }
    }

    /**
     * 获取RAG系统信息
     */
    @Override
    public Map<String, Object> getSystemInfo() {
        try {
            String url = ragServiceUrl + "/info";
            ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
            
            if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("data", response.getBody());
                return result;
            } else {
                return buildErrorResult("获取系统信息失败: " + response.getStatusCode());
            }
        } catch (Exception e) {
            log.error("获取RAG系统信息失败: {}", e.getMessage());
            return buildErrorResult("获取系统信息失败: " + e.getMessage());
        }
    }

    /**
     * 获取同步状态
     */
    @Override
    public Map<String, Object> getSyncStatus() {
        try {
            String url = ragServiceUrl + "/sync/status";
            ResponseEntity<Map> response = restTemplate.getForEntity(url, Map.class);
            
            if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("data", response.getBody());
                return result;
            } else {
                return buildErrorResult("获取同步状态失败: " + response.getStatusCode());
            }
        } catch (Exception e) {
            log.error("获取RAG同步状态失败: {}", e.getMessage());
            return buildErrorResult("获取同步状态失败: " + e.getMessage());
        }
    }

    /**
     * 执行数据同步
     */
    @Override
    public Map<String, Object> syncData(boolean force) {
        try {
            String url = ragServiceUrl + "/sync/now";
            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("force", force);
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
            
            ResponseEntity<Map> response = restTemplate.postForEntity(url, entity, Map.class);
            
            if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("data", response.getBody());
                return result;
            } else {
                return buildErrorResult("数据同步失败: " + response.getStatusCode());
            }
        } catch (Exception e) {
            log.error("RAG数据同步失败: {}", e.getMessage());
            return buildErrorResult("数据同步失败: " + e.getMessage());
        }
    }

    /**
     * 获取用户的RAG对话列表
     */
    @Override
    public List<RagConversationDTO> getUserConversations(Long userId) {
        try {
            String key = RedisConstants.RAG_CONVERSATION_USER_KEY + userId;
            // 使用Redis缓存获取用户会话列表
            return redisUtils.queryListWithMutex(
                    key, 
                    RagConversationDTO.class, 
                    () -> {
                        List<RagConversation> conversations = ragConversationMapper.findByUserId(userId);
                        List<RagConversationDTO> result = new ArrayList<>();
                        
                        for (RagConversation conversation : conversations) {
                            RagConversationDTO dto = convertToConversationDTO(conversation);
                            
                            // 获取最后一条消息
                            List<RagMessage> latestMessages = ragMessageMapper.findLatestBySessionId(
                                conversation.getSessionId(), 1);
                            if (!latestMessages.isEmpty()) {
                                RagMessage lastMessage = latestMessages.get(0);
                                dto.setLastMessage(lastMessage.getQuestion());
                                dto.setLastMessageTime(lastMessage.getCreatedAt());
                            }
                            
                            result.add(dto);
                        }
                        
                        return result;
                    }, 
                    RedisConstants.RAG_CONVERSATION_EXPIRE_MINUTES, 
                    TimeUnit.MINUTES
            );
        } catch (Exception e) {
            log.error("获取用户RAG对话列表失败: {}", e.getMessage(), e);
            return new ArrayList<>();
        }
    }

    /**
     * 获取对话的消息列表
     */
    @Override
    public List<RagMessageDTO> getConversationMessages(String sessionId) {
        try {
            String key = RedisConstants.RAG_MESSAGE_KEY + sessionId;
            // 使用Redis缓存获取会话消息列表
            return redisUtils.queryListWithMutex(
                    key, 
                    RagMessageDTO.class, 
                    () -> {
                        List<RagMessage> messages = ragMessageMapper.findBySessionId(sessionId);
                        List<RagMessageDTO> result = new ArrayList<>();
                        
                        for (RagMessage message : messages) {
                            RagMessageDTO dto = convertToMessageDTO(message);
                            result.add(dto);
                        }
                        
                        return result;
                    }, 
                    RedisConstants.RAG_MESSAGE_EXPIRE_HOURS, 
                    TimeUnit.HOURS
            );
        } catch (Exception e) {
            log.error("获取RAG对话消息失败: {}", e.getMessage(), e);
            return new ArrayList<>();
        }
    }

    /**
     * 删除对话
     */
    @Override
    public boolean deleteConversation(String sessionId) {
        try {
            // 软删除对话会话
            int conversationResult = ragConversationMapper.deleteBySessionId(sessionId);
            
            // 删除相关消息
            int messageResult = ragMessageMapper.deleteBySessionId(sessionId);
            
            // 清除Redis缓存
            try {
                String conversationKey = RedisConstants.RAG_CONVERSATION_KEY + sessionId;
                redisUtils.delete(conversationKey);
                log.info("清除会话缓存成功: {}", conversationKey);
            } catch (Exception e) {
                log.error("清除会话缓存失败: {}", e.getMessage(), e);
                // 缓存清除失败不影响主流程
            }
            
            log.info("删除RAG对话成功 - 会话ID: {}, 删除对话: {}, 删除消息: {}", 
                    sessionId, conversationResult, messageResult);
            
            return conversationResult > 0;
        } catch (Exception e) {
            log.error("删除RAG对话失败: {}", e.getMessage(), e);
            return false;
        }
    }

    /**
     * 测试RAG服务连接
     */
    @Override
    public Map<String, Object> testConnection() {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 测试健康检查
            Map<String, Object> healthResult = getHealthStatus();
            boolean healthSuccess = (boolean) healthResult.getOrDefault("success", false);
            
            // 测试系统信息
            Map<String, Object> infoResult = getSystemInfo();
            boolean infoSuccess = (boolean) infoResult.getOrDefault("success", false);
            
            // 测试同步状态
            Map<String, Object> syncResult = getSyncStatus();
            boolean syncSuccess = (boolean) syncResult.getOrDefault("success", false);
            
            result.put("success", true);
            result.put("message", "RAG服务连接测试成功");
            result.put("serviceUrl", ragServiceUrl);
            result.put("healthCheck", healthSuccess);
            result.put("systemInfo", infoSuccess);
            result.put("syncStatus", syncSuccess);
            result.put("timestamp", LocalDateTime.now().toString());
            
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "RAG服务连接测试失败: " + e.getMessage());
            result.put("serviceUrl", ragServiceUrl);
            result.put("timestamp", LocalDateTime.now().toString());
        }
        
        return result;
    }

    // ========== 私有方法 ==========

    private Long getCurrentUserId() {
        Long userId = UserContext.getCurrentUserId();
        if (userId == null) {
            throw new IllegalStateException("用户未登录");
        }
        return userId;
    }

    private String handleSessionId(String sessionId, Long userId) {
        if (sessionId == null || sessionId.trim().isEmpty()) {
            return createNewSessionId();
        }
        
        RagConversation existingConversation = ragConversationMapper.findBySessionId(sessionId);
        if (existingConversation != null && !existingConversation.getUserId().equals(userId)) {
            log.warn("会话 {} 不属于用户 {}，创建新会话", sessionId, userId);
            return createNewSessionId();
        }
        
        return sessionId;
    }

    private String createNewSessionId() {
        return "rag_session_" + System.currentTimeMillis() + "_" + 
               UUID.randomUUID().toString().substring(0, 8);
    }

    private Map<String, Object> callRagService(RagQueryDTO queryDTO) {
        String url = ragServiceUrl + "/query";
        
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("question", queryDTO.getQuestion());
        requestBody.put("k", queryDTO.getK());
        
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
        
        ResponseEntity<Map> response = restTemplate.postForEntity(url, entity, Map.class);
        
        if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
            return response.getBody();
        } else {
            throw new RuntimeException("RAG服务调用失败: " + response.getStatusCode());
        }
    }

    private RagConversation saveOrUpdateConversation(String sessionId, Long userId, String firstQuestion) {        
        try {
            // 使用Redis缓存会话信息
            String conversationKey = RedisConstants.RAG_CONVERSATION_KEY + sessionId;
            
            return redisUtils.queryWithMutex(RedisConstants.RAG_CONVERSATION_KEY, sessionId, RagConversation.class, 
                (id) -> {
                    // 缓存不存在时，从数据库获取或创建
                    RagConversation conversation = ragConversationMapper.findBySessionId(sessionId);
                    
                    if (conversation == null) {
                        conversation = new RagConversation();
                        conversation.setUserId(userId);
                        conversation.setSessionId(sessionId);
                        conversation.setTitle(generateTitle(firstQuestion));
                        conversation.setFirstQuestion(firstQuestion);
                        conversation.setMessageCount(0);
                        conversation.setStatus(1);
                        conversation.setCreatedAt(LocalDateTime.now());
                        conversation.setUpdatedAt(LocalDateTime.now());
                        ragConversationMapper.insert(conversation);
                        
                        // 清除用户会话列表缓存
                        redisUtils.delete(RedisConstants.RAG_CONVERSATION_USER_KEY + userId);
                    }
                    
                    return conversation;
                },
                RedisConstants.RAG_CONVERSATION_EXPIRE_MINUTES, TimeUnit.MINUTES);
        } catch (Exception e) {
            // 缓存操作失败时，回退到数据库操作
            log.error("会话缓存操作失败: {}, 回退到数据库操作", e.getMessage(), e);
            
            RagConversation conversation = ragConversationMapper.findBySessionId(sessionId);
            if (conversation == null) {
                conversation = new RagConversation();
                conversation.setUserId(userId);
                conversation.setSessionId(sessionId);
                conversation.setTitle(generateTitle(firstQuestion));
                conversation.setFirstQuestion(firstQuestion);
                conversation.setMessageCount(0);
                conversation.setStatus(1);
                conversation.setCreatedAt(LocalDateTime.now());
                conversation.setUpdatedAt(LocalDateTime.now());
                ragConversationMapper.insert(conversation);
                
                // 清除用户会话列表缓存
                redisUtils.delete(RedisConstants.RAG_CONVERSATION_USER_KEY + userId);
            }
            
            return conversation;
        }
    }

    private RagMessageDTO saveMessage(RagConversation conversation, Long userId, 
                                     RagQueryDTO queryDTO, Map<String, Object> ragResponse) {        
        RagMessage message = new RagMessage();
        message.setConversationId(conversation.getId());
        message.setSessionId(conversation.getSessionId());
        message.setUserId(userId);
        message.setQuestion(queryDTO.getQuestion());
        
        // 提取RAG响应
        String answer = (String) ragResponse.getOrDefault("answer", "");
        Object sources = ragResponse.get("sources");
        Integer tokensUsed = (Integer) ragResponse.getOrDefault("tokens_used", 0);
        Integer queryTime = (Integer) ragResponse.getOrDefault("query_time", 0);
        
        message.setAnswer(answer);
        message.setSources(sources != null ? sources.toString() : null);
        message.setTokensUsed(tokensUsed);
        message.setQueryTime(queryTime);
        message.setCreatedAt(LocalDateTime.now());
        
        ragMessageMapper.insert(message);
        
        // 清除会话消息缓存 - 只清除消息列表缓存，会话相关缓存由updateConversationMessageCount统一处理
        try {
            redisUtils.delete(RedisConstants.RAG_MESSAGE_KEY + message.getSessionId());
        } catch (Exception e) {
            log.error("清除会话消息缓存失败: {}", e.getMessage(), e);
        }
        
        // 转换为DTO返回
        return convertToMessageDTO(message);
    }

    private void updateConversationMessageCount(RagConversation conversation) {        
        int messageCount = ragMessageMapper.countBySessionId(conversation.getSessionId());
        ragConversationMapper.updateMessageCount(conversation.getId(), messageCount);
        
        // 清除用户会话列表缓存，因为会话的消息数量发生了变化
        try {
            redisUtils.delete(RedisConstants.RAG_CONVERSATION_USER_KEY + conversation.getUserId());
        } catch (Exception e) {
            log.error("清除用户会话列表缓存失败: {}", e.getMessage(), e);
        }
        
        // 更新Redis缓存中的消息数量
        try {
            String conversationKey = RedisConstants.RAG_CONVERSATION_KEY + conversation.getSessionId();
            // 使用redisUtils的set方法直接更新缓存，因为我们已经从数据库获取了最新的消息数量
            conversation.setMessageCount(messageCount);
            conversation.setUpdatedAt(LocalDateTime.now());
            redisUtils.set(conversationKey, conversation, 
                        RedisConstants.RAG_CONVERSATION_EXPIRE_MINUTES, TimeUnit.MINUTES);
        } catch (Exception e) {
            log.error(
                "更新会话缓存消息数量失败: {}", e.getMessage(), e);
            // 缓存更新失败不影响主流程
        }
    }

    private String generateTitle(String firstQuestion) {
        if (firstQuestion.length() > 30) {
            return firstQuestion.substring(0, 30) + "...";
        }
        return firstQuestion;
    }

    private Map<String, Object> buildErrorResult(String message) {
        Map<String, Object> result = new HashMap<>();
        result.put("success", false);
        result.put("message", message);
        result.put("serviceUrl", ragServiceUrl);
        return result;
    }

    private RagConversationDTO convertToConversationDTO(RagConversation conversation) {
        RagConversationDTO dto = new RagConversationDTO();
        dto.setSessionId(conversation.getSessionId());
        dto.setTitle(conversation.getTitle());
        dto.setFirstQuestion(conversation.getFirstQuestion());
        dto.setMessageCount(conversation.getMessageCount());
        dto.setCreatedAt(conversation.getCreatedAt());
        dto.setUpdatedAt(conversation.getUpdatedAt());
        return dto;
    }

    private RagMessageDTO convertToMessageDTO(RagMessage message) {
        RagMessageDTO dto = new RagMessageDTO();
        dto.setId(message.getId());
        dto.setSessionId(message.getSessionId());
        dto.setQuestion(message.getQuestion());
        dto.setAnswer(message.getAnswer());
        
        // 解析sources字段
        try {
            if (message.getSources() != null && !message.getSources().isEmpty()) {
                List<Map<String, Object>> sources = objectMapper.readValue(
                    message.getSources(), 
                    objectMapper.getTypeFactory().constructCollectionType(List.class, Map.class)
                );
                dto.setSources(sources);
            }
        } catch (Exception e) {
            log.warn("解析sources字段失败: {}", e.getMessage());
        }
        
        dto.setTokensUsed(message.getTokensUsed());
        dto.setQueryTime(message.getQueryTime());
        dto.setCreatedAt(message.getCreatedAt());
        dto.setFromUser(true); // 用户问题
        
        return dto;
    }
}



















