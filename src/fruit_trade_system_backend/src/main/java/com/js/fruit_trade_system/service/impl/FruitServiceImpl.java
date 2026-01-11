package com.js.fruit_trade_system.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.ObjectUtils;

import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.js.fruit_trade_system.dto.AnalysisDTO;
import com.js.fruit_trade_system.dto.FruitDTO;
import com.js.fruit_trade_system.exception.BusinessException;
import com.js.fruit_trade_system.mapper.FruitMapper;
import com.js.fruit_trade_system.pojo.Fruit;
import com.js.fruit_trade_system.service.AIRecognitionService;
import com.js.fruit_trade_system.service.FruitService;
import com.js.fruit_trade_system.service.UserService;
import com.js.fruit_trade_system.util.CacheClient;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_INFO_KEY;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_INFO_TTL;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_RANK_LATEST_KEY;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_RANK_RATING_KEY;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_RANK_SALE_KEY;
import static com.js.fruit_trade_system.util.RedisConstants.FRUIT_RANK_TTL;
import com.js.fruit_trade_system.util.UserContext;

/**
 * 水果商品服务实现类
 * 提供水果商品的增删改查、排行榜、评分等功能
 * 使用 Redis 缓存优化查询性能
 *
 * @author js
 */
@Service
public class FruitServiceImpl implements FruitService {

    @Autowired
    private FruitMapper fruitMapper;

    @Autowired
    private AIRecognitionService aiRecognitionService;

    @Autowired
    private UserService userService;

    @Autowired
    private CacheClient cacheClient;

    /**
     * 分析水果图片
     * 调用 AI 识别服务分析水果图片，返回水果名称、描述等信息
     *
     * @param imageUrl 水果图片 URL
     * @return 分析结果 DTO
     */
    @Override
    public AnalysisDTO analysisFruit(String imageUrl) {
        return aiRecognitionService.analyseFruit(imageUrl);
    }

    /**
     * 添加水果商品
     * 1. 校验卖家营业执照是否审核通过
     * 2. 初始化商品基础数据（销量、浏览量、评分等）
     * 3. 清除排行榜缓存
     *
     * @param fruitDTO 水果商品 DTO
     * @return 新增的水果商品实体
     * @throws BusinessException 营业执照未审核通过时抛出
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public Fruit addFruit(FruitDTO fruitDTO) {
        Fruit fruit = new Fruit();
        BeanUtils.copyProperties(fruitDTO, fruit);

        // 设置卖家 ID
        Long currentUserId = UserContext.getCurrentUserId();
        if (!ObjectUtils.isEmpty(currentUserId) && fruit.getSellerId() == null) {
            fruit.setSellerId(currentUserId);
        }

        // 校验卖家资质
        if (fruit.getSellerId() != null) {
            if (!userService.isUserVerified(fruit.getSellerId())) {
                throw new BusinessException("您的营业执照尚未审核通过，无法上传水果商品。请先上传营业执照并等待管理员审核。");
            }
        }

        // 初始化商品数据
        fruit.setCreatedAt(LocalDateTime.now());
        fruit.setUpdatedAt(LocalDateTime.now());
        fruit.setSaleCount(0);                          // 初始销量为0
        fruit.setViewCount(0);                          // 初始浏览量为0
        fruit.setCollectCount(0);                       // 初始收藏量为0
        fruit.setRating(new BigDecimal("5.0"));       // 初始评分
        fruit.setReviewCount(0);                        // 初始评论数为0

        fruitMapper.insert(fruit);

        // 清除排行榜缓存
        cacheClient.deleteByPattern("fruit:rank:*");
        return fruit;
    }

    /**
     * 更新水果商品
     * 更新成功后清除商品缓存和排行榜缓存
     *
     * @param fruitDTO 水果商品 DTO
     * @return 更新成功返回 true，商品不存在返回 false
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean updateFruit(FruitDTO fruitDTO) {
        Fruit fruit = fruitMapper.findById(fruitDTO.getId());
        if (fruit == null) {
            return false;
        }
        BeanUtils.copyProperties(fruitDTO, fruit);
        fruit.setUpdatedAt(LocalDateTime.now());
        boolean result = fruitMapper.update(fruit) > 0;

        if (result) {
            // 删除商品缓存和排行榜缓存
            cacheClient.delete(FRUIT_INFO_KEY + fruitDTO.getId());
            cacheClient.deleteByPattern("fruit:rank:*");
        }

        return result;
    }

    /**
     * 根据 ID 删除水果商品
     * 删除成功后清除商品缓存和排行榜缓存
     *
     * @param id 商品 ID
     * @return 删除成功返回 true，商品不存在返回 false
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean deleteFruitById(Long id) {
        boolean result = fruitMapper.deleteById(id) > 0;

        if (result) {
            cacheClient.delete(FRUIT_INFO_KEY + id);
            cacheClient.deleteByPattern("fruit:rank:*");
        }

        return result;
    }

    /**
     * 批量删除水果商品
     *
     * @param ids 商品 ID 列表
     * @return 全部删除成功返回 true，任一失败返回 false
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean batchDeleteFruits(List<Long> ids) {
        for (Long id : ids) {
            if (!deleteFruitById(id)) {
                return false;
            }
        }
        return true;
    }

    /**
     * 根据 ID 查询水果商品
     * 使用 Redis 缓存，防止缓存穿透
     * 查询成功后增加浏览量
     *
     * @param id 商品 ID
     * @return 水果商品实体，不存在返回 null
     */
    @Override
    public Fruit getFruitById(Long id) {
        // 查询缓存，防止缓存穿透
        Fruit fruit = cacheClient.queryWithPassThrough(
                FRUIT_INFO_KEY,
                id,
                Fruit.class,
                fruitId -> fruitMapper.findById((long) fruitId.intValue()),
                FRUIT_INFO_TTL,
                TimeUnit.MINUTES
        );

        // 增加浏览量
        if (fruit != null) {
            fruitMapper.increaseViewCount(id);
        }
        return fruit;
    }

    /**
     * 根据商品编号查询水果商品
     *
     * @param productNo 商品编号
     * @return 水果商品实体，不存在返回 null
     */
    @Override
    public Fruit getFruitByProductNo(String productNo) {
        return fruitMapper.findByProductNo(productNo);
    }

    /**
     * 根据分类查询水果商品列表
     *
     * @param type 分类类型
     * @return 水果商品列表
     */
    @Override
    public List<Fruit> findFruitsByType(String type) {
        return fruitMapper.findByType(type, 0, Integer.MAX_VALUE);
    }

    /**
     * 根据商家 ID 查询水果商品列表
     *
     * @param sellerId 商家 ID
     * @return 水果商品列表
     */
    @Override
    public List<Fruit> findFruitsBySellerId(Long sellerId) {
        return fruitMapper.findBySellerId(sellerId, 0, Integer.MAX_VALUE);
    }

    /**
     * 分页查询水果商品列表
     * 支持按分类和商家 ID 筛选
     *
     * @param type     分类类型（可选）
     * @param sellerId 商家 ID（可选）
     * @param pageNum  页码
     * @param pageSize 每页数量
     * @return 分页结果
     */
    @Override
    public PageInfo<Fruit> findFruitListByPage(String type, Long sellerId, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        Fruit fruit = new Fruit();
        if (type != null) {
            fruit.setType(type);
        }
        if (sellerId != null) {
            fruit.setSellerId(sellerId);
        }
        List<Fruit> fruits = fruitMapper.findByCondition(fruit);
        return new PageInfo<>(fruits);
    }

    /**
     * 查询所有上架商品列表
     *
     * @return 所有上架的水果商品列表
     */
    @Override
    public List<Fruit> findAllOnSaleFruits() {
        return fruitMapper.findAll();
    }

    /**
     * 更新水果商品库存
     * 更新成功后清除商品缓存
     *
     * @param id       商品 ID
     * @param quantity 变更数量（正数增加，负数减少）
     * @return 更新成功返回 true，失败返回 false
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public boolean updateFruitStock(Long id, Integer quantity) {
        boolean result = fruitMapper.updateStock(id, quantity) > 0;

        if (result) {
            cacheClient.delete(FRUIT_INFO_KEY + id);
        }

        return result;
    }

    /**
     * 搜索水果商品
     * 根据关键词模糊匹配商品名称
     *
     * @param keyword  搜索关键词
     * @param pageNum  页码
     * @param pageSize 每页数量
     * @return 分页结果
     */
    @Override
    public PageInfo<Fruit> searchFruits(String keyword, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        // 调用不带分页参数的searchByName方法，让PageHelper自动处理分页
        List<Fruit> fruits = fruitMapper.searchByName(keyword);
        return new PageInfo<>(fruits);
    }

    /**
     * 获取销量排行榜
     * 使用 Redis 缓存，缓存时间由 FRUIT_RANK_TTL 配置
     *
     * @param limit 查询数量
     * @return 按销量降序排列的水果商品列表
     */
    @Override
    public List<Fruit> findTopSaleFruits(Integer limit) {
        return cacheClient.queryList(
                FRUIT_RANK_SALE_KEY + limit,
                Fruit.class,
                () -> fruitMapper.findTopBySaleCount(limit),
                FRUIT_RANK_TTL,
                TimeUnit.MINUTES
        );
    }

    /**
     * 获取评分排行榜
     * 使用 Redis 缓存，缓存时间由 FRUIT_RANK_TTL 配置
     *
     * @param limit 查询数量
     * @return 按评分降序排列的水果商品列表
     */
    @Override
    public List<Fruit> findTopRatingFruits(Integer limit) {
        return cacheClient.queryList(
                FRUIT_RANK_RATING_KEY + limit,
                Fruit.class,
                () -> fruitMapper.findTopByRating(limit),
                FRUIT_RANK_TTL,
                TimeUnit.MINUTES
        );
    }

    /**
     * 获取新品排行榜
     * 使用 Redis 缓存，缓存时间由 FRUIT_RANK_TTL 配置
     *
     * @param limit 查询数量
     * @return 按上架时间降序排列的水果商品列表
     */
    @Override
    public List<Fruit> findLatestFruits(Integer limit) {
        return cacheClient.queryList(
                FRUIT_RANK_LATEST_KEY + limit,
                Fruit.class,
                () -> fruitMapper.findLatest(limit),
                FRUIT_RANK_TTL,
                TimeUnit.MINUTES
        );
    }

    /**
     * 根据类型获取排行榜
     *
     * @param type  排行榜类型：sale（销量）、rating（评分）、latest（最新）
     * @param limit 查询数量
     * @return 对应类型的排行榜列表
     * @throws BusinessException 不支持的排行榜类型时抛出
     */
    @Override
    public List<Fruit> getRankingByType(String type, Integer limit) {
        return switch (type) {
            case "sale" -> findTopSaleFruits(limit);
            case "rating" -> findTopRatingFruits(limit);
            case "latest" -> findLatestFruits(limit);
            default -> throw new BusinessException("不支持的排行榜类型: " + type);
        };
    }

    /**
     * 获取所有排行榜
     * 包含销量榜、评分榜、新品榜
     *
     * @param limit 每种排行榜的查询数量
     * @return 包含三种排行榜的 Map，key 为 topSale、topRating、latest
     */
    @Override
    public Map<String, List<Fruit>> getAllRankings(Integer limit) {
        Map<String, List<Fruit>> rankings = new HashMap<>();
        rankings.put("topSale", findTopSaleFruits(limit));
        rankings.put("topRating", findTopRatingFruits(limit));
        rankings.put("latest", findLatestFruits(limit));
        return rankings;
    }

    /**
     * 为水果商品打分
     * 新评分 = (原评分 + 新评分) / 2
     * 评分后清除商品缓存和评分排行榜缓存
     *
     * @param id     商品 ID
     * @param rating 评分（0-5）
     * @return 评分成功返回 true，失败返回 false
     */
    @Override
    public boolean evaluateFruit(Long id, BigDecimal rating) {
        BigDecimal exitRating = fruitMapper.getFruitRating(id);
        rating = rating.add(exitRating);
        rating = rating.divide(new BigDecimal("2"), 2, RoundingMode.HALF_UP);
        boolean result = fruitMapper.evaluateFruit(id, rating) > 0;

        if (result) {
            // 清除商品缓存和评分排行榜缓存
            cacheClient.delete(FRUIT_INFO_KEY + id);
            cacheClient.deleteByPattern(FRUIT_RANK_RATING_KEY + "*");
        }

        return result;
    }

    /**
     * 查询商家低库存商品
     * 查询库存小于 50 的商品列表
     *
     * @param sellerId 商家 ID
     * @return 低库存商品列表
     */
    @Override
    public List<Fruit> findLowStockFruitsBySellerId(Long sellerId) {
        return fruitMapper.findLowStockFruitsBySellerId(sellerId, 0, Integer.MAX_VALUE);
    }

    /**
     * 计算商品综合分数
     * 综合分数 = 评分 * 0.4 + log10(销量+1) * 0.3 + log10(浏览量+1) * 0.1 + log10(收藏量+1) * 0.2
     * 使用对数转换避免数值过大时影响过大
     *
     * @param id 商品 ID
     * @return 综合分数（保留两位小数）
     * @throws BusinessException 商品不存在时抛出
     */
    @Override
    public BigDecimal calculateFruitScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 获取各项指标
        BigDecimal rating = fruit.getRating();
        int saleCount = fruit.getSaleCount();
        int viewCount = fruit.getViewCount();
        int collectCount = fruit.getCollectCount();
        BigDecimal price = fruit.getPrice(); // 假设有价格字段

        // 评分：0-5分，权重30%（原40%降低，给价格留出权重）
        BigDecimal ratingScore = rating.multiply(new BigDecimal("0.3"));

        // 销量：使用对数转换，权重25%
        BigDecimal saleScore = BigDecimal.valueOf(Math.log10(Math.max(saleCount, 1) + 1)).multiply(new BigDecimal("0.25"));

        // 浏览量：使用对数转换，权重10%
        BigDecimal viewScore = BigDecimal.valueOf(Math.log10(Math.max(viewCount, 1) + 1)).multiply(new BigDecimal("0.1"));

        // 收藏量：使用对数转换，权重15%
        BigDecimal collectScore = BigDecimal.valueOf(Math.log10(Math.max(collectCount, 1) + 1)).multiply(new BigDecimal("0.15"));

        // 价格：价格越低得分越高，权重20%
        // 价格对数转换，然后取倒数（或使用最大价格减去当前价格的对数）
        BigDecimal priceScore = calculatePriceScore(price, new BigDecimal("0.2"));

        return ratingScore
            .add(saleScore)
            .add(viewScore)
            .add(collectScore)
            .add(priceScore)
            .setScale(2, RoundingMode.HALF_UP);
    }

    /**
     * 计算价格得分
     * 方法1：基于相对价格计算（推荐）
     * 方法2：使用价格区间标准化
     */
    private BigDecimal calculatePriceScore(BigDecimal price, BigDecimal weight) {
        // 方法1：使用价格对数取倒数的方式
        // 加1避免0和极小值，使用对数转换减小极端值影响
        double priceValue = price.doubleValue();
        if (priceValue <= 0) {
            return BigDecimal.ZERO;
        }

        // 价格越低得分越高：1/ln(price+1) * 权重
        double priceLog = Math.log(priceValue + 1);
        double normalizedScore = (1.0 / priceLog) * weight.doubleValue();

        // 对得分进行缩放，避免过大或过小
        normalizedScore = Math.min(normalizedScore * 5, 1.0); // 乘以5放大效果

        return BigDecimal.valueOf(normalizedScore);
    }

//    /**
//     * 方法2：基于价格区间标准化（如果知道价格范围）
//     */
//    private BigDecimal calculatePriceScore2(BigDecimal price, BigDecimal weight,
//                                            BigDecimal minPrice, BigDecimal maxPrice) {
//        // 确保价格在有效范围内
//        if (price.compareTo(minPrice) < 0 || price.compareTo(maxPrice) > 0) {
//            price = price.min(maxPrice).max(minPrice);
//        }
//
//        // 价格越低得分越高：使用线性转换
//        // (maxPrice - price) / (maxPrice - minPrice) * weight
//        BigDecimal priceRange = maxPrice.subtract(minPrice);
//        if (priceRange.compareTo(BigDecimal.ZERO) == 0) {
//            return weight.divide(new BigDecimal("2"), 4, RoundingMode.HALF_UP);
//        }
//
//        BigDecimal normalizedPriceScore = maxPrice.subtract(price)
//            .divide(priceRange, 4, RoundingMode.HALF_UP)
//            .multiply(weight);
//
//        return normalizedPriceScore;
//    }

    /**
     * 获取商品销量
     *
     * @param id 商品 ID
     * @return 商品销量
     */
    @Override
    public Integer getSaleCount(Long id) {
        return fruitMapper.getSaleCount(id);
    }

    @Override
    public BigDecimal calculateBestValueScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 极致性价比得分：性价比指数 = (综合得分 / 价格) × 100
        BigDecimal comprehensiveScore = calculateFruitScore(id);
        BigDecimal price = fruit.getPrice();
        if (price.compareTo(BigDecimal.ZERO) <= 0) {
            return BigDecimal.ZERO;
        }

        return comprehensiveScore.divide(price, 2, RoundingMode.HALF_UP)
                .multiply(new BigDecimal("100"))
                .setScale(2, RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calculateQualityScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 品质得分 = 评分 × 0.5 + 关注量 × 0.3 + 浏览量 × 0.2
        BigDecimal rating = fruit.getRating() != null ? fruit.getRating() : BigDecimal.ZERO;
        int collectCount = fruit.getCollectCount() != null ? fruit.getCollectCount() : 0;
        int viewCount = fruit.getViewCount() != null ? fruit.getViewCount() : 0;

        // 标准化处理：将关注量和浏览量转换为0-5分制
        BigDecimal collectScore = BigDecimal.valueOf(Math.min(collectCount / 100.0, 5));
        BigDecimal viewScore = BigDecimal.valueOf(Math.min(viewCount / 1000.0, 5));

        return rating.multiply(new BigDecimal("0.5"))
                .add(collectScore.multiply(new BigDecimal("0.3")))
                .add(viewScore.multiply(new BigDecimal("0.2")))
                .setScale(2, RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calculateBudgetScore(Long id, BigDecimal minPrice, BigDecimal maxPrice) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 预算有限型得分：如果价格在指定区间内，返回性价比得分，否则返回0
        BigDecimal price = fruit.getPrice();
        if (price.compareTo(minPrice) < 0 || price.compareTo(maxPrice) > 0) {
            return BigDecimal.ZERO;
        }

        // 在价格区间内，使用性价比指数
        return calculateBestValueScore(id);
    }

    @Override
    public BigDecimal calculateHotScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 爆款热度得分：热度指数 = 销量 × 0.6 + 浏览量 × 0.4
        int saleCount = fruit.getSaleCount() != null ? fruit.getSaleCount() : 0;
        int viewCount = fruit.getViewCount() != null ? fruit.getViewCount() : 0;

        // 标准化处理：将销量和浏览量转换为0-100分制
        BigDecimal saleScore = BigDecimal.valueOf(Math.min(saleCount / 10.0, 100));
        BigDecimal viewScore = BigDecimal.valueOf(Math.min(viewCount / 100.0, 100));

        return saleScore.multiply(new BigDecimal("0.6"))
                .add(viewScore.multiply(new BigDecimal("0.4")))
                .setScale(2, RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calculatePotentialScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 潜力新秀得分：潜力指数 = 关注量 × 评分 / 销量（若无增长率）
        int collectCount = fruit.getCollectCount() != null ? fruit.getCollectCount() : 0;
        BigDecimal rating = fruit.getRating() != null ? fruit.getRating() : BigDecimal.ZERO;
        int saleCount = fruit.getSaleCount() != null && fruit.getSaleCount() > 0 ? fruit.getSaleCount() : 1;

        return BigDecimal.valueOf(collectCount)
                .multiply(rating)
                .divide(BigDecimal.valueOf(saleCount), 2, RoundingMode.HALF_UP)
                .setScale(2, RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calculateUnitValueScore(Long id) {
        Fruit fruit = fruitMapper.findById(id);
        if (fruit == null) {
            throw new BusinessException("商品不存在");
        }

        // 精明比价得分：单位价值得分 = 综合得分 / 价格
        BigDecimal comprehensiveScore = calculateFruitScore(id);
        BigDecimal price = fruit.getPrice();
        if (price.compareTo(BigDecimal.ZERO) <= 0) {
            return BigDecimal.ZERO;
        }

        // 计算基础单位价值得分
        BigDecimal baseUnitValueScore = comprehensiveScore.divide(price, 2, RoundingMode.HALF_UP);
        
        // 使用calculatePriceScore方法获取价格得分因子，权重20%
        // 价格得分越高（价格越低），对单位价值得分的提升越大
        BigDecimal priceScoreFactor = calculatePriceScore(price, new BigDecimal("0.2"));
        
        // 最终精明比价得分 = 基础单位价值得分 × (1 + 价格得分因子)
        BigDecimal finalUnitValueScore = baseUnitValueScore.multiply(BigDecimal.ONE.add(priceScoreFactor))
                .setScale(2, RoundingMode.HALF_UP);

        return finalUnitValueScore;
    }

    @Override
    public Map<String, BigDecimal> getSmartComparisonScores(Long id) {
        Map<String, BigDecimal> scores = new HashMap<>();

        // 获取综合得分
        scores.put("comprehensiveScore", calculateFruitScore(id));
        // 获取极致性价比得分
        scores.put("bestValueScore", calculateBestValueScore(id));
        // 获取品质得分
        scores.put("qualityScore", calculateQualityScore(id));
        // 获取爆款热度得分
        scores.put("hotScore", calculateHotScore(id));
        // 获取潜力新秀得分
        scores.put("potentialScore", calculatePotentialScore(id));
        // 获取精明比价得分
        scores.put("unitValueScore", calculateUnitValueScore(id));

        return scores;
    }

    /**
     * 猜你喜欢 - 随机推荐水果商品
     * 每次调用都会随机选取不同的商品
     *
     * @param limit 推荐数量,默认7个
     * @return 随机推荐的水果商品列表
     */
    @Override
    public List<Fruit> findRecommendedFruits(Integer limit) {
        if (limit == null || limit <= 0) {
            limit = 7; // 默认推荐7个
        }
        return fruitMapper.findRandomFruits(limit);
    }

}