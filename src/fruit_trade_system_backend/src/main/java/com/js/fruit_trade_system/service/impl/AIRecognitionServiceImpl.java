package com.js.fruit_trade_system.service.impl;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.HashMap;
import java.util.Map;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.js.fruit_trade_system.dto.AnalysisDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.service.AIRecognitionService;
import org.springframework.stereotype.Service;

/**
 * 水果模型分析服务类
 */
@Service
public class AIRecognitionServiceImpl implements AIRecognitionService {

    // 中英文转换
    public static Map<String, String> Type = new HashMap<>() {{
        put("Apple", "苹果");
        put("Banana", "香蕉");
        put("Orange", "橙子");
        put("Grape", "葡萄");
        put("Watermelon", "西瓜");
        put("Strawberry", "草莓");
        put("Pineapple", "菠萝");
        put("Mango", "芒果");
        put("Pear", "梨");
        put("Peach", "桃子");
        put("Kiwi", "猕猴桃");
        put("Lemon", "柠檬");
        put("Cherry", "樱桃");
        put("Blueberry", "蓝莓");
        put("Pomegranate", "石榴");
        put("Dragon_Fruit", "火龙果");
        put("Durian", "榴莲");
        put("Cantaloupe", "哈密瓜");
        put("Lychee", "荔枝");
        put("Persimmon", "柿子");
        put("Coconut", "椰子");
        put("Avocado", "牛油果");
    }};


    @Override
    public AnalysisDTO analyseFruit(String imageUrl) {
        try {
            // 调用水果检测API的服务地址
            String detectionServiceUrl = "http://123.249.24.44:8000/api/v1/fruit/detect/url";
            
            // 使用try-with-resources创建HTTP客户端，确保资源正确释放
            try (HttpClient client = HttpClient.newHttpClient()) {
                // 构建请求体，匹配URLDetectionRequest结构
                String requestBody = String.format("{\"image_url\": \"%s\"}", imageUrl);
                
                HttpRequest request = HttpRequest.newBuilder()
                        .uri(URI.create(detectionServiceUrl))
                        .header("Content-Type", "application/json")
                        .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                        .timeout(Duration.ofSeconds(30))
                        .build();
                
                // 发送请求
                HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
                
                if (response.statusCode() == 200) {
                    // 解析返回的JSON，获取完整的水果识别结果
                    String responseBody = response.body();
                    ObjectMapper objectMapper = new ObjectMapper();
                    JsonNode jsonResponse = objectMapper.readTree(responseBody);
                    
                    // 检查返回体结构，匹配FruitRecognitionDTO
                    JsonNode fruits = jsonResponse.get("fruits");
                    JsonNode totalFruits = jsonResponse.get("totalFruits");
                    JsonNode timestamp = jsonResponse.get("timestamp");
                    
                    // 创建AnalysisDTO对象
                    AnalysisDTO analysisDTO = new AnalysisDTO();
                    
                    // 返回完整的JSON响应，包含fruits、totalFruits和timestamp
                    if (fruits != null && fruits.isArray()) {
                        // 如果有检测到的水果，设置type和quality
                        if (!fruits.isEmpty()) {
                            JsonNode firstFruit = fruits.get(0);
                            String fruitType = firstFruit.get("fruitType").asText();
                            String quality = firstFruit.has("quality") ? firstFruit.get("quality").asText() : "未知";
                            
                            analysisDTO.setType(Type.getOrDefault(fruitType, "未知水果"));
                            analysisDTO.setQuality(quality);
                        } else {
                            analysisDTO.setType("未知水果");
                            analysisDTO.setQuality("未知");
                        }
                    } else {
                        // 如果数据结构不符合预期，设置默认值
                        analysisDTO.setType("未知水果");
                        analysisDTO.setQuality("未知");
                    }
                    
                    return analysisDTO;
                } else {
                    throw new IOException("检测服务响应错误: " + response.statusCode() + " - " + response.body());
                }
            }
            
        } catch (IOException | InterruptedException e) {
            throw new BusinessException("调用AI识别服务失败: " + e.getMessage(), e);
        }
    }
}
