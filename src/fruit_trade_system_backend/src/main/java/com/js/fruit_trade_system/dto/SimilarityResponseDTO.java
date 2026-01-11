package com.js.fruit_trade_system.dto;

import lombok.Data;
import java.util.Map;

/**
 * 图片文本相似度响应DTO
 */
@Data
public class SimilarityResponseDTO {
    
    /**
     * 请求是否成功
     */
    private Boolean success;
    
    /**
     * 相似度百分比
     */
    private Double similarityPercentage;
    
    /**
     * 相似度评价（如：完全匹配、高度相似、部分相似、不相似等）
     */
    private String similarityEvaluation;
    
    /**
     * 匹配失败原因（如果success为false）
     */
    private String error;
    
    /**
     * 详细分析结果
     */
    private String analysisResult;
    
    /**
     * 图片输入类型
     */
    private String imageInputType;
    
    /**
     * 输入的文本描述
     */
    private String textDescription;
    
    /**
     * 原始响应（用于调试）
     */
    private Map<String, Object> rawResponse;
    
    /**
     * 使用信息
     */
    private UsageInfo usage;
    
    /**
     * 使用信息内部类
     */
    @Data
    public static class UsageInfo {
        
        /**
         * 提示词令牌数
         */
        private Integer promptTokens;
        
        /**
         * 完成令牌数
         */
        private Integer completionTokens;
        
        /**
         * 总令牌数
         */
        private Integer totalTokens;
    }
    
    /**
     * 默认构造函数
     */
    public SimilarityResponseDTO() {
        this.success = true;
        this.similarityPercentage = 0.0;
    }
    
    /**
     * 构造函数
     * @param success 请求是否成功
     * @param similarityPercentage 相似度百分比
     */
    public SimilarityResponseDTO(Boolean success, Double similarityPercentage) {
        this.success = success;
        this.similarityPercentage = similarityPercentage;
    }
}