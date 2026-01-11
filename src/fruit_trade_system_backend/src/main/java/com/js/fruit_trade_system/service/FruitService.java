package com.js.fruit_trade_system.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import com.github.pagehelper.PageInfo;
import com.js.fruit_trade_system.dto.AnalysisDTO;
import com.js.fruit_trade_system.dto.FruitDTO;
import com.js.fruit_trade_system.pojo.Fruit;

/**
 * 水果商品服务接口
 */
public interface FruitService {

    /**
     * 分析水果图片
     */
    AnalysisDTO analysisFruit(String imageUrl);

    /**
     * 添加水果商品
     */
    Fruit addFruit(FruitDTO fruitDTO);

    /**
     * 更新水果商品
     */
    boolean updateFruit(FruitDTO fruitDTO);

    /**
     * 根据ID删除水果商品
     */
    boolean deleteFruitById(Long id);

    /**
     * 批量删除水果商品
     */
    boolean batchDeleteFruits(List<Long> ids);

    /**
     * 根据ID查询水果商品
     */
    Fruit getFruitById(Long id);

    /**
     * 根据商品编号查询水果商品
     */
    Fruit getFruitByProductNo(String productNo);

    /**
     * 根据分类查询水果商品列表
     */
    List<Fruit> findFruitsByType(String type);

    /**
     * 根据商家ID查询水果商品列表
     */
    List<Fruit> findFruitsBySellerId(Long sellerId);

    /**
     * 分页查询水果商品列表（简化参数版本）
     */
    PageInfo<Fruit> findFruitListByPage(String type, Long sellerId, Integer pageNum, Integer pageSize);

    /**
     * 查询所有上架的水果商品
     */
    List<Fruit> findAllOnSaleFruits();

    /**
     * 更新水果库存
     */
    boolean updateFruitStock(Long id, Integer quantity);

    /**
     * 搜索水果商品
     */
    PageInfo<Fruit> searchFruits(String keyword, Integer pageNum, Integer pageSize);

    /**
     * 获取销量排行榜
     */
    List<Fruit> findTopSaleFruits(Integer limit);

    /**
     * 获取评分排行榜
     */
    List<Fruit> findTopRatingFruits(Integer limit);

    /**
     * 获取最新上架排行榜
     */
    List<Fruit> findLatestFruits(Integer limit);

    /**
     * 根据类型获取排行榜
     */
    List<Fruit> getRankingByType(String type, Integer limit);

    /**
     * 获取所有排行榜
     */
    Map<String, List<Fruit>> getAllRankings(Integer limit);

    /**
     * 为水果商品打分
     */
    boolean evaluateFruit(Long id, BigDecimal rating);

    /**
     * 查询当前用户库存小于50的商品
     */
    List<Fruit> findLowStockFruitsBySellerId(Long sellerId);

    /**
     * 计算商品综合分数
     */
    BigDecimal calculateFruitScore(Long id);

    /**
     * 获取当前商品销量
     */
    Integer getSaleCount(Long id);
    
    /**
     * 计算极致性价比得分
     * @param id 商品ID
     * @return 性价比指数
     */
    BigDecimal calculateBestValueScore(Long id);
    
    /**
     * 计算品质得分
     * @param id 商品ID
     * @return 品质得分
     */
    BigDecimal calculateQualityScore(Long id);
    
    /**
     * 计算预算有限型得分（价格区间内的综合得分）
     * @param id 商品ID
     * @param minPrice 最低价格
     * @param maxPrice 最高价格
     * @return 预算友好得分
     */
    BigDecimal calculateBudgetScore(Long id, BigDecimal minPrice, BigDecimal maxPrice);
    
    /**
     * 计算爆款热度得分
     * @param id 商品ID
     * @return 热度指数
     */
    BigDecimal calculateHotScore(Long id);
    
    /**
     * 计算潜力新秀得分
     * @param id 商品ID
     * @return 潜力指数
     */
    BigDecimal calculatePotentialScore(Long id);
    
    /**
     * 计算精明比价得分（单位价值得分）
     * @param id 商品ID
     * @return 单位价值得分
     */
    BigDecimal calculateUnitValueScore(Long id);
    
    /**
     * 获取商品智能比对得分
     * @param id 商品ID
     * @return 包含所有智能比对得分的Map
     */
    Map<String, BigDecimal> getSmartComparisonScores(Long id);

    /**
     * 猜你喜欢 - 随机推荐水果商品
     * @param limit 推荐数量
     * @return 随机推荐的水果商品列表
     */
    List<Fruit> findRecommendedFruits(Integer limit);
}