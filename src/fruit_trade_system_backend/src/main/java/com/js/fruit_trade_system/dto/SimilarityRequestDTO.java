package com.js.fruit_trade_system.dto;

import lombok.Data;

/**
 * 图片文本相似度请求DTO
 */
@Data
public class SimilarityRequestDTO {
    
    /**
     * 图片输入内容，可以是Base64字符串、URL或文件路径
     */
    private String imageInput;
    
    /**
     * 图片输入类型
     */
    private InputType inputType;
    
    /**
     * 文本描述
     */
    private String textDescription;
    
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
     * 图片输入类型枚举
     */
    public enum InputType {
        BASE64,
        URL,
        FILE_PATH
    }
    
    /**
     * 默认构造函数，默认输入类型为BASE64
     */
    public SimilarityRequestDTO() {
        this.inputType = InputType.BASE64;
    }
    
    /**
     * 构造函数
     * @param imageInput 图片输入内容
     * @param textDescription 文本描述
     */
    public SimilarityRequestDTO(String imageInput, String textDescription) {
        this.imageInput = imageInput;
        this.textDescription = textDescription;
        this.inputType = InputType.BASE64;
    }
    
    /**
     * 构造函数
     * @param imageInput 图片输入内容
     * @param inputType 图片输入类型
     * @param textDescription 文本描述
     */
    public SimilarityRequestDTO(String imageInput, InputType inputType, String textDescription) {
        this.imageInput = imageInput;
        this.inputType = inputType;
        this.textDescription = textDescription;
    }

}