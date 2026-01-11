package com.js.fruit_trade_system.dto;

import lombok.Data;

@Data
public class AnalysisDTO {

    // 水果类型
    private String type;

    // 水果质量层级
    private String quality;

    // 图文匹配结果
    private String consistency;
}
