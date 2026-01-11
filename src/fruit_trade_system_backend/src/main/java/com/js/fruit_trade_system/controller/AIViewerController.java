package com.js.fruit_trade_system.controller;

import java.io.IOException;
import java.util.Base64;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.js.fruit_trade_system.dto.SimilarityRequestDTO;
import com.js.fruit_trade_system.dto.SimilarityResponseDTO;
import com.js.fruit_trade_system.service.AIViewerService;

import lombok.extern.slf4j.Slf4j;

/**
 * AI图片文本相似度分析控制器
 */
@Slf4j
@RestController
@RequestMapping("/ai_viewer")
public class AIViewerController {

    private final AIViewerService aiViewerService;

    public AIViewerController(AIViewerService aiViewerService) {
        this.aiViewerService = aiViewerService;
    }

    /**
     * 获取图片与文本描述的相似度
     * 支持Base64字符串或URL形式的图片输入
     */
    @PostMapping("/similarity")
    public ResponseEntity<SimilarityResponseDTO> getImageTextSimilarity(@RequestBody SimilarityRequestDTO request) {
        log.info("收到图片文本相似度请求，输入类型: {}", request.getInputType());
        try {
            SimilarityResponseDTO response = aiViewerService.getImageTextSimilarity(request);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            log.error("处理图片文本相似度请求时出错", e);
            SimilarityResponseDTO errorResponse = new SimilarityResponseDTO();
            errorResponse.setSuccess(false);
            errorResponse.setError("处理请求时出错: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
        }
    }

    /**
     * 通过Base64字符串获取图片与文本描述的相似度
     */
    /*
    @PostMapping("/similarity/base64")
    public ResponseEntity<SimilarityResponseDTO> getSimilarityFromBase64(
            @RequestParam("imageBase64") String imageBase64,
            @RequestParam("textDescription") String textDescription) {
        log.info("收到Base64图片相似度请求");
        try {
            SimilarityResponseDTO response = aiViewerService.getSimilarityFromBase64(imageBase64, textDescription);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            log.error("处理Base64图片相似度请求时出错", e);
            SimilarityResponseDTO errorResponse = new SimilarityResponseDTO();
            errorResponse.setSuccess(false);
            errorResponse.setError("处理请求时出错: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
        }
    }
    */

    /**
     * 通过URL获取图片与文本描述的相似度
     */
    @PostMapping("/similarity/url")
    public ResponseEntity<SimilarityResponseDTO> getSimilarityFromUrl(
            @RequestParam("imageUrl") String imageUrl,
            @RequestParam("textDescription") String textDescription) {
        log.info("收到URL图片相似度请求，图片URL: {}", imageUrl);
        try {
            SimilarityResponseDTO response = aiViewerService.getSimilarityFromUrl(imageUrl, textDescription);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            log.error("处理URL图片相似度请求时出错", e);
            SimilarityResponseDTO errorResponse = new SimilarityResponseDTO();
            errorResponse.setSuccess(false);
            errorResponse.setError("处理请求时出错: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
        }
    }

    /**
     * 通过文件上传获取图片与文本描述的相似度
     */
    /*
    @PostMapping("/similarity/upload")
    public ResponseEntity<SimilarityResponseDTO> getSimilarityFromUpload(
            @RequestParam("imageFile") MultipartFile imageFile,
            @RequestParam("textDescription") String textDescription) {
        log.info("收到文件上传图片相似度请求，文件名: {}", imageFile.getOriginalFilename());
        try {
            // 将上传的文件转换为Base64字符串
            byte[] fileBytes = imageFile.getBytes();
            String imageBase64 = Base64.getEncoder().encodeToString(fileBytes);
            
            SimilarityResponseDTO response = aiViewerService.getSimilarityFromBase64(imageBase64, textDescription);
            return ResponseEntity.ok(response);
        } catch (IOException e) {
            log.error("读取上传文件时出错", e);
            SimilarityResponseDTO errorResponse = new SimilarityResponseDTO();
            errorResponse.setSuccess(false);
            errorResponse.setError("读取上传文件时出错: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(errorResponse);
        } catch (Exception e) {
            log.error("处理文件上传图片相似度请求时出错", e);
            SimilarityResponseDTO errorResponse = new SimilarityResponseDTO();
            errorResponse.setSuccess(false);
            errorResponse.setError("处理请求时出错: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
        }
    }
    */
}