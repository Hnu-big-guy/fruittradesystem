package com.js.fruit_trade_system.service.impl;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Lazy;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import com.js.fruit_trade_system.agent.FruitTradeAgent;
import com.js.fruit_trade_system.agent.core.AgentResponse;
import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.dto.AiMessageDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.AiConversationMapper;
import com.js.fruit_trade_system.mapper.AiMessageMapper;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.mapper.UserMapper;
import com.js.fruit_trade_system.pojo.AiConversation;
import com.js.fruit_trade_system.pojo.AiMessage;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.pojo.User;
import com.js.fruit_trade_system.service.AIChatService;
import com.js.fruit_trade_system.service.loadbalancer.ModelLoadBalancer;
import com.js.fruit_trade_system.util.RedisConstants;
import com.js.fruit_trade_system.util.RedisUtils;
import com.js.fruit_trade_system.util.UserContext;

import lombok.extern.slf4j.Slf4j;


@Slf4j
@Service
public class AIChatServiceImpl implements AIChatService {

  @Value("${xf.api.key:}")
  private String apiKey;

  @Value("${xf.api.url}")
  private String API_URL;

  @Value("${agent.enabled:true}")
  private boolean agentEnabled;

  private static final List<String> COMMON_FRUIT_CATEGORIES = Arrays.asList(
      "苹果", "香蕉", "橙子", "葡萄", "西瓜", "草莓", "菠萝", "芒果", "梨", "桃子", 
      "猕猴桃", "柠檬", "樱桃", "蓝莓", "石榴", "火龙果", "榴莲", "哈密瓜", "荔枝", 
      "柿子", "牛油果", "椰子"
  );

  private final RestTemplate restTemplate;
  private final ModelLoadBalancer modelLoadBalancer;
  private final AiConversationMapper aiConversationMapper;
  private final AiMessageMapper aiMessageMapper;
  private final UserMapper userMapper;
  private final FruitMapper fruitMapper;
  private final RedisUtils redisUtils;
  @Lazy  private final FruitTradeAgent fruitTradeAgent;

  public AIChatServiceImpl(RestTemplate restTemplate, ModelLoadBalancer modelLoadBalancer,
                           AiConversationMapper aiConversationMapper, AiMessageMapper aiMessageMapper,
                           UserMapper userMapper, FruitMapper fruitMapper, RedisUtils redisUtils,
                           @Lazy FruitTradeAgent fruitTradeAgent) {
    this.restTemplate = restTemplate;
    this.modelLoadBalancer = modelLoadBalancer;
    this.aiConversationMapper = aiConversationMapper;
    this.aiMessageMapper = aiMessageMapper;
    this.userMapper = userMapper;
    this.fruitMapper = fruitMapper;
    this.redisUtils = redisUtils;
    this.fruitTradeAgent = fruitTradeAgent;
  }

  @Override
  public AiConversationDTO chat(AiConversationDTO conversationDTO) {
    return processChatRequest(conversationDTO);
  }

  @Override
  public List<AiConversationDTO> getUserConversations(Long userId) {
    return fetchUserConversations(userId);
  }

  @Override
  public List<AiMessageDTO> getConversationMessages(String sessionId) {
    return fetchConversationMessages(sessionId);
  }

  @Override
  public AiConversationDTO getConversationDetail(String sessionId) {
    return fetchConversationDetail(sessionId);
  }

  @Override
  public boolean deleteConversation(String sessionId) {
    return removeConversation(sessionId);
  }

  @Override
  public boolean updateConversationTitle(String sessionId, String title) {
    return modifyConversationTitle(sessionId, title);
  }

  @Override
  public Map<String, Object> getConversationStats(String sessionId) {
    return calculateConversationStats(sessionId);
  }

  @Override
  public boolean healthCheck() {
    return performHealthCheck();
  }

  @Override
  public Map<String, Object> testEnvironmentVariable() {
    return checkEnvironmentVariables();
  }

  @Override
  public Map<String, Object> testConnection() {
    return testAPIConnection();
  }

  // ========== 主流程方法 ==========

  private AiConversationDTO processChatRequest(AiConversationDTO conversationDTO) {
    conversationDTO.setSuccess(false);

    try {
      validateInput(conversationDTO);
      Long userId = getCurrentUserId();
      String sessionId = handleSessionId(conversationDTO.getSessionId(), userId);
      conversationDTO.setSessionId(sessionId);
      conversationDTO.setUserId(userId);

      AiConversation conversation = manageConversation(sessionId, userId, conversationDTO);
      saveUserMessage(conversation, conversationDTO.getMessage().trim());
      
      List<AiMessageDTO> historyDTOs = loadConversationHistory(conversation.getId());
      conversationDTO.setHistory(historyDTOs);

      String userMessage = conversationDTO.getMessage().trim();
      
      if (agentEnabled) {
        try {
          AgentResponse agentResponse = fruitTradeAgent.processUserRequest(sessionId, userId, userMessage);
          
          if (agentResponse.isSuccess() && !agentResponse.getIntent().getType().equals(com.js.fruit_trade_system.agent.core.Intent.IntentType.GENERAL_CHAT)) {
            String agentMessage = agentResponse.getMessage();
            conversationDTO.setMetadata(agentResponse.getMetadata());
            conversationDTO.setAgentType("agent");
            conversationDTO.setIntent(agentResponse.getIntent().getType().toString());
            saveAIResponse(conversation, agentMessage, "FruitTradeAgent");
            updateConversationMessageCount(conversation);
            return buildSuccessResponse(conversationDTO, conversation, agentMessage);
          }
        } catch (Exception agentException) {
          log.warn("Agent处理失败，降级到AI模型: {}", agentException.getMessage());
        }
      }
      
      String modelName = modelLoadBalancer.getNextModel();
      String aiResponse = generateAIResponse(historyDTOs, userMessage, modelName);
      
      aiResponse = processSpecialRequests(userMessage, aiResponse, historyDTOs);
      
      saveAIResponse(conversation, aiResponse, modelName);
      updateConversationMessageCount(conversation);
      
      return buildSuccessResponse(conversationDTO, conversation, aiResponse);

    } catch (Exception e) {
      log.error("AI对话失败: {}", e.getMessage(), e);
      conversationDTO.setResponseMessage("AI服务暂时不可用: " + e.getMessage());
      return conversationDTO;
    }
  }

  // ========== 验证方法 ==========

  private void validateInput(AiConversationDTO dto) {
    if (dto.getMessage() == null || dto.getMessage().trim().isEmpty()) {
      throw new IllegalArgumentException("请求消息不能为空");
    }

    String userMessage = dto.getMessage().trim();
    if (userMessage.length() > 1000) {
      throw new IllegalArgumentException("消息长度不能超过1000字符");
    }
  }

  private Long getCurrentUserId() {
    Long userId = UserContext.getCurrentUserId();
    if (userId == null) {
      throw new IllegalStateException("用户未登录");
    }
    return userId;
  }

  // ========== 会话管理方法 ==========

  private String handleSessionId(String sessionId, Long userId) {
    if (sessionId == null || sessionId.trim().isEmpty()) {
      return createNewSessionId();
    }
    
    AiConversation existingConversation = aiConversationMapper.findBySessionId(sessionId);
    if (existingConversation != null && !existingConversation.getUserId().equals(userId)) {
      log.warn("会话 {} 不属于用户 {}，创建新会话", sessionId, userId);
      return createNewSessionId();
    }
    
    return sessionId;
  }

  private String createNewSessionId() {
    return "session_" + System.currentTimeMillis() + "_" + 
           UUID.randomUUID().toString().substring(0, 8);
  }

  private AiConversation manageConversation(String sessionId, Long userId, AiConversationDTO dto) {
    AiConversation conversation = aiConversationMapper.findBySessionId(sessionId);
    
    if (conversation != null && !conversation.getUserId().equals(userId)) {
      return createNewConversation(dto);
    } else if (conversation == null) {
      return createNewConversation(dto);
    }
    
    return conversation;
  }

  private AiConversation createNewConversation(AiConversationDTO dto) {
    AiConversation conversation = new AiConversation();
    conversation.setUserId(dto.getUserId());
    conversation.setSessionId(dto.getSessionId());
    conversation.setTitle(generateTitle(dto.getMessage()));
    conversation.setFirstQuestion(dto.getMessage());
    conversation.setMessageCount(0);
    conversation.setStatus(1);
    conversation.setCreatedAt(LocalDateTime.now());
    conversation.setUpdatedAt(LocalDateTime.now());
    aiConversationMapper.insert(conversation);
    
    // 清除用户会话列表缓存
    String userKey = RedisConstants.AI_CONVERSATION_USER_KEY + dto.getUserId();
    redisUtils.delete(userKey);
    
    return conversation;
  }

  // ========== 消息处理方法 ==========

  private void saveUserMessage(AiConversation conversation, String message) {
    AiMessage userMessageEntity = createMessageEntity(conversation.getId(), 1, message, null);
    aiMessageMapper.insert(userMessageEntity);
    
    // 清除会话消息缓存和会话详情缓存
    String messageKey = RedisConstants.AI_MESSAGE_KEY + conversation.getSessionId();
    String conversationKey = RedisConstants.AI_CONVERSATION_KEY + conversation.getSessionId();
    redisUtils.delete(messageKey);
    redisUtils.delete(conversationKey);
    
    // 清除用户会话列表缓存（因为会话更新时间会变）
    String userKey = RedisConstants.AI_CONVERSATION_USER_KEY + conversation.getUserId();
    redisUtils.delete(userKey);
  }

  private List<AiMessageDTO> loadConversationHistory(Long conversationId) {
    List<AiMessage> dbHistory = aiMessageMapper.findByConversationId(conversationId);
    return convertToMessageDTOs(dbHistory);
  }

  private String generateAIResponse(List<AiMessageDTO> history, String userMessage, String modelName) {
    List<Map<String, Object>> messages = buildFruitTradeMessages(history, userMessage);
    return callAIAPIWithRetry(messages, modelName);
  }

  private String processSpecialRequests(String userMessage, String aiResponse, List<AiMessageDTO> history) {
    // 检查AI响应是否包含商品推荐格式（如：1 **商品名称**）
    boolean hasProductFormat = aiResponse.matches(".*\\d+\\.\\s*\\*[^\\*]+\\*\\*.*");
    
    // 或者检查用户是否请求了推荐相关内容
    boolean isRecommendRequest = userMessage.contains("推荐") || userMessage.contains("商品") || 
                                userMessage.contains("购买") || userMessage.contains("链接");
    
    // 检查AI响应中是否包含任何一种常见水果
    boolean containsFruit = false;
    for (String fruit : COMMON_FRUIT_CATEGORIES) {
      if (aiResponse.contains(fruit)) {
        containsFruit = true;
        break;
      }
    }
    
    if (hasProductFormat || isRecommendRequest || containsFruit) {
      String truncatedResponse = truncateAIResponse(aiResponse);
      return enhanceWithProductRecommendations(userMessage, truncatedResponse, history);
    }
    
    return aiResponse;
  }

  private String truncateAIResponse(String aiResponse) {
    java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("\\d+\\.\\s*\\*[^\\*]+\\*\\*");
    java.util.regex.Matcher matcher = pattern.matcher(aiResponse);
    
    int matchCount = 0;
    int lastMatchEnd = 0;
    
    while (matcher.find() && matchCount < 2) {
      matchCount++;
      lastMatchEnd = matcher.end();
    }
    
    if (matchCount == 2) {
      int thirdFruitStart = aiResponse.indexOf("3.", lastMatchEnd);
      if (thirdFruitStart != -1) {
        return aiResponse.substring(0, thirdFruitStart).trim();
      }
    }
    
    return aiResponse;
  }

  private String enhanceWithProductRecommendations(String userMessage, String aiResponse, List<AiMessageDTO> history) {
    try {
      int recommendStartIndex = aiResponse.indexOf("【推荐商品】");
      if (recommendStartIndex != -1) {
        aiResponse = aiResponse.substring(0, recommendStartIndex).trim();
      }
      
      Set<String> fruitNames = extractFruitNames(userMessage, history, aiResponse);
      List<Fruit> recommendedFruits = findRecommendedFruits(fruitNames);
      
      if (!recommendedFruits.isEmpty()) {
        String recommendationText = buildRecommendationText(recommendedFruits);
        aiResponse += recommendationText;
      }
    } catch (Exception e) {
      log.error("生成推荐商品失败：{}", e.getMessage(), e);
    }
    
    return aiResponse;
  }

  private Set<String> extractFruitNames(String userMessage, List<AiMessageDTO> history, String aiResponse) {
    Set<String> fruitNameSet = new LinkedHashSet<>();
    StringBuilder fullContext = new StringBuilder(aiResponse);
    
    int historyStart = Math.max(0, history.size() - 5);
    for (int i = historyStart; i < history.size(); i++) {
      fullContext.append(" ").append(history.get(i).getContent());
    }
    
    // 从AI响应中提取水果名称（格式：1 **水果名称**）
    java.util.regex.Pattern pattern = java.util.regex.Pattern.compile("\\d+\\.\\s*\\*([^\\*:：]+)\\*\\*");
    java.util.regex.Matcher matcher = pattern.matcher(aiResponse);
    
    while (matcher.find()) {
      String fruitName = matcher.group(1).trim().replaceAll("^[:：]+|[:：]+$", "");
      if (!fruitName.contains("维生素") && !fruitName.contains("含量") && !fruitName.contains("推荐")) {
        fruitNameSet.add(fruitName);
      }
    }
    
    // 从AI响应中提取水果名称（格式：推荐1：[水果名称] 或 推荐：[水果名称]）
    pattern = java.util.regex.Pattern.compile("推荐(\\d+：)?\\s*[:：]?\\s*([^\\n:：]+)");
    matcher = pattern.matcher(aiResponse);
    
    while (matcher.find()) {
      String fruitName = matcher.group(2).trim().replaceAll("^[:：]+|[:：]+$", "");
        fruitNameSet.add(fruitName);
    
    }
    
    // 检查AI响应中是否包含任何一种常见水果
    for (String fruit : COMMON_FRUIT_CATEGORIES) {
      if (aiResponse.contains(fruit)) {
        fruitNameSet.add(fruit);
      }
    }
    
    // 如果仍然没有找到水果，再检查用户消息中是否包含常见水果
    if (fruitNameSet.isEmpty()) {
      for (String fruit : COMMON_FRUIT_CATEGORIES) {
        if (userMessage.contains(fruit)) {
          fruitNameSet.add(fruit);
        }
      }
    }
    
    // 清理可能的重复和无效水果名称
    Set<String> cleanedFruitNames = new LinkedHashSet<>();
    for (String fruitName : fruitNameSet) {
      if (fruitName != null && !fruitName.isEmpty()) {
        // 进一步清理水果名称，确保不包含冒号
        String cleanedName = fruitName.trim().replaceAll("^[:：]+|[:：]+$", "");
        if (!cleanedName.isEmpty()) {
          cleanedFruitNames.add(cleanedName);
        }
      }
    }
    
    return cleanedFruitNames;
  }

  private List<Fruit> findRecommendedFruits(Set<String> fruitNames) {
    List<Fruit> recommendedFruits = new ArrayList<>();
    List<String> filteredFruitNames = new ArrayList<>(fruitNames);
    
    if (filteredFruitNames.size() > 2) {
      filteredFruitNames = filteredFruitNames.subList(0, 2);
    }
    
    for (String fruitName : filteredFruitNames) {
      // 创建查询条件对象
      Fruit queryFruit = new Fruit();
      queryFruit.setName(fruitName);
      
      // 查询所有包含该水果名称的商品
      List<Fruit> allFruits = fruitMapper.findByCondition(queryFruit);
      
      // 过滤出评分大于3的商品（销量可以为0）
      List<Fruit> filteredFruits = allFruits.stream()
        .filter(fruit -> fruit.getRating() != null && fruit.getRating().compareTo(BigDecimal.valueOf(3.0)) > 0)
        .filter(fruit -> fruit.getSaleCount() != null)
        .sorted((f1, f2) -> {
          // 优先按评分降序排序，然后按销量降序排序
          int ratingCompare = f2.getRating().compareTo(f1.getRating());
          if (ratingCompare != 0) {
            return ratingCompare;
          }
          return Integer.compare(f2.getSaleCount(), f1.getSaleCount());
        })
        .limit(2) // 每种水果最多选取两个商品
        .collect(Collectors.toList());
      
      // 如果没有找到符合条件的商品，尝试使用通用水果名称查询
      if (filteredFruits.isEmpty()) {
        String generalFruitName = findGeneralFruitName(fruitName);
        if (generalFruitName != null && !generalFruitName.equals(fruitName)) {
          queryFruit.setName(generalFruitName);
          allFruits = fruitMapper.findByCondition(queryFruit);
          
          filteredFruits = allFruits.stream()
            .filter(fruit -> fruit.getRating() != null && fruit.getRating().compareTo(BigDecimal.valueOf(3.0)) > 0)
            .filter(fruit -> fruit.getSaleCount() != null)
            .sorted((f1, f2) -> {
              // 优先按评分降序排序，然后按销量降序排序
              int ratingCompare = f2.getRating().compareTo(f1.getRating());
              if (ratingCompare != 0) {
                return ratingCompare;
              }
              return Integer.compare(f2.getSaleCount(), f1.getSaleCount());
            })
            .limit(2) // 每种水果最多选取两个商品
            .collect(Collectors.toList());
        }
      }
      
      recommendedFruits.addAll(filteredFruits);
    }
    
    return recommendedFruits;
  }

  private String findGeneralFruitName(String fruitName) {
    for (String category : COMMON_FRUIT_CATEGORIES) {
      if (fruitName.contains(category)) {
        return category;
      }
    }
    return null;
  }

  private String buildRecommendationText(List<Fruit> fruits) {
    StringBuilder recommendInfo = new StringBuilder();
    recommendInfo.append("\n\n【推荐商品】<br>");
    
    int count = 0;
    for (Fruit fruit : fruits) {
      if (count >= 4) break;
      
      Map<String, String> sellerInfo = getSellerInfo(fruit.getSellerId());
      
      recommendInfo.append(String.format("%d. %s<br>", count + 1, fruit.getName()));
      recommendInfo.append(String.format("   - 店铺：%s<br>", sellerInfo.get("shopName")));
      recommendInfo.append(String.format("   - 卖家：%s<br>", sellerInfo.get("sellerName")));
      recommendInfo.append(String.format("   - 价格：¥%s<br>", fruit.getPrice()));
      recommendInfo.append(String.format("   - 评分：%.1f分<br>", fruit.getRating() != null ? fruit.getRating() : 0.0));
      recommendInfo.append(String.format("   - 销量：%d件<br>", fruit.getSaleCount()));
      recommendInfo.append(String.format("   - 图片：%s<br>", fruit.getMainImage()));
      recommendInfo.append(String.format("   - 立即购买：<a href='#/detail/%d' target='_blank'>点击查看商品详情</a><br>", fruit.getId()));
      
      count++;
    }
    
    return recommendInfo.toString();
  }

  private Map<String, String> getSellerInfo(Long sellerId) {
    Map<String, String> info = new HashMap<>();
    info.put("shopName", "未知店铺");
    info.put("sellerName", "未知卖家");
    
    if (sellerId != null) {
      try {
        User seller = userMapper.findById(Math.toIntExact(sellerId));
        if (seller != null) {
          if (seller.getShopName() != null) {
            info.put("shopName", seller.getShopName());
          }
          if (seller.getUsername() != null) {
            info.put("sellerName", seller.getUsername());
          }
        }
      } catch (Exception e) {
        log.error("获取店铺信息失败: {}", e.getMessage());
      }
    }
    
    return info;
  }

  private void saveAIResponse(AiConversation conversation, String response, String modelName) {
    AiMessage aiMessageEntity = createMessageEntity(conversation.getId(), 2, response, modelName);
    aiMessageMapper.insert(aiMessageEntity);
    
    // 清除会话消息缓存和会话详情缓存
    String messageKey = RedisConstants.AI_MESSAGE_KEY + conversation.getSessionId();
    String conversationKey = RedisConstants.AI_CONVERSATION_KEY + conversation.getSessionId();
    redisUtils.delete(messageKey);
    redisUtils.delete(conversationKey);
    
    // 清除用户会话列表缓存（因为会话更新时间会变）
    String userKey = RedisConstants.AI_CONVERSATION_USER_KEY + conversation.getUserId();
    redisUtils.delete(userKey);
  }

  private AiMessage createMessageEntity(Long conversationId, int messageType, String content, String modelUsed) {
    AiMessage message = new AiMessage();
    message.setConversationId(conversationId);
    message.setMessageType(messageType);
    message.setContent(content);
    message.setModelUsed(modelUsed);
    message.setCreatedAt(LocalDateTime.now());
    return message;
  }

  private void updateConversationMessageCount(AiConversation conversation) {
    int newMessageCount = conversation.getMessageCount() + 2;
    aiConversationMapper.updateMessageCount(conversation.getId(), newMessageCount);
  }

  private AiConversationDTO buildSuccessResponse(AiConversationDTO dto, AiConversation conversation, String aiResponse) {
    dto.setSuccess(true);
    dto.setResponseMessage("对话成功");
    dto.setAiResponse(aiResponse);
    dto.setMessageCount(conversation.getMessageCount() + 2);
    
    dto.setId(conversation.getId());
    dto.setTitle(conversation.getTitle());
    dto.setFirstQuestion(conversation.getFirstQuestion());
    dto.setStatus(conversation.getStatus());
    dto.setCreatedAt(conversation.getCreatedAt());
    dto.setUpdatedAt(LocalDateTime.now());
    
    return dto;
  }

  // ========== 消息构建方法 ==========

  private List<Map<String, Object>> buildFruitTradeMessages(List<AiMessageDTO> history, String newMessage) {
    List<Map<String, Object>> messages = new ArrayList<>();
    
    messages.add(createSystemMessage());
    
    // 判断是否是第一次对话（历史消息为空）
    boolean isFirstConversation = history.isEmpty();
    
    if (isFirstConversation) {
      // 第一次对话时，发送当前的订单、排行信息
      StringBuilder initialInfo = new StringBuilder();
      initialInfo.append("【首次对话 - 系统初始信息】\n");
      
      /* Long userId = UserContext.getCurrentUserId();
      if (userId != null) {
        // 添加用户历史订单信息
        String userOrderInfo = buildUserOrderInfo(userId);
        if (!userOrderInfo.isEmpty()) {
          initialInfo.append(userOrderInfo);
        } else {
          initialInfo.append("用户暂无历史订单记录\n");
        }
      }
      
      // 添加系统商品排行信息
      String systemRecommendations = buildSystemRecommendations();
      initialInfo.append(systemRecommendations);
      systemMessageList.add(createSystemMessage(initialInfo.toString())); */
    } else {
      // 非第一次对话，只发送上一次历史对话
      messages.addAll(convertToLastConversation(history));
    }
    
    //messages.addAll(createRecommendationMessage(history, newMessage));
    messages.add(createUserMessage(newMessage));
    
    return messages;
  }

  private Map<String, Object> createSystemMessage() {
    Map<String, Object> systemMessage = new HashMap<>();
    systemMessage.put("role", "system");
    systemMessage.put("content", buildSystemPrompt());
    return systemMessage;
  }

  private String buildSystemPrompt() {
    return """
        你是一个专业的水果交易AI助手，请专注于水果交易相关领域。
        当用户想要你推荐水果的时候，请从下列种类中选择：
        "苹果", "香蕉", "橙子", "葡萄", "西瓜", "草莓", "菠萝", "芒果", "梨", "桃子", 
        "猕猴桃", "柠檬", "樱桃", "蓝莓", "石榴", "火龙果", "榴莲", "哈密瓜", "荔枝", 
        "柿子", "牛油果", "椰子"，
        但请注意不要在回答中全部都说出来。
        不能简写，例如不能将"苹果"简写成"苹"、橙子简写成"橙"等。
        你可以选择一到两个水果进行推荐，并介绍这个水果的具体营养信息，包括但不限于：
        - 水果的营养价值
        - 水果的食用方法
        - 水果的健康益处
        格式是：
        名称：[水果名称]
        相关内容：[内容]
        （如果用户还涉及到了有其他水果，也可以按照上述格式推荐）
        """;
  }

  // private List<Map<String, Object>> createRecommendationMessage(List<AiMessageDTO> history, String newMessage) {
  //   Set<String> mentionedFruits = extractMentionedFruits(history, newMessage);
  //   boolean isRecommendationRequest = newMessage.contains("推荐") || newMessage.contains("订单") || newMessage.contains("商品");
  //   boolean isStockQuery = newMessage.contains("剩余") || newMessage.contains("库存") || newMessage.contains("还有吗");
    
  //   if (mentionedFruits.isEmpty() && !isRecommendationRequest && !isStockQuery) {
  //     return Collections.emptyList();
  //   }
    
  //   try {
  //     String recommendInfo = buildRecommendationInfo(mentionedFruits, newMessage, isStockQuery);
  //     return Collections.singletonList(createRecommendationSystemMessage(recommendInfo));
  //   } catch (Exception e) {
  //     log.error("获取推荐或库存信息失败：{}", e.getMessage(), e);
  //     return Collections.emptyList();
  //   }
  // }

  // private Set<String> extractMentionedFruits(List<AiMessageDTO> history, String newMessage) {
  //   Set<String> mentionedFruits = new HashSet<>();
    
  //   for (AiMessageDTO msg : history) {
  //     for (String fruit : COMMON_FRUIT_CATEGORIES) {
  //       if (msg.getContent().contains(fruit)) {
  //         mentionedFruits.add(fruit);
  //       }
  //     }
  //   }
    
  //   for (String fruit : COMMON_FRUIT_CATEGORIES) {
  //     if (newMessage.contains(fruit)) {
  //       mentionedFruits.add(fruit);
  //     }
  //   }
    
  //   return mentionedFruits;
  // }

  // private String buildRecommendationInfo(Set<String> mentionedFruits, String newMessage, boolean isStockQuery) {
  //   StringBuilder recommendInfo = new StringBuilder();
  //   Long userId = UserContext.getCurrentUserId();
    
  //   if (isStockQuery) {
  //     recommendInfo.append("用户库存查询请求，以下是相关水果商品的库存信息：\n");
  //     recommendInfo.append(buildStockInfo(mentionedFruits));
  //   }
    
  //   if (newMessage.contains("推荐") || newMessage.contains("订单") || newMessage.contains("商品") || !mentionedFruits.isEmpty()) {
  //     if (isStockQuery) {
  //       recommendInfo.append("\n==================================-\n");
  //     }
      
  //     if (newMessage.contains("订单")) {
  //       recommendInfo.append("以下是您可以查看和购买的水果商品：\n");
  //     } else {
  //       recommendInfo.append("系统优质水果商品推荐：\n");
  //     }
      
  //     /* if (userId != null) {
  //       String userOrderInfo = buildUserOrderInfo(userId);
  //       if (!userOrderInfo.isEmpty()) {
  //         recommendInfo.append(userOrderInfo);
  //       }
  //     } */
      
  //     if (!mentionedFruits.isEmpty()) {
  //       recommendInfo.append(buildFruitSpecificRecommendations(mentionedFruits));
  //     }
      
  //     recommendInfo.append(buildSystemRecommendations());
  //   }
    
  //   return recommendInfo.toString();
  // }

  // private String buildStockInfo(Set<String> mentionedFruits) {
  //   StringBuilder stockInfo = new StringBuilder();
    
  //   if (mentionedFruits.isEmpty()) {
  //     stockInfo.append("【所有水果商品库存】\n");
  //     List<Fruit> allFruits = fruitMapper.findAll(0, Integer.MAX_VALUE);
  //     for (Fruit fruit : allFruits) {
  //       stockInfo.append("- ").append(fruit.getName())
  //               .append("，库存：").append(fruit.getStock())
  //               .append("，价格：").append(fruit.getPrice())
  //               .append("\n");
  //     }
  //   } else {
  //     for (String fruitName : mentionedFruits) {
  //       stockInfo.append("【").append(fruitName).append("库存信息】\n");
  //       PageInfo<Fruit> searchResult = fruitService.searchFruits(fruitName, 1, 10);
  //       if (searchResult.getList() != null && !searchResult.getList().isEmpty()) {
  //         for (Fruit fruit : searchResult.getList()) {
  //           stockInfo.append("- ").append(fruit.getName())
  //                   .append("，库存：").append(fruit.getStock())
  //                   .append("，价格：").append(fruit.getPrice())
  //                   .append("，销量：").append(fruit.getSaleCount())
  //                   .append("\n");
  //         }
  //       } else {
  //         stockInfo.append("- 未找到相关").append(fruitName).append("商品\n");
  //       }
  //     }
  //   }
    
  //   return stockInfo.toString();
  // }

  // private String buildUserOrderInfo(Long userId) {
  //   StringBuilder userOrderInfo = new StringBuilder();
  //   List<OrderVO> userOrders = orderService.getUserOrderList(userId, null);
    
  //   if (!userOrders.isEmpty()) {
  //     userOrderInfo.append("用户历史订单（用于个性化推荐参考）：\n");
      
  //     int count = Math.min(3, userOrders.size());
  //     for (int i = 0; i < count; i++) {
  //       OrderVO order = userOrders.get(i);
  //       userOrderInfo.append("订单号：").append(order.getOrderNo())
  //                   .append("，店铺：").append(order.getSellerName())
  //                   .append("，下单时间：").append(order.getCreatedAt())
  //                   .append("\n");
        
  //       if (order.getItems() != null && !order.getItems().isEmpty()) {
  //         for (OrderItemVO item : order.getItems()) {
  //           userOrderInfo.append("- 商品：").append(item.getProductName())
  //                       .append("，数量：").append(item.getQuantity())
  //                       .append("，单价：").append(item.getPrice())
  //                       .append("\n");
  //         }
  //       }
  //     }
  //     userOrderInfo.append("\n");
  //   }
    
  //   return userOrderInfo.toString();
  // }

  // private String buildFruitSpecificRecommendations(Set<String> mentionedFruits) {
  //   StringBuilder fruitRecommendations = new StringBuilder();
    
  //   for (String fruitName : mentionedFruits) {
  //     fruitRecommendations.append("\n【").append(fruitName).append("相关商品推荐】\n");
  //     PageInfo<Fruit> searchResult = fruitService.searchFruits(fruitName, 1, 5);
  //     if (searchResult.getList() != null && !searchResult.getList().isEmpty()) {
  //       for (Fruit fruit : searchResult.getList()) {
  //         fruitRecommendations.append("- ").append(fruit.getName())
  //                            .append("，评分：").append(fruit.getRating())
  //                            .append("，价格：").append(fruit.getPrice())
  //                            .append("，销量：").append(fruit.getSaleCount())
  //                            .append("\n");
  //       }
  //     } else {
  //       fruitRecommendations.append("- 暂无相关").append(fruitName).append("商品推荐\n");
  //     }
  //   }
    
  //   return fruitRecommendations.toString();
  // }

  // private String buildSystemRecommendations() {
  //   StringBuilder systemRecommendations = new StringBuilder();
  //   /* systemRecommendations.append("\n【系统优质水果商品推荐】\n");
    
  //   List<Fruit> topRatingFruits = fruitMapper.findTopByRating(3);
  //   if (!topRatingFruits.isEmpty()) {
  //     systemRecommendations.append("评分最高商品：\n");
  //     for (Fruit fruit : topRatingFruits) {
  //       systemRecommendations.append("- ").append(fruit.getName())
  //                           .append("，评分：").append(fruit.getRating())
  //                           .append("，价格：").append(fruit.getPrice())
  //                           .append("\n");
  //     }
  //   }
    
  //   List<Fruit> topSaleFruits = fruitMapper.findTopBySaleCount(3);
  //   if (!topSaleFruits.isEmpty()) {
  //     systemRecommendations.append("\n销量最高商品：\n");
  //     for (Fruit fruit : topSaleFruits) {
  //       systemRecommendations.append("- ").append(fruit.getName())
  //                           .append("，销量：").append(fruit.getSaleCount())
  //                           .append("，价格：").append(fruit.getPrice())
  //                           .append("\n");
  //     }
  //   } */
    
  //   return systemRecommendations.toString();
  // }

  // private Map<String, Object> createRecommendationSystemMessage(String content) {
  //   Map<String, Object> message = new HashMap<>();
  //   message.put("role", "system");
  //   message.put("content", content);
  //   return message;
  // }

  // private List<Map<String, Object>> convertHistoryToMessages(List<AiMessageDTO> history) {
  //   return history.stream()
  //       .map(msg -> {
  //         Map<String, Object> message = new HashMap<>();
  //         message.put("role", msg.getRole());
  //         message.put("content", msg.getContent());
  //         return message;
  //       })
  //       .collect(Collectors.toList());
  // }
  
  /**
   * 只返回上一次对话（即最后两条消息：用户最后一条消息和AI最后一条回复）
   */
  private List<Map<String, Object>> convertToLastConversation(List<AiMessageDTO> history) {
    List<Map<String, Object>> lastConversation = new ArrayList<>();
    
    if (history.size() >= 2) {
      // 获取最后两条消息（用户消息和AI回复）
      AiMessageDTO lastAIResponse = history.get(history.size() - 1);
      AiMessageDTO lastUserMessage = history.get(history.size() - 2);
      
      lastConversation.add(convertToMessage(lastUserMessage));
      lastConversation.add(convertToMessage(lastAIResponse));
    } else if (history.size() == 1) {
      // 只有一条消息时，只返回这条消息
      lastConversation.add(convertToMessage(history.get(0)));
    }
    
    return lastConversation;
  }
  
  /**
   * 将单条AiMessageDTO转换为消息格式
   */
  private Map<String, Object> convertToMessage(AiMessageDTO msg) {
    Map<String, Object> message = new HashMap<>();
    message.put("role", msg.getRole());
    message.put("content", msg.getContent());
    return message;
  }

  private Map<String, Object> createUserMessage(String content) {
    Map<String, Object> userMessage = new HashMap<>();
    userMessage.put("role", "user");
    userMessage.put("content", content);
    return userMessage;
  }

  // ========== API调用方法 ==========

  private String callAIAPIWithRetry(List<Map<String, Object>> messages, String modelName) {
    int maxRetries = 3;
    int retryDelay = 1000;
    
    for (int attempt = 0; attempt < maxRetries; attempt++) {
      try {
        return callAIAPI(messages, modelName);
      } catch (Exception e) {
        if (isRetryableError(e) && attempt < maxRetries - 1) {
          log.warn("AI API调用失败，正在重试 ({}/{})。错误: {}", attempt + 1, maxRetries, e.getMessage());
          try {
            Thread.sleep(retryDelay * (1 << attempt));
          } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
            throw new BusinessException("重试过程被中断", ie);
          }
        } else {
          log.error("AI API调用在{}次尝试后失败: {}", attempt + 1, e.getMessage());
          throw e;
        }
      }
    }
    
    throw new BusinessException("AI API调用失败，已达到最大重试次数");
  }

  private boolean isRetryableError(Exception e) {
    String message = e.getMessage();
    
    if (message.contains("500") || message.contains("502") || message.contains("503") || 
        message.contains("504") || message.contains("API响应异常") || 
        message.contains("连接超时") || message.contains("timeout") || message.contains("拒绝")) {
      return true;
    }
    
    if (message.contains("400") || message.contains("401") || message.contains("403") || 
        message.contains("404") || message.contains("429") || 
        message.contains("Rate limit exceeded") || message.contains("free-models-per-day")) {
      return false;
    }
    
    return e instanceof org.springframework.web.client.ResourceAccessException;
  }

  private String callAIAPI(List<Map<String, Object>> messages, String modelName) {
    Map<String, Object> requestBody = createRequestBody(messages, modelName);
    HttpEntity<Map<String, Object>> entity = createHttpEntity(requestBody);
    
    try {
      long startTime = System.currentTimeMillis();
      ResponseEntity<Map> response = restTemplate.exchange(API_URL, HttpMethod.POST, entity, Map.class);
      long responseTime = System.currentTimeMillis() - startTime;
      
      if (response.getStatusCode() == HttpStatus.TOO_MANY_REQUESTS) {
        handleRateLimitResponse(modelName, response);
        throw createRateLimitException(response);
      }
      
      if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
        String content = extractResponseContent(response.getBody());
        modelLoadBalancer.reportModelResult(modelName, true, responseTime);
        return content;
      } else {
        modelLoadBalancer.reportModelResult(modelName, false, 0);
        throw new BusinessException("API响应异常: " + response.getStatusCode());
      }
      
    } catch (Exception e) {
      log.error("调用AI API失败: {}", e.getMessage());
      modelLoadBalancer.reportModelResult(modelName, false, 0);
      
      if (e.getMessage().contains("Rate limit exceeded") || e.getMessage().contains("free-models-per-day")) {
        throw new BusinessException("API免费额度已用完：每日限制50次调用，已全部使用。请明天再试或考虑升级API账户。");
      } else {
        throw new BusinessException("AI服务调用失败: " + e.getMessage());
      }
    }
  }

  private Map<String, Object> createRequestBody(List<Map<String, Object>> messages, String modelName) {
    Map<String, Object> requestBody = new HashMap<>();
    requestBody.put("model", modelName);
    requestBody.put("messages", messages);
    requestBody.put("max_tokens", 500);
    requestBody.put("temperature", 0.7);
    return requestBody;
  }

  private HttpEntity<Map<String, Object>> createHttpEntity(Map<String, Object> requestBody) {
    HttpHeaders headers = new HttpHeaders();
    headers.setContentType(MediaType.APPLICATION_JSON);
    headers.set("Authorization", "Bearer " + apiKey);
    return new HttpEntity<>(requestBody, headers);
  }

  private void handleRateLimitResponse(String modelName, ResponseEntity<Map> response) {
    String limit = response.getHeaders().getFirst("X-RateLimit-Limit");
    String remaining = response.getHeaders().getFirst("X-RateLimit-Remaining");
    String reset = response.getHeaders().getFirst("X-RateLimit-Reset");
    
    log.warn("API速率限制已达到 - 每日限额: {}, 剩余调用: {}, 重置时间戳: {}", 
            limit, remaining, reset);
    
    modelLoadBalancer.reportModelResult(modelName, false, 0);
  }

  private RuntimeException createRateLimitException(ResponseEntity<Map> response) {
    String limit = response.getHeaders().getFirst("X-RateLimit-Limit");
    return new RuntimeException("API速率限制已达到：每日免费额度(" + limit + ")已用完，请明天再试或升级账户");
  }

  private String extractResponseContent(Map<String, Object> responseBody) {
    if (responseBody.containsKey("error")) {
      @SuppressWarnings("unchecked")
      Map<String, Object> error = (Map<String, Object>) responseBody.get("error");
      String errorMessage = (String) error.get("message");
      throw new BusinessException("API错误: " + errorMessage);
    }
    
    @SuppressWarnings("unchecked")
    List<Map<String, Object>> choices = (List<Map<String, Object>>) responseBody.get("choices");
    if (choices == null || choices.isEmpty()) {
      throw new BusinessException("API返回无效选择");
    }
    
    Map<String, Object> choice = choices.get(0);
    @SuppressWarnings("unchecked")
    Map<String, Object> message = (Map<String, Object>) choice.get("message");
    
    String content = (String) message.get("content");
    if (content != null && !content.trim().isEmpty()) {
      return content.trim();
    } else {
      throw new BusinessException("API返回空内容");
    }
  }

  // ========== 其他业务方法 ==========

  // ========== 缓存查询方法 ==========

  private List<AiConversationDTO> fetchUserConversations(Long userId) {
      String key = RedisConstants.AI_CONVERSATION_USER_KEY + userId;
      return redisUtils.queryListWithMutex(
          key,
          AiConversationDTO.class,
          () -> {
              List<AiConversation> conversations = aiConversationMapper.findByUserId(userId);
              return conversations.stream()
                  .map(this::convertToConversationDTO)
                  .sorted((a, b) -> b.getUpdatedAt().compareTo(a.getUpdatedAt())) // 按更新时间降序排序
                  .collect(Collectors.toList());
          },
          RedisConstants.AI_CONVERSATION_LIST_EXPIRE_DAYS,
          TimeUnit.DAYS
      );
  }

  private List<AiMessageDTO> fetchConversationMessagesDirect(String sessionId) {
     List<AiMessage> messages = aiMessageMapper.findBySessionId(sessionId);
     return convertToMessageDTOs(messages);
  }
 
  private List<AiMessageDTO> fetchConversationMessages(String sessionId) {
     String key = RedisConstants.AI_MESSAGE_KEY + sessionId;
     return redisUtils.queryListWithMutex(
         key,
         AiMessageDTO.class,
         () -> fetchConversationMessagesDirect(sessionId),  // 避免递归
         RedisConstants.AI_MESSAGE_EXPIRE_HOURS,
         TimeUnit.HOURS
     );
  }

  private AiConversationDTO fetchConversationDetail(String sessionId) {
    return redisUtils.queryWithMutex(
        RedisConstants.AI_CONVERSATION_KEY,
        sessionId,
        AiConversationDTO.class,
        (id) -> {
            AiConversation conversation = aiConversationMapper.findBySessionId(id);
            if (conversation == null) {
                return null;
            }
            AiConversationDTO dto = convertToConversationDTO(conversation);
            // 使用direct方法避免再次查询缓存
            List<AiMessage> messages = aiMessageMapper.findBySessionId(id);
            List<AiMessageDTO> messageDTOs = convertToMessageDTOs(messages);
            dto.setHistory(messageDTOs);
            return dto;
        },
        RedisConstants.AI_CONVERSATION_EXPIRE_DAYS,
        TimeUnit.DAYS
    );
  }

  private boolean removeConversation(String sessionId) {
    return redisUtils.executeWithLock(
        RedisConstants.AI_CONVERSATION_LOCK_KEY + sessionId,
        () -> {
            try {
                AiConversation conversation = aiConversationMapper.findBySessionId(sessionId);
                if (conversation == null) {
                    return false;
                }
                
                int result = aiConversationMapper.deleteBySessionId(sessionId);
                if (result > 0) {
                    // 批量删除缓存
                    List<String> keys = Arrays.asList(
                        RedisConstants.AI_MESSAGE_KEY + sessionId,
                        RedisConstants.AI_CONVERSATION_KEY + sessionId,
                        RedisConstants.AI_CONVERSATION_USER_KEY + conversation.getUserId()
                    );
                    redisUtils.delete(keys);
                }
                
                log.info("删除对话成功 - 会话ID: {}", sessionId);
                return result > 0;
            } catch (Exception e) {
                log.error("删除对话失败 - 会话ID: {}, 错误: {}", sessionId, e.getMessage());
                return false;
            }
        }
    );
  }

  private boolean modifyConversationTitle(String sessionId, String title) {
    return redisUtils.executeWithLock(
        RedisConstants.AI_CONVERSATION_LOCK_KEY + sessionId,
        () -> {
            try {
                int result = aiConversationMapper.updateTitleBySessionId(sessionId, title);
                if (result > 0) {
                    // 清除相关缓存
                    AiConversation conversation = aiConversationMapper.findBySessionId(sessionId);
                    if (conversation != null) {
                        List<String> keys = Arrays.asList(
                            RedisConstants.AI_CONVERSATION_KEY + sessionId,
                            RedisConstants.AI_CONVERSATION_USER_KEY + conversation.getUserId()
                        );
                        redisUtils.delete(keys);
                    }
                }
                return result > 0;
            } catch (Exception e) {
                log.error("更新对话标题失败 - 会话ID: {}, 标题: {}, 错误: {}", sessionId, title, e.getMessage());
                return false;
            }
        }
    );
  }

  private Map<String, Object> calculateConversationStats(String sessionId) {
    Map<String, Object> stats = new HashMap<>();
    try {
      List<AiMessage> messages = aiMessageMapper.findBySessionId(sessionId);
      AiConversation conversation = aiConversationMapper.findBySessionId(sessionId);
      
      long userMessageCount = messages.stream().filter(m -> m.getMessageType() == 1).count();
      long aiMessageCount = messages.stream().filter(m -> m.getMessageType() == 2).count();
      
      stats.put("success", true);
      stats.put("sessionId", sessionId);
      stats.put("totalMessages", messages.size());
      stats.put("userMessages", userMessageCount);
      stats.put("aiMessages", aiMessageCount);
      stats.put("conversationTitle", conversation != null ? conversation.getTitle() : "未知");
      stats.put("createdAt", conversation != null ? conversation.getCreatedAt() : null);
      stats.put("lastActivity", getLastActivityTime(messages));
    } catch (Exception e) {
      log.error("获取对话统计失败: {}", e.getMessage());
      stats.put("success", false);
      stats.put("error", e.getMessage());
    }
    return stats;
  }

  private boolean performHealthCheck() {
    try {
      List<Map<String, Object>> testMessages = Collections.singletonList(
          Map.of("role", "user", "content", "Say OK only")
      );
      String modelName = modelLoadBalancer.getNextModel();
      String response = callAIAPIWithRetry(testMessages, modelName);
      return response != null && response.contains("OK");
    } catch (Exception e) {
      log.warn("AI健康检查失败: {}", e.getMessage());
      return false;
    }
  }

  private Map<String, Object> checkEnvironmentVariables() {
    Map<String, Object> result = new HashMap<>();
    
    if (apiKey == null || apiKey.trim().isEmpty()) {
      result.put("success", false);
      result.put("message", "API Key未配置");
    } else {
      result.put("success", true);
      result.put("message", "环境变量验证成功");
      result.put("api_key_length", apiKey.length());
    }
    
    return result;
  }

  private Map<String, Object> testAPIConnection() {
    Map<String, Object> result = new HashMap<>();
    try {
      List<Map<String, Object>> testMessages = Collections.singletonList(
          Map.of("role", "user", "content", "Say OK only")
      );
      
      String modelName = modelLoadBalancer.getNextModel();
      Map<String, Object> requestBody = Map.of(
          "model", modelName,
          "messages", testMessages,
          "max_tokens", 20,
          "temperature", 0.1
      );
      
      HttpHeaders headers = new HttpHeaders();
      headers.setContentType(MediaType.APPLICATION_JSON);
      headers.set("Authorization", "Bearer " + apiKey);
      
      HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
      ResponseEntity<Map> response = restTemplate.exchange(API_URL, HttpMethod.POST, entity, Map.class);
      
      if (response.getStatusCode() == HttpStatus.TOO_MANY_REQUESTS) {
        return handleRateLimitTestResponse(response, modelName);
      }
      
      if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
        return buildSuccessTestResult(response, modelName);
      } else {
        return buildFailureTestResult("API响应异常: " + response.getStatusCode(), modelName);
      }
    } catch (Exception e) {
      return handleTestException(e);
    }
  }

  private Map<String, Object> handleRateLimitTestResponse(ResponseEntity<Map> response, String modelName) {
    Map<String, Object> result = new HashMap<>();
    String limit = response.getHeaders().getFirst("X-RateLimit-Limit");
    String remaining = response.getHeaders().getFirst("X-RateLimit-Remaining");
    String reset = response.getHeaders().getFirst("X-RateLimit-Reset");
    
    result.put("success", false);
    result.put("message", "API速率限制已达到");
    result.put("rate_limit_info", Map.of(
        "daily_limit", limit,
        "remaining_calls", remaining,
        "reset_timestamp", reset,
        "reset_time", formatResetTime(reset)
    ));
    result.put("model_used", modelName);
    return result;
  }

  private Map<String, Object> buildSuccessTestResult(ResponseEntity<Map> response, String modelName) {
    Map<String, Object> result = new HashMap<>();
    String limit = response.getHeaders().getFirst("X-RateLimit-Limit");
    String remaining = response.getHeaders().getFirst("X-RateLimit-Remaining");
    String reset = response.getHeaders().getFirst("X-RateLimit-Reset");
    
    result.put("success", true);
    result.put("message", "API连接测试成功");
    result.put("model_used", modelName);
    
    if (limit != null && remaining != null) {
      result.put("rate_limit_info", Map.of(
          "daily_limit", limit,
          "remaining_calls", remaining,
          "reset_timestamp", reset,
          "reset_time", formatResetTime(reset)
      ));
    }
    
    return result;
  }

  private Map<String, Object> buildFailureTestResult(String message, String modelName) {
    Map<String, Object> result = new HashMap<>();
    result.put("success", false);
    result.put("message", message);
    result.put("model_used", modelName);
    return result;
  }

  private Map<String, Object> handleTestException(Exception e) {
    Map<String, Object> result = new HashMap<>();
    String errorMessage = e.getMessage();
    
    if (errorMessage.contains("Rate limit exceeded") || errorMessage.contains("free-models-per-day")) {
      result.put("success", false);
      result.put("message", "API免费额度已用完：每日限制50次调用，已全部使用。");
      result.put("solution", "请明天再试或考虑升级API账户。");
    } else {
      result.put("success", false);
      result.put("message", "连接测试失败: " + errorMessage);
    }
    
    return result;
  }

  private String formatResetTime(String resetTimestamp) {
    if (resetTimestamp == null) {
      return "未知";
    }
    
    try {
      long timestamp = Long.parseLong(resetTimestamp);
      java.util.Date resetDate = new java.util.Date(timestamp);
      return new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(resetDate);
    } catch (NumberFormatException e) {
      return resetTimestamp;
    }
  }

  // ========== 转换方法 ==========

  private AiConversationDTO convertToConversationDTO(AiConversation conversation) {
    AiConversationDTO dto = new AiConversationDTO();
    dto.setId(conversation.getId());
    dto.setUserId(conversation.getUserId());
    dto.setSessionId(conversation.getSessionId());
    dto.setTitle(conversation.getTitle());
    dto.setFirstQuestion(conversation.getFirstQuestion());
    dto.setMessageCount(conversation.getMessageCount());
    dto.setStatus(conversation.getStatus());
    dto.setCreatedAt(conversation.getCreatedAt());
    dto.setUpdatedAt(conversation.getUpdatedAt());
    dto.setSuccess(true);
    return dto;
  }

  private List<AiMessageDTO> convertToMessageDTOs(List<AiMessage> messages) {
    return messages.stream()
        .map(this::convertToMessageDTO)
        .collect(Collectors.toList());
  }

  private AiMessageDTO convertToMessageDTO(AiMessage message) {
    AiMessageDTO dto = new AiMessageDTO();
    dto.setId(message.getId());
    dto.setConversationId(message.getConversationId());
    dto.setMessageType(message.getMessageType());
    dto.setRole(message.getMessageType() == 1 ? "user" : "assistant");
    dto.setContent(message.getContent());
    dto.setImages(message.getImages());
    dto.setTokensUsed(message.getTokensUsed());
    dto.setResponseTime(message.getResponseTime());
    dto.setModelUsed(message.getModelUsed());
    dto.setIsHelpful(message.getIsHelpful());
    dto.setCreatedAt(message.getCreatedAt());
    return dto;
  }

  private String generateTitle(String firstMessage) {
    if (firstMessage.length() > 30) {
      return firstMessage.substring(0, 30) + "...";
    }
    return firstMessage;
  }

  private LocalDateTime getLastActivityTime(List<AiMessage> messages) {
    if (messages.isEmpty()) {
      return null;
    }
    return messages.stream()
        .map(AiMessage::getCreatedAt)
        .max(LocalDateTime::compareTo)
        .orElse(null);
  }
}