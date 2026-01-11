package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AnalysisDTO;

/**
 * 模型Service接口
 */
public interface AIRecognitionService {

    /**
     * 调用模型分析服务
     */
    AnalysisDTO analyseFruit(String imageUrl);
}
