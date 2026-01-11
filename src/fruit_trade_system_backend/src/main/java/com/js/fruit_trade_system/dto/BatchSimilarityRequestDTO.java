package com.js.fruit_trade_system.dto;

import lombok.Data;
import java.util.List;

/**
 * 批量图片文本相似度请求DTO
 */
@Data
public class BatchSimilarityRequestDTO {
    
    /**
     * 图片输入内容列表，可以是Base64字符串、URL或文件路径
     */
    private List<String> imageInputs;
    
    /**
     * 文本描述列表
     */
    private List<String> textDescriptions;
    
    /**
     * 是否使用流式响应
     */
    private Boolean stream;
    
    /**
     * 温度参数
     */
    private Float temperature;
    
    /**
     * 最大令牌数
     */
    private Integer maxTokens;
    
    /**
     * 默认构造函数
     */
    public BatchSimilarityRequestDTO() {
        this.stream = false;
        this.temperature = 0.7f;
        this.maxTokens = 1000;
    }
    
    /**
     * 构造函数
     * @param imageInputs 图片输入内容列表
     * @param textDescriptions 文本描述列表
     */
    public BatchSimilarityRequestDTO(List<String> imageInputs, List<String> textDescriptions) {
        this.imageInputs = imageInputs;
        this.textDescriptions = textDescriptions;
        this.stream = false;
        this.temperature = 0.7f;
        this.maxTokens = 1000;
    }
    
    /**
     * 构造函数
     * @param imageInputs 图片输入内容列表
     * @param textDescriptions 文本描述列表
     * @param temperature 温度参数
     * @param maxTokens 最大令牌数
     */
    public BatchSimilarityRequestDTO(List<String> imageInputs, List<String> textDescriptions, Float temperature, Integer maxTokens) {
        this.imageInputs = imageInputs;
        this.textDescriptions = textDescriptions;
        this.stream = false;
        this.temperature = temperature;
        this.maxTokens = maxTokens;
    }
}