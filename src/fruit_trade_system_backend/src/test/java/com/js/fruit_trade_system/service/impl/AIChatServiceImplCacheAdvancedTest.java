package com.js.fruit_trade_system.service.impl;

import java.lang.reflect.Method;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.eq;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import org.mockito.MockitoAnnotations;
import org.springframework.web.client.RestTemplate;

import com.js.fruit_trade_system.dto.AiConversationDTO;
import com.js.fruit_trade_system.dto.AiMessageDTO;
import com.js.fruit_trade_system.mapper.AiConversationMapper;
import com.js.fruit_trade_system.mapper.AiMessageMapper;
import com.js.fruit_trade_system.pojo.AiConversation;
import com.js.fruit_trade_system.pojo.AiMessage;
import com.js.fruit_trade_system.service.loadbalancer.ModelLoadBalancer;
import com.js.fruit_trade_system.util.RedisConstants;
import com.js.fruit_trade_system.util.RedisUtils;

/**
 * 高级缓存测试类，测试各种缓存场景
 */
public class AIChatServiceImplCacheAdvancedTest {

    @Mock
    private AiConversationMapper aiConversationMapper;

    @Mock
    private AiMessageMapper aiMessageMapper;

    @Mock
    private RedisUtils redisUtils;

    @Mock
    private RestTemplate restTemplate;

    @Mock
    private ModelLoadBalancer modelLoadBalancer;

    @InjectMocks
    private AIChatServiceImpl aiChatService;

    private Long userId;
    private String sessionId;
    private AiConversation conversation;
    private List<AiMessage> messages;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);

        userId = 123L;
        sessionId = "test-session-id-123";

        // 创建测试对话
        conversation = new AiConversation();
        conversation.setId(1L);
        conversation.setUserId(userId);
        conversation.setSessionId(sessionId);
        conversation.setTitle("测试对话");
        conversation.setFirstQuestion("你好，能帮我介绍一下苹果吗？");
        conversation.setMessageCount(2);
        conversation.setStatus(1);
        conversation.setCreatedAt(LocalDateTime.now());
        conversation.setUpdatedAt(LocalDateTime.now());

        // 创建测试消息
        messages = new ArrayList<>();
        AiMessage userMsg = new AiMessage();
        userMsg.setId(1L);
        userMsg.setConversationId(1L);
        userMsg.setMessageType(1);
        userMsg.setContent("你好，能帮我介绍一下苹果吗？");
        userMsg.setCreatedAt(LocalDateTime.now());
        messages.add(userMsg);

        AiMessage assistantMsg = new AiMessage();
        assistantMsg.setId(2L);
        assistantMsg.setConversationId(1L);
        assistantMsg.setMessageType(2);
        assistantMsg.setContent("苹果是一种常见的水果，富含维生素C...");
        assistantMsg.setCreatedAt(LocalDateTime.now());
        messages.add(assistantMsg);
        
        // 手动注入所有@Autowired字段到aiChatService
        try {
            // 注入redisUtils
            java.lang.reflect.Field redisUtilsField = AIChatServiceImpl.class.getDeclaredField("redisUtils");
            redisUtilsField.setAccessible(true);
            redisUtilsField.set(aiChatService, redisUtils);
            
            // 注入aiConversationMapper
            java.lang.reflect.Field conversationMapperField = AIChatServiceImpl.class.getDeclaredField("aiConversationMapper");
            conversationMapperField.setAccessible(true);
            conversationMapperField.set(aiChatService, aiConversationMapper);
            
            // 注入aiMessageMapper
            java.lang.reflect.Field messageMapperField = AIChatServiceImpl.class.getDeclaredField("aiMessageMapper");
            messageMapperField.setAccessible(true);
            messageMapperField.set(aiChatService, aiMessageMapper);
            
        } catch (Exception e) {
            throw new RuntimeException("Failed to inject fields", e);
        }
    }

    /**
     * 测试缓存失效场景：当缓存不存在时，从数据库获取数据并写入缓存
     */
    @Test
    void testCacheMissScenario() {
        // 模拟缓存不存在的情况
        when(redisUtils.queryListWithMutex(
                eq(RedisConstants.AI_CONVERSATION_USER_KEY + userId),
                eq(AiConversationDTO.class),
                any(),
                eq(RedisConstants.AI_CONVERSATION_LIST_EXPIRE_DAYS),
                eq(java.util.concurrent.TimeUnit.DAYS)
        )).thenAnswer(invocation -> {
            // 调用实际的查询函数
            java.util.function.Supplier<List<AiConversationDTO>> queryFunction = invocation.getArgument(2);
            return queryFunction.get();
        });

        // 模拟数据库查询
        List<AiConversation> conversationList = new ArrayList<>();
        conversationList.add(conversation);
        when(aiConversationMapper.findByUserId(userId)).thenReturn(conversationList);

        // 执行查询
        List<AiConversationDTO> result = aiChatService.getUserConversations(userId);

        // 验证结果
        assertNotNull(result);
        assertEquals(1, result.size());
        assertEquals(sessionId, result.get(0).getSessionId());

        // 验证数据库查询被调用
        verify(aiConversationMapper, times(1)).findByUserId(userId);
        // 验证缓存写入被调用
        verify(redisUtils, times(1)).queryListWithMutex(
                eq(RedisConstants.AI_CONVERSATION_USER_KEY + userId),
                eq(AiConversationDTO.class),
                any(),
                eq(RedisConstants.AI_CONVERSATION_LIST_EXPIRE_DAYS),
                eq(java.util.concurrent.TimeUnit.DAYS)
        );
    }

    /**
     * 测试缓存击穿场景：当缓存不存在时，使用互斥锁防止缓存击穿
     */
    @Test
    void testCacheBreakdownPrevention() {
        // 模拟缓存不存在的情况，使用互斥锁
        when(redisUtils.queryWithMutex(
                eq(RedisConstants.AI_CONVERSATION_KEY),
                eq(sessionId),
                eq(AiConversationDTO.class),
                any(),
                eq(RedisConstants.AI_CONVERSATION_EXPIRE_DAYS),
                eq(java.util.concurrent.TimeUnit.DAYS)
        )).thenAnswer(invocation -> {
            // 调用实际的查询函数
            java.util.function.Function<String, AiConversationDTO> queryFunction = invocation.getArgument(3);
            return queryFunction.apply(sessionId);
        });

        // 模拟数据库查询
        when(aiConversationMapper.findBySessionId(sessionId)).thenReturn(conversation);
        when(aiMessageMapper.findBySessionId(sessionId)).thenReturn(messages);

        // 执行查询
        AiConversationDTO result = aiChatService.getConversationDetail(sessionId);

        // 验证结果
        assertNotNull(result);
        assertEquals(sessionId, result.getSessionId());
        assertNotNull(result.getHistory());
        assertEquals(2, result.getHistory().size());

        // 验证数据库查询被调用
        verify(aiConversationMapper, times(1)).findBySessionId(sessionId);
        verify(aiMessageMapper, times(1)).findBySessionId(sessionId);
        // 验证缓存写入被调用
        verify(redisUtils, times(1)).queryWithMutex(
                eq(RedisConstants.AI_CONVERSATION_KEY),
                eq(sessionId),
                eq(AiConversationDTO.class),
                any(),
                eq(RedisConstants.AI_CONVERSATION_EXPIRE_DAYS),
                eq(java.util.concurrent.TimeUnit.DAYS)
        );
    }

    /**
     * 测试消息列表缓存优化：确保fetchConversationDetail不会重复查询消息缓存
     */
    @Test
    void testMessageListCacheOptimization() {
        // 模拟缓存不存在的情况
        when(redisUtils.queryWithMutex(
                eq(RedisConstants.AI_CONVERSATION_KEY),
                eq(sessionId),
                eq(AiConversationDTO.class),
                any(),
                eq(RedisConstants.AI_CONVERSATION_EXPIRE_DAYS),
                eq(java.util.concurrent.TimeUnit.DAYS)
        )).thenAnswer(invocation -> {
            // 调用实际的查询函数
            java.util.function.Function<String, AiConversationDTO> queryFunction = invocation.getArgument(3);
            return queryFunction.apply(sessionId);
        });

        // 模拟数据库查询
        when(aiConversationMapper.findBySessionId(sessionId)).thenReturn(conversation);
        when(aiMessageMapper.findBySessionId(sessionId)).thenReturn(messages);

        // 执行查询
        AiConversationDTO result = aiChatService.getConversationDetail(sessionId);

        // 验证结果
        assertNotNull(result);
        assertEquals(sessionId, result.getSessionId());
        assertNotNull(result.getHistory());
        assertEquals(2, result.getHistory().size());

        // 验证数据库查询被调用
        verify(aiConversationMapper, times(1)).findBySessionId(sessionId);
        verify(aiMessageMapper, times(1)).findBySessionId(sessionId);
        // 验证消息缓存查询没有被调用
        verify(redisUtils, never()).queryListWithMutex(
                eq(RedisConstants.AI_MESSAGE_KEY + sessionId),
                eq(AiMessageDTO.class),
                any(),
                anyLong(),
                any(java.util.concurrent.TimeUnit.class)
        );
    }

    /**
     * 测试会话列表排序：确保会话列表按更新时间降序排序
     */
      @Test
      void testConversationListSorting() {
          // 创建多个会话，具有不同的更新时间
          AiConversation oldConversation = new AiConversation();
          oldConversation.setId(2L);
          oldConversation.setUserId(userId);
          oldConversation.setSessionId("old-session-id");
          oldConversation.setTitle("旧对话");
          oldConversation.setFirstQuestion("你好吗？");
          oldConversation.setMessageCount(1);
          oldConversation.setStatus(1);
          LocalDateTime oldDate = LocalDateTime.now().minusDays(1); // 1天前
          oldConversation.setCreatedAt(oldDate);
          oldConversation.setUpdatedAt(oldDate);

          AiConversation newConversation = new AiConversation();
          newConversation.setId(3L);
          newConversation.setUserId(userId);
          newConversation.setSessionId("new-session-id");
          newConversation.setTitle("新对话");
          newConversation.setFirstQuestion("最近怎么样？");
          newConversation.setMessageCount(1);
          newConversation.setStatus(1);
          LocalDateTime newDate = LocalDateTime.now(); // 现在
          newConversation.setCreatedAt(newDate);
          newConversation.setUpdatedAt(newDate);

         // 模拟缓存不存在的情况
         when(redisUtils.queryListWithMutex(
                 eq(RedisConstants.AI_CONVERSATION_USER_KEY + userId),
                 eq(AiConversationDTO.class),
                 any(),
                 eq(RedisConstants.AI_CONVERSATION_LIST_EXPIRE_DAYS),
                 eq(java.util.concurrent.TimeUnit.DAYS)
         )).thenAnswer(invocation -> {
             // 调用实际的查询函数
             java.util.function.Supplier<List<AiConversationDTO>> queryFunction = invocation.getArgument(2);
             return queryFunction.get();
         });

         // 模拟数据库查询，返回顺序与预期相反
         List<AiConversation> conversationList = new ArrayList<>();
         conversationList.add(oldConversation);
         conversationList.add(conversation);
         conversationList.add(newConversation);
         when(aiConversationMapper.findByUserId(userId)).thenReturn(conversationList);

         // 执行查询
         List<AiConversationDTO> result = aiChatService.getUserConversations(userId);

         // 验证结果
         assertNotNull(result);
         assertEquals(3, result.size());

         // 验证排序：新对话应该在最前面
         assertEquals("new-session-id", result.get(0).getSessionId());
         assertEquals("test-session-id-123", result.get(1).getSessionId());
         assertEquals("old-session-id", result.get(2).getSessionId());

         // 验证数据库查询被调用
         verify(aiConversationMapper, times(1)).findByUserId(userId);
     }

     /**
      * 测试缓存删除：当删除会话时，确保相关缓存被清除
      */
     @Test
     void testCacheDeletionOnConversationRemoval() throws Exception {
         // 模拟互斥锁执行
         when(redisUtils.executeWithLock(
                 eq(RedisConstants.AI_CONVERSATION_LOCK_KEY + sessionId),
                 any()
         )).thenAnswer(invocation -> {
             // 调用实际的执行函数
             java.util.function.Supplier<Boolean> executeFunction = invocation.getArgument(1);
             return executeFunction.get();
         });

         // 模拟数据库查询和删除
         when(aiConversationMapper.findBySessionId(sessionId)).thenReturn(conversation);
         when(aiConversationMapper.deleteBySessionId(sessionId)).thenReturn(1);

         // 模拟缓存删除
         List<String> expectedKeys = java.util.Arrays.asList(
                 RedisConstants.AI_MESSAGE_KEY + sessionId,
                 RedisConstants.AI_CONVERSATION_KEY + sessionId,
                 RedisConstants.AI_CONVERSATION_USER_KEY + userId
         );
         doNothing().when(redisUtils).delete(expectedKeys);

         // 使用反射调用私有方法
         Method removeConversationMethod = AIChatServiceImpl.class.getDeclaredMethod("removeConversation", String.class);
         removeConversationMethod.setAccessible(true);
         boolean result = (boolean) removeConversationMethod.invoke(aiChatService, sessionId);

         // 验证结果
         assertTrue(result);

         // 验证数据库操作
         verify(aiConversationMapper, times(1)).findBySessionId(sessionId);
         verify(aiConversationMapper, times(1)).deleteBySessionId(sessionId);

         // 验证缓存删除
         verify(redisUtils, times(1)).delete(expectedKeys);
     }
}