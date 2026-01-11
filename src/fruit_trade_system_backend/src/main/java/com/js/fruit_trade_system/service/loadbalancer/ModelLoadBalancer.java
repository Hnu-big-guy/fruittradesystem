// ModelLoadBalancer.java
package com.js.fruit_trade_system.service.loadbalancer;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.ConcurrentHashMap;

@Slf4j
@Component
public class ModelLoadBalancer {

  private final List<String> availableModels;
  private final AtomicInteger currentIndex = new AtomicInteger(0);
  private final ConcurrentHashMap<String, ModelStats> modelStats = new ConcurrentHashMap<>();

  public enum LoadBalanceStrategy {
    ROUND_ROBIN,
    RANDOM,
    WEIGHTED
  }

  private LoadBalanceStrategy strategy = LoadBalanceStrategy.ROUND_ROBIN;

  public ModelLoadBalancer(List<String> models) {
    this.availableModels = new CopyOnWriteArrayList<>(models);
    // 初始化模型统计
    for (String model : models) {
      modelStats.put(model, new ModelStats());
    }
    log.info("模型负载均衡器初始化完成，可用模型: {}", availableModels);
  }

  public void setStrategy(LoadBalanceStrategy strategy) {
    this.strategy = strategy;
  }

  public LoadBalanceStrategy getStrategy() {
    return strategy;
  }

  /**
   * 获取下一个可用模型
   */
  public String getNextModel() {
    if (availableModels.isEmpty()) {
      throw new IllegalStateException("没有可用的AI模型");
    }

    switch (strategy) {
      case ROUND_ROBIN:
        return getRoundRobinModel();
      case RANDOM:
        return getRandomModel();
      case WEIGHTED:
        return getWeightedModel();
      default:
        return getRoundRobinModel();
    }
  }

  /**
   * 轮询策略
   */
  private String getRoundRobinModel() {
    int index = currentIndex.getAndUpdate(i -> (i + 1) % availableModels.size());
    String model = availableModels.get(index);
    modelStats.get(model).incrementRequests();
    return model;
  }

  /**
   * 随机策略
   */
  private String getRandomModel() {
    int index = (int) (Math.random() * availableModels.size());
    String model = availableModels.get(index);
    modelStats.get(model).incrementRequests();
    return model;
  }

  /**
   * 加权策略（基于响应时间和成功率）
   */
  private String getWeightedModel() {
    if (availableModels.size() == 1) {
      String model = availableModels.get(0);
      modelStats.get(model).incrementRequests();
      return model;
    }

    double totalWeight = 0;
    double[] weights = new double[availableModels.size()];
    String[] models = availableModels.toArray(new String[0]);

    // 计算每个模型的权重
    for (int i = 0; i < models.length; i++) {
      ModelStats stats = modelStats.get(models[i]);
      double weight = calculateWeight(stats);
      weights[i] = weight;
      totalWeight += weight;
    }

    // 如果所有模型权重都为0（可能都没有调用过），使用轮询
    if (totalWeight == 0) {
      return getRoundRobinModel();
    }

    // 根据权重随机选择模型
    double random = Math.random() * totalWeight;
    double cumulativeWeight = 0;

    for (int i = 0; i < models.length; i++) {
      cumulativeWeight += weights[i];
      if (random <= cumulativeWeight) {
        modelStats.get(models[i]).incrementRequests();
        return models[i];
      }
    }

    // 兜底返回，防止异常
    String model = models[0];
    modelStats.get(model).incrementRequests();
    return model;
  }

  /**
   * 根据模型性能计算权重
   * 权重基于：
   * 1. 成功率（占60%权重）
   * 2. 响应时间（占40%权重）
   */
  private double calculateWeight(ModelStats stats) {
    double successRateWeight = 0.6;
    double responseTimeWeight = 0.4;

    // 基础权重
    double baseWeight = 1.0;

    // 成功率权重（越高越好）
    double successRate = stats.getSuccessRate();
    double successComponent = successRate * successRateWeight * baseWeight;

    // 响应时间权重（越快越好，这里使用倒数，并设置一个合理的基准时间）
    long avgResponseTime = stats.getAverageResponseTime();
    long baseResponseTime = 1000; // 1秒作为基准
    double responseTimeComponent = responseTimeWeight * baseWeight;

    if (avgResponseTime > 0) {
      // 使用对数变换来平滑响应时间的影响，避免极端值主导
      double normalizedTime = (double) avgResponseTime / baseResponseTime;
      responseTimeComponent = responseTimeWeight * baseWeight / Math.max(0.1, normalizedTime);
    }

    // 综合权重
    double totalWeight = successComponent + responseTimeComponent;

    // 添加最小权重保障，避免某些模型永远不被调用
    double minWeight = baseWeight * 0.1;
    return Math.max(totalWeight, minWeight);
  }

  /**
   * 报告模型调用结果
   */
  public void reportModelResult(String model, boolean success, long responseTime) {
    ModelStats stats = modelStats.get(model);
    if (stats != null) {
      if (success) {
        stats.recordSuccess(responseTime);
      } else {
        stats.recordFailure();
      }
    }
  }

  /**
   * 移除故障模型
   */
  public void markModelUnhealthy(String model) {
    availableModels.remove(model);
    log.warn("模型标记为不可用: {}", model);
  }

  /**
   * 恢复模型
   */
  public void markModelHealthy(String model) {
    if (!availableModels.contains(model)) {
      availableModels.add(model);
      log.info("模型恢复可用: {}", model);
    }
  }

  /**
   * 获取模型统计信息
   */
  public ConcurrentHashMap<String, ModelStats> getModelStats() {
    return new ConcurrentHashMap<>(modelStats);
  }

  /**
   * 获取可用模型数量
   */
  public int getAvailableModelCount() {
    return availableModels.size();
  }

  /**
   * 获取所有模型列表
   */
  public List<String> getAllModels() {
    return new CopyOnWriteArrayList<>(availableModels);
  }

  /**
   * 模型统计类
   */
  public static class ModelStats {
    private final AtomicInteger totalRequests = new AtomicInteger(0);
    private final AtomicInteger successfulRequests = new AtomicInteger(0);
    private final AtomicInteger failedRequests = new AtomicInteger(0);
    private volatile long totalResponseTime = 0;
    private volatile long lastResponseTime = 0;

    public void incrementRequests() {
      totalRequests.incrementAndGet();
    }

    public void recordSuccess(long responseTime) {
      successfulRequests.incrementAndGet();
      totalResponseTime += responseTime;
      lastResponseTime = responseTime;
    }

    public void recordFailure() {
      failedRequests.incrementAndGet();
    }

    public double getSuccessRate() {
      int total = totalRequests.get();
      return total > 0 ? (double) successfulRequests.get() / total : 0.0;
    }

    public long getAverageResponseTime() {
      int successCount = successfulRequests.get();
      return successCount > 0 ? totalResponseTime / successCount : 0;
    }

    // Getters
    public int getTotalRequests() { return totalRequests.get(); }
    public int getSuccessfulRequests() { return successfulRequests.get(); }
    public int getFailedRequests() { return failedRequests.get(); }
    public long getLastResponseTime() { return lastResponseTime; }
  }
}