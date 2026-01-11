// 主服务类（拆分后）
package com.js.fruit_trade_system.service.impl;

import java.io.IOException;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.impl.conn.PoolingHttpClientConnectionManager;
import org.apache.http.util.EntityUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.js.fruit_trade_system.config.AIViewerProperties;
import com.js.fruit_trade_system.dto.BatchSimilarityRequestDTO;
import com.js.fruit_trade_system.dto.BatchSimilarityResponseDTO;
import com.js.fruit_trade_system.dto.SimilarityRequestDTO;
import com.js.fruit_trade_system.dto.SimilarityResponseDTO;
import com.js.fruit_trade_system.service.AIViewerService;
import com.js.fruit_trade_system.util.AIViewerConstants;

import jakarta.annotation.PostConstruct;
import jakarta.annotation.PreDestroy;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AIViewerServiceImpl implements AIViewerService {

    @Autowired
    private AIViewerProperties aiViewerProperties;

    private final ObjectMapper objectMapper;
    private CloseableHttpClient httpClient;

    public AIViewerServiceImpl(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    @PostConstruct
    public void init() {
        log.info("初始化AIViewerService，Base URL: {}", aiViewerProperties.getBaseUrl());

        PoolingHttpClientConnectionManager connectionManager = new PoolingHttpClientConnectionManager();
        connectionManager.setMaxTotal(aiViewerProperties.getMaxConnections());
        connectionManager.setDefaultMaxPerRoute(aiViewerProperties.getMaxPerRoute());

        this.httpClient = HttpClients.custom()
            .setConnectionManager(connectionManager)
            .build();
    }

    @PreDestroy
    public void destroy() {
        try {
            if (httpClient != null) {
                httpClient.close();
            }
        } catch (IOException e) {
            log.error("关闭HTTP客户端时出错", e);
        }
    }

    @Override
    public SimilarityResponseDTO getImageTextSimilarity(SimilarityRequestDTO request) {
        log.debug("处理图片文本相似度请求: {}", request);

        try {
            String imageBase64 = prepareImageData(request.getImageInput(), request.getInputType());
            Map<String, Object> requestBody = createRequestBody(imageBase64, request);
            String responseJson = sendRequest(requestBody);
            log.debug("AI API响应: {}", responseJson);

            SimilarityResponseDTO response = parseSimilarityResponse(responseJson);
            response.setTextDescription(request.getTextDescription());
            response.setImageInputType(request.getInputType().toString());

            return response;
        } catch (IOException e) {
            log.error("处理图片文本相似度请求时出错: {}", e.getMessage(), e);
            return createErrorResponse("处理请求时出错: " + e.getMessage());
        } catch (Exception e) {
            log.error("获取图片文本相似度时发生未知错误: {}", e.getMessage(), e);
            return createErrorResponse("获取相似度时发生未知错误: " + e.getMessage());
        }
    }

    private Map<String, Object> createRequestBody(String imageBase64, SimilarityRequestDTO request) {
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("model", aiViewerProperties.getModelId());
        requestBody.put("temperature", getTemperature(request));
        requestBody.put("max_tokens", getMaxTokens(request));
        requestBody.put("messages", createMessages(imageBase64, request));
        requestBody.put("stream", request.getStream() != null ? request.getStream() : false);
        return requestBody;
    }

    private Float getTemperature(SimilarityRequestDTO request) {
        return request.getTemperature() != null ? request.getTemperature() : aiViewerProperties.getDefaultTemperature();
    }

    private Integer getMaxTokens(SimilarityRequestDTO request) {
        return request.getMaxTokens() != null ? request.getMaxTokens() : aiViewerProperties.getDefaultMaxTokens();
    }

    private List<Map<String, Object>> createMessages(String imageBase64, SimilarityRequestDTO request) {
        List<Map<String, Object>> messages = new ArrayList<>();
        Map<String, Object> message = new HashMap<>();
        message.put("role", "user");
        message.put("content", createContentItems(imageBase64, request));
        messages.add(message);
        return messages;
    }

    private List<Map<String, Object>> createContentItems(String imageBase64, SimilarityRequestDTO request) {
        List<Map<String, Object>> content = new ArrayList<>();
        content.add(createImageContent(imageBase64));
        content.add(createTextContent(request));
        return content;
    }

    private Map<String, Object> createImageContent(String imageBase64) {
        Map<String, Object> imageContent = new HashMap<>();
        imageContent.put("type", "image_url");
        Map<String, String> imageUrl = new HashMap<>();
        imageUrl.put("url", AIViewerConstants.IMAGE_DATA_PREFIX + imageBase64);
        imageContent.put("image_url", imageUrl);
        return imageContent;
    }

    private Map<String, Object> createTextContent(SimilarityRequestDTO request) {
        Map<String, Object> textContent = new HashMap<>();
        textContent.put("type", "text");
        textContent.put("text", buildPromptText(request.getTextDescription()));
        return textContent;
    }

    private String buildPromptText(String textDescription) {
        return "请严格按照以下要求分析图片与描述的相似度：\n" +
            "1. 先描述图片内容\n" +
            "2. 然后比较图片内容与描述的相似度\n" +
            "3. 最后必须返回一个0-100的相似度百分比数字\n" +
            "描述：" + textDescription + "\n" +
            "输出格式：\n" +
            "图片描述：[你的描述]\n" +
            "相似度分析：[你的分析]\n" +
            "相似度百分比：XX.X%";
    }

    @Override
    public BatchSimilarityResponseDTO getBatchImageTextSimilarity(BatchSimilarityRequestDTO request) {
        log.debug("处理批量图片文本相似度请求，共 {} 个任务", request.getImageInputs().size());

        long startTime = System.currentTimeMillis();
        BatchSimilarityResponseDTO response = new BatchSimilarityResponseDTO();
        response.setSuccess(true);
        response.setTotalCount(request.getImageInputs().size());

        List<SimilarityResponseDTO> results = processBatchRequests(request);

        response.setResults(results);
        response.setSuccessCount((int) results.stream().filter(SimilarityResponseDTO::getSuccess).count());
        response.setFailedCount(response.getTotalCount() - response.getSuccessCount());
        response.setSummary(calculateSummary(results));
        response.setProcessingTimeMs(System.currentTimeMillis() - startTime);

        return response;
    }

    private List<SimilarityResponseDTO> processBatchRequests(BatchSimilarityRequestDTO request) {
        List<SimilarityResponseDTO> results = new ArrayList<>();

        for (int i = 0; i < request.getImageInputs().size(); i++) {
            try {
                SimilarityRequestDTO singleRequest = createSingleRequest(request, i);
                SimilarityResponseDTO result = getImageTextSimilarity(singleRequest);
                results.add(result);
            } catch (Exception e) {
                log.error("处理第 {} 个批量任务时出错: {}", i, e.getMessage(), e);
                results.add(createErrorResponse("处理批量任务时出错: " + e.getMessage()));
            }
        }

        return results;
    }

    private SimilarityRequestDTO createSingleRequest(BatchSimilarityRequestDTO batchRequest, int index) {
        SimilarityRequestDTO singleRequest = new SimilarityRequestDTO();
        singleRequest.setImageInput(batchRequest.getImageInputs().get(index));
        singleRequest.setInputType(SimilarityRequestDTO.InputType.BASE64);
        singleRequest.setTextDescription(batchRequest.getTextDescriptions().get(index));
        singleRequest.setStream(false);
        singleRequest.setTemperature(batchRequest.getTemperature());
        singleRequest.setMaxTokens(batchRequest.getMaxTokens());
        return singleRequest;
    }

    @Override
    public SimilarityResponseDTO getSimilarityFromBase64(String imageBase64, String textDescription) {
        SimilarityRequestDTO request = createSimilarityRequest(
            imageBase64,
            SimilarityRequestDTO.InputType.BASE64,
            textDescription
        );
        return getImageTextSimilarity(request);
    }

    @Override
    public SimilarityResponseDTO getSimilarityFromUrl(String imageUrl, String textDescription) {
        SimilarityRequestDTO request = createSimilarityRequest(
            imageUrl,
            SimilarityRequestDTO.InputType.URL,
            textDescription
        );
        return getImageTextSimilarity(request);
    }

    @Override
    public SimilarityResponseDTO getSimilarityFromFile(String filePath, String textDescription) {
        SimilarityRequestDTO request = createSimilarityRequest(
            filePath,
            SimilarityRequestDTO.InputType.FILE_PATH,
            textDescription
        );
        return getImageTextSimilarity(request);
    }

    private SimilarityRequestDTO createSimilarityRequest(String input,
                                                         SimilarityRequestDTO.InputType inputType,
                                                         String textDescription) {
        SimilarityRequestDTO request = new SimilarityRequestDTO();
        request.setImageInput(input);
        request.setInputType(inputType);
        request.setTextDescription(textDescription);
        return request;
    }

    private String prepareImageData(String imageInput, SimilarityRequestDTO.InputType inputType) throws IOException {
        log.debug("准备图片数据，输入类型: {}", inputType);

        switch (inputType) {
            case BASE64:
                return handleBase64Input(imageInput);
            case URL:
                return handleUrlInput(imageInput);
            case FILE_PATH:
                return handleFilePathInput(imageInput);
            default:
                throw new IllegalArgumentException("不支持的输入类型: " + inputType);
        }
    }

    private String handleBase64Input(String imageInput) {
        return imageInput;
    }

    private String handleUrlInput(String imageUrl) throws IOException {
        try (var inputStream = new URL(imageUrl).openStream()) {
            return Base64.getEncoder().encodeToString(inputStream.readAllBytes());
        }
    }

    private String handleFilePathInput(String filePath) throws IOException {
        Path path = Paths.get(filePath);
        if (!Files.exists(path)) {
            throw new IOException("文件不存在: " + filePath);
        }
        return Base64.getEncoder().encodeToString(Files.readAllBytes(path));
    }

    private String sendRequest(Map<String, Object> requestBody) throws IOException {
        log.debug("发送请求到AI API: {}", aiViewerProperties.getBaseUrl());

        HttpPost postRequest = createHttpPostRequest(requestBody);

        try (CloseableHttpResponse response = httpClient.execute(postRequest)) {
            return handleHttpResponse(response);
        }
    }

    private HttpPost createHttpPostRequest(Map<String, Object> requestBody) throws IOException {
        // 直接使用base_url，因为它已经包含了完整的API路径
        HttpPost postRequest = new HttpPost(aiViewerProperties.getBaseUrl());
        postRequest.setHeader("Content-Type", AIViewerConstants.CONTENT_TYPE);
        postRequest.setHeader("Authorization", AIViewerConstants.AUTHORIZATION_PREFIX + aiViewerProperties.getApiKey());

        String jsonBody = objectMapper.writeValueAsString(requestBody);
        log.debug("请求体: {}", jsonBody);

        postRequest.setEntity(new StringEntity(jsonBody, AIViewerConstants.ENCODING));
        return postRequest;
    }

    private String handleHttpResponse(CloseableHttpResponse response) throws IOException {
        int statusCode = response.getStatusLine().getStatusCode();
        String responseText = EntityUtils.toString(response.getEntity(), AIViewerConstants.ENCODING);

        if (statusCode != 200) {
            log.error("AI API请求失败，状态码: {}, 响应: {}", statusCode, responseText);
            throw new IOException("AI API请求失败: " + statusCode + " - " + responseText);
        }

        return responseText;
    }

    private SimilarityResponseDTO parseSimilarityResponse(String responseJson) throws IOException {
        SimilarityResponseDTO response = new SimilarityResponseDTO();
        response.setSuccess(true);
        response.setRawResponse(objectMapper.readValue(responseJson, Map.class));

        try {
            extractResponseData(response);
        } catch (Exception e) {
            log.error("解析相似度响应时出错: {}", e.getMessage(), e);
            response.setSuccess(false);
            response.setError("解析响应时出错: " + e.getMessage());
        }

        return response;
    }

    private void extractResponseData(SimilarityResponseDTO response) {
        Map<?, ?> responseMap = response.getRawResponse();

        extractChoicesData(response, responseMap);
        extractUsageData(response, responseMap);
    }

    private void extractChoicesData(SimilarityResponseDTO response, Map<?, ?> responseMap) {
        List<?> choices = (List<?>) responseMap.get("choices");

        if (choices != null && !choices.isEmpty()) {
            Map<?, ?> choice = (Map<?, ?>) choices.get(0);
            Map<?, ?> message = (Map<?, ?>) choice.get("message");
            String content = (String) message.get("content");
            response.setAnalysisResult(content);

            Double similarityPercentage = extractSimilarityPercentage(content);
            response.setSimilarityPercentage(similarityPercentage);

            response.setSimilarityEvaluation(evaluateSimilarity(similarityPercentage, content));
        }
    }

    private void extractUsageData(SimilarityResponseDTO response, Map<?, ?> responseMap) {
        Map<?, ?> usageMap = (Map<?, ?>) responseMap.get("usage");

        if (usageMap != null) {
            SimilarityResponseDTO.UsageInfo usageInfo = new SimilarityResponseDTO.UsageInfo();
            usageInfo.setPromptTokens(((Number) usageMap.get("prompt_tokens")).intValue());
            usageInfo.setCompletionTokens(((Number) usageMap.get("completion_tokens")).intValue());
            usageInfo.setTotalTokens(((Number) usageMap.get("total_tokens")).intValue());
            response.setUsage(usageInfo);
        }
    }

    private Double extractSimilarityPercentage(String content) {
        if (content == null) {
            return 0.0;
        }

        Double percentage = extractPercentageFromPatterns(content);
        if (percentage != null) {
            return percentage;
        }

        return estimateSimilarityFromKeywords(content);
    }

    private Double extractPercentageFromPatterns(String content) {
        for (Pattern pattern : AIViewerConstants.SIMILARITY_PATTERNS) {
            Matcher matcher = pattern.matcher(content);
            if (matcher.find()) {
                try {
                    return Double.parseDouble(matcher.group(1));
                } catch (NumberFormatException e) {
                    log.warn("解析相似度百分比失败: {}", matcher.group(1), e);
                }
            }
        }
        return null;
    }

    private Double estimateSimilarityFromKeywords(String content) {
        if (content == null) {
            return 0.0;
        }

        if (containsAnyKeyword(content, AIViewerConstants.POSITIVE_KEYWORDS)) {
            return 90.0;
        }

        if (containsAnyKeyword(content, AIViewerConstants.MODERATE_KEYWORDS)) {
            return 70.0;
        }

        if (containsAnyKeyword(content, AIViewerConstants.NEGATIVE_KEYWORDS)) {
            return 30.0;
        }

        return 50.0;
    }

    private boolean containsAnyKeyword(String content, List<String> keywords) {
        for (String keyword : keywords) {
            if (content.contains(keyword)) {
                return true;
            }
        }
        return false;
    }

    private String evaluateSimilarity(Double similarityPercentage, String content) {
        if (similarityPercentage >= aiViewerProperties.getSimilarityThresholdHigh()) {
            return "完全匹配";
        } else if (similarityPercentage >= aiViewerProperties.getSimilarityThresholdMedium()) {
            return "高度相似";
        } else {
            return "部分相似";
        }
    }

    private SimilarityResponseDTO createErrorResponse(String errorMessage) {
        SimilarityResponseDTO response = new SimilarityResponseDTO();
        response.setSuccess(false);
        response.setError(errorMessage);
        response.setSimilarityPercentage(0.0);
        response.setSimilarityEvaluation("不相似");
        return response;
    }

    private BatchSimilarityResponseDTO.SimilaritySummary calculateSummary(List<SimilarityResponseDTO> results) {
        List<SimilarityResponseDTO> validResults = filterValidResults(results);

        if (validResults.isEmpty()) {
            return createEmptySummary();
        }

        return calculateStatisticsSummary(validResults);
    }

    private List<SimilarityResponseDTO> filterValidResults(List<SimilarityResponseDTO> results) {
        return results.stream()
            .filter(SimilarityResponseDTO::getSuccess)
            .filter(r -> r.getSimilarityPercentage() != null)
            .collect(Collectors.toList());
    }

    private BatchSimilarityResponseDTO.SimilaritySummary createEmptySummary() {
        BatchSimilarityResponseDTO.SimilaritySummary summary = new BatchSimilarityResponseDTO.SimilaritySummary();
        summary.setAverageSimilarity(0.0);
        summary.setMaxSimilarity(0.0);
        summary.setMinSimilarity(0.0);
        summary.setMedianSimilarity(0.0);
        summary.setStandardDeviation(0.0);
        summary.setPerfectMatchCount(0);
        summary.setHighSimilarityCount(0);
        summary.setPartialSimilarityCount(0);
        summary.setLowSimilarityCount(0);
        return summary;
    }

    private BatchSimilarityResponseDTO.SimilaritySummary calculateStatisticsSummary(List<SimilarityResponseDTO> validResults) {
        List<Double> similarities = extractSortedSimilarities(validResults);

        int n = similarities.size();
        Double average = calculateAverage(similarities);
        Double max = similarities.get(n - 1);
        Double min = similarities.get(0);
        Double median = calculateMedian(similarities, n);
        Double standardDeviation = calculateStandardDeviation(similarities, average);

        return createSummaryWithStatistics(similarities, average, max, min, median, standardDeviation);
    }

    private List<Double> extractSortedSimilarities(List<SimilarityResponseDTO> validResults) {
        return validResults.stream()
            .map(SimilarityResponseDTO::getSimilarityPercentage)
            .sorted()
            .collect(Collectors.toList());
    }

    private Double calculateAverage(List<Double> similarities) {
        return similarities.stream().mapToDouble(Double::doubleValue).average().orElse(0.0);
    }

    private Double calculateMedian(List<Double> similarities, int n) {
        if (n % 2 == 0) {
            return (similarities.get(n / 2 - 1) + similarities.get(n / 2)) / 2;
        } else {
            return similarities.get(n / 2);
        }
    }

    private Double calculateStandardDeviation(List<Double> similarities, Double average) {
        Double variance = similarities.stream()
            .mapToDouble(s -> Math.pow(s - average, 2))
            .average()
            .orElse(0.0);
        return Math.sqrt(variance);
    }

    private BatchSimilarityResponseDTO.SimilaritySummary createSummaryWithStatistics(
        List<Double> similarities,
        Double average,
        Double max,
        Double min,
        Double median,
        Double standardDeviation) {

        BatchSimilarityResponseDTO.SimilaritySummary summary = new BatchSimilarityResponseDTO.SimilaritySummary();
        summary.setAverageSimilarity(average);
        summary.setMaxSimilarity(max);
        summary.setMinSimilarity(min);
        summary.setMedianSimilarity(median);
        summary.setStandardDeviation(standardDeviation);

        setSimilarityCategoryCounts(summary, similarities);

        return summary;
    }

    private void setSimilarityCategoryCounts(BatchSimilarityResponseDTO.SimilaritySummary summary, List<Double> similarities) {
        long perfectMatchCount = countMatchesInRange(similarities, 90.0, 100.0);
        long highSimilarityCount = countMatchesInRange(similarities, 80.0, 90.0);
        long partialSimilarityCount = countMatchesInRange(similarities, 60.0, 80.0);
        long lowSimilarityCount = countMatchesInRange(similarities, 0.0, 60.0);

        summary.setPerfectMatchCount((int) perfectMatchCount);
        summary.setHighSimilarityCount((int) highSimilarityCount);
        summary.setPartialSimilarityCount((int) partialSimilarityCount);
        summary.setLowSimilarityCount((int) lowSimilarityCount);
    }

    private long countMatchesInRange(List<Double> similarities, double min, double max) {
        return similarities.stream()
            .filter(s -> s >= min && s < max)
            .count();
    }
}