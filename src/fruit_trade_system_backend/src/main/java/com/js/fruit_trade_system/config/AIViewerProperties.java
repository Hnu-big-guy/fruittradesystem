package com.js.fruit_trade_system.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;
import org.springframework.validation.annotation.Validated;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
@Component
@Validated
@ConfigurationProperties(prefix = "ai.viewer")
public class AIViewerProperties {
    
    @NotBlank(message = "API Key不能为空")
    private String apiKey;
    
    @NotBlank(message = "Model ID不能为空")
    private String modelId;
    
    @NotBlank(message = "Base URL不能为空")
    private String baseUrl;
    
    private Integer connectTimeout = 30000;
    private Integer readTimeout = 60000;
    private Integer maxConnections = 20;
    private Integer maxPerRoute = 10;
    
    private Float defaultTemperature = 0.3f;
    private Integer defaultMaxTokens = 512;
    
    private Double similarityThresholdHigh = 80.0;
    private Double similarityThresholdMedium = 50.0;
}