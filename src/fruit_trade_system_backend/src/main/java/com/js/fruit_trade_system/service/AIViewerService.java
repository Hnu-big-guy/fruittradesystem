package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.SimilarityRequestDTO;
import com.js.fruit_trade_system.dto.SimilarityResponseDTO;
import com.js.fruit_trade_system.dto.BatchSimilarityRequestDTO;
import com.js.fruit_trade_system.dto.BatchSimilarityResponseDTO;

public interface AIViewerService {
    
    /**
     * 获取图片与文本描述的相似度
     */
    SimilarityResponseDTO getImageTextSimilarity(SimilarityRequestDTO request);
    
    /**
     * 批量获取图片与文本描述的相似度
     */
    BatchSimilarityResponseDTO getBatchImageTextSimilarity(BatchSimilarityRequestDTO request);
    
    /**
     * 从base64字符串获取图片与文本描述的相似度
     */
    SimilarityResponseDTO getSimilarityFromBase64(String imageBase64, String textDescription);
    
    /**
     * 从URL获取图片与文本描述的相似度
     */
    SimilarityResponseDTO getSimilarityFromUrl(String imageUrl, String textDescription);
    
    /**
     * 从文件路径获取图片与文本描述的相似度
     */
    SimilarityResponseDTO getSimilarityFromFile(String filePath, String textDescription);
}