// 新增常量类
package com.js.fruit_trade_system.util;

import java.util.Arrays;
import java.util.List;
import java.util.regex.Pattern;

public class AIViewerConstants {

  private AIViewerConstants() {
    // 防止实例化
  }

  // 正则表达式模式用于提取相似度百分比
  public static final List<Pattern> SIMILARITY_PATTERNS = Arrays.asList(
      Pattern.compile("相似度百分比：(\\d{1,3}(?:\\.\\d+)?)%"), // 匹配"相似度百分比：XX.X%"格式
      Pattern.compile("(\\d{1,3}(?:\\.\\d+)?)%"), // 匹配 xx% 或 xx.xx%
      Pattern.compile("相似[度度]?[是约为]?\\s*(\\d{1,3}(?:\\.\\d+)?)"), // 匹配中文描述
      Pattern.compile("匹配[度度]?[是约为]?\\s*(\\d{1,3}(?:\\.\\d+)?)"), // 匹配匹配度
      Pattern.compile("similarity\\s*[:：]?\\s*(\\d{1,3}(?:\\.\\d+)?)", Pattern.CASE_INSENSITIVE), // 匹配英文similarity
      Pattern.compile("(\\d{1,3}(?:\\.\\d+)?)\\s*percent", Pattern.CASE_INSENSITIVE) // 匹配 xx percent
  );

  // 关键词用于情感分析
  public static final List<String> POSITIVE_KEYWORDS = Arrays.asList(
      "非常相似", "高度一致", "完全匹配", "一模一样", "很相似",
      "非常匹配", "高度相似", "完全一致", "很匹配"
  );

  public static final List<String> NEGATIVE_KEYWORDS = Arrays.asList(
      "不相似", "不一致", "不匹配", "完全不同", "差异很大",
      "无关", "没有关系", "不符合"
  );

  public static final List<String> MODERATE_KEYWORDS = Arrays.asList(
      "比较相似", "有一定相似", "部分相似", "大致相似",
      "有些相似", "相关", "有一定关系"
  );

  public static final String API_ENDPOINT = "/chat/completions";
  public static final String CONTENT_TYPE = "application/json";
  public static final String AUTHORIZATION_PREFIX = "Bearer ";
  public static final String ENCODING = "UTF-8";
  public static final String IMAGE_DATA_PREFIX = "data:image/jpeg;base64,";
}