package com.js.fruit_trade_system.config;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class AIViewerPropertiesTest {

    @Autowired
    private AIViewerProperties aiViewerProperties;

    @Test
    public void testApiKeyReading() {
        // 获取API Key
        String apiKey = aiViewerProperties.getApiKey();
        
        // 只打印API Key的前3位，保护敏感信息
        String maskedApiKey = apiKey != null && apiKey.length() >= 3 ? apiKey.substring(0, 3) + "***" : "null";
        System.out.println("读取到的API Key: " + maskedApiKey);
        
        // 验证API Key不为空
        assertNotNull(apiKey, "API Key不应为空");
        
        // 验证API Key长度合理（避免使用默认的短key）
        assertTrue(apiKey.length() > 10, "API Key长度应大于10个字符");
    }

    @Test
    public void testAllPropertiesReading() {
        // 测试所有配置项是否都能正确读取
        String apiKey = aiViewerProperties.getApiKey();
        String maskedApiKey = apiKey != null && apiKey.length() >= 3 ? apiKey.substring(0, 3) + "***" : "null";
        
        System.out.println("AI Viewer配置项:");
        System.out.println("API Key: " + maskedApiKey);
        System.out.println("Model ID: " + aiViewerProperties.getModelId());
        System.out.println("Base URL: " + aiViewerProperties.getBaseUrl());
        System.out.println("Connect Timeout: " + aiViewerProperties.getConnectTimeout());
        System.out.println("Read Timeout: " + aiViewerProperties.getReadTimeout());
        System.out.println("Max Connections: " + aiViewerProperties.getMaxConnections());
        System.out.println("Max Per Route: " + aiViewerProperties.getMaxPerRoute());
        System.out.println("Default Temperature: " + aiViewerProperties.getDefaultTemperature());
        System.out.println("Default Max Tokens: " + aiViewerProperties.getDefaultMaxTokens());
        System.out.println("Similarity Threshold High: " + aiViewerProperties.getSimilarityThresholdHigh());
        System.out.println("Similarity Threshold Medium: " + aiViewerProperties.getSimilarityThresholdMedium());
        
        // 验证所有核心配置项不为空
        assertNotNull(aiViewerProperties.getApiKey());
        assertNotNull(aiViewerProperties.getModelId());
        assertNotNull(aiViewerProperties.getBaseUrl());
    }
}