package com.js.fruit_trade_system.dto;

import lombok.Data;
import java.util.List;
import java.util.Map;

/**
 * 批量图片文本相似度响应DTO
 */
@Data
public class BatchSimilarityResponseDTO {
    
    /**
     * 请求是否成功
     */
    private Boolean success;
    
    /**
     * 批量处理结果列表
     */
    private List<SimilarityResponseDTO> results;
    
    /**
     * 默认构造函数
     */
    public BatchSimilarityResponseDTO() {
        this.success = true;
        this.results = List.of();
        this.failedCount = 0;
        this.successCount = 0;
        this.totalCount = 0;
        this.summary = new SimilaritySummary();
    }
    
    /**
     * 构造函数
     * @param results 批量处理结果列表
     * @param processingTimeMs 批量处理耗时
     */
    public BatchSimilarityResponseDTO(List<SimilarityResponseDTO> results, Long processingTimeMs) {
        this.results = results;
        this.processingTimeMs = processingTimeMs;
        this.totalCount = results.size();
        this.successCount = (int) results.stream().filter(SimilarityResponseDTO::getSuccess).count();
        this.failedCount = totalCount - successCount;
        this.success = failedCount == 0;
        this.summary = new SimilaritySummary();
    }
    
    /**
     * 处理失败的任务数量
     */
    private Integer failedCount;
    
    /**
     * 处理成功的任务数量
     */
    private Integer successCount;
    
    /**
     * 总任务数量
     */
    private Integer totalCount;
    
    /**
     * 相似度统计摘要
     */
    private SimilaritySummary summary;
    
    /**
     * 批量处理耗时（毫秒）
     */
    private Long processingTimeMs;
    
    /**
     * 错误信息（如果整个批量请求失败）
     */
    private String error;
    
    /**
     * 原始响应（用于调试）
     */
    private Map<String, Object> rawResponse;
    
    /**
     * 相似度统计摘要内部类
     */
    @Data
    public static class SimilaritySummary {
        
        /**
         * 平均相似度百分比
         */
        private Double averageSimilarity;
        
        /**
         * 最高相似度百分比
         */
        private Double maxSimilarity;
        
        /**
         * 最低相似度百分比
         */
        private Double minSimilarity;
        
        /**
         * 相似度中位数
         */
        private Double medianSimilarity;
        
        /**
         * 相似度标准差
         */
        private Double standardDeviation;
        
        /**
         * 完全匹配的数量（相似度>=90%）
         */
        private Integer perfectMatchCount;
        
        /**
         * 高度相似的数量（相似度>=80%且<90%）
         */
        private Integer highSimilarityCount;
        
        /**
         * 部分相似的数量（相似度>=60%且<80%）
         */
        private Integer partialSimilarityCount;
        
        /**
         * 不相似的数量（相似度<60%）
         */
        private Integer lowSimilarityCount;
    }
}