package com.js.fruit_trade_system.mapper;

import java.math.BigDecimal;
import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.js.fruit_trade_system.pojo.Fruit;

/**
 * 水果商品管理Mapper接口
 */
@Mapper
public interface FruitMapper {

    /**
     * 添加水果商品
     */
    int insert(Fruit fruit);

    /**
     * 更新水果商品
     */
    int update(Fruit fruit);

    /**
     * 软删除水果商品
     */
    int deleteById(@Param("id") Long id);

    /**
     * 根据ID查询水果商品
     */
    Fruit findById(@Param("id") Long id);

    /**
     * 根据商品编号查询水果商品
     */
    Fruit findByProductNo(@Param("productNo") String productNo);

    /**
     * 查询所有水果商品
     */
    List<Fruit> findAll();

    /**
     * 根据类型查询水果商品
     */
    List<Fruit> findByType(@Param("type") String type, @Param("start") int start, @Param("size") int size);

    /**
     * 根据商家ID查询水果商品
     */
    List<Fruit> findBySellerId(@Param("sellerId") Long sellerId, @Param("start") int start, @Param("size") int size);

    /**
     * 根据条件查询水果商品
     */
    List<Fruit> findByCondition(@Param("fruit") Fruit fruit);

    /**
     * 根据名称搜索水果商品
     */
    List<Fruit> searchByName(@Param("name") String name, @Param("start") int start, @Param("size") int size);
    
    /**
     * 根据名称搜索水果商品（用于PageHelper分页）
     */
    List<Fruit> searchByName(@Param("name") String name);

    /**
     * 更新库存数量
     */
    int updateStock(@Param("id") Long id, @Param("stock") Integer stock);

    /**
     * 减少库存数量
     */
    int decreaseStock(@Param("id") Long id, @Param("quantity") Integer quantity);

    /**
     * 更新评分
     */
    int updateRating(@Param("id") Long id, @Param("rating") BigDecimal rating);

    /**
     * 增加评论数量
     */
    int increaseReviewCount(@Param("id") Long id);

    /**
     * 增加销售数量
     */
    int increaseSaleCount(@Param("id") Long id, @Param("quantity") Integer quantity);

    /**
     * 获取当前商品销量
     */
    Integer getSaleCount(@Param("id") Long id);

    /**
     * 增加浏览数量
     */
    int increaseViewCount(@Param("id") Long id);

    /**
     * 增加收藏数量
     */
    int increaseCollectCount(@Param("id") Long id);

    /**
     * 减少收藏数量
     */
    int decreaseCollectCount(@Param("id") Long id);

    /**
     * 根据条件查询水果商品总数
     */
    int countByCondition(Fruit fruit);

    /**
     * 获取商品总数
     */
    int countAll();

    /**
     * 根据类型获取商品总数
     */
    int countByType(String type);

    /**
     * 根据商家ID获取商品总数
     */
    int countBySellerId(Long sellerId);

    /**
     * 根据名称搜索获取商品总数
     */
    int countByName(String name);

    /**
     * 查询销量排行榜
     */
    List<Fruit> findTopBySaleCount(@Param("limit") int limit);

    /**
     * 查询评分排行榜
     */
    List<Fruit> findTopByRating(@Param("limit") int limit);

    /**
     * 查询最新上架排行榜
     */
    List<Fruit> findLatest(@Param("limit") int limit);

    /**
     * 获取水果商品评分
     */
    BigDecimal getFruitRating(@Param("id") Long id);

    /**
     * 为商品打分
     */
    int evaluateFruit(@Param("id") Long id, @Param("rating") BigDecimal rating);

    /**
     * 根据商家ID查询库存小于50的商品
     */
    List<Fruit> findLowStockFruitsBySellerId(@Param("sellerId") Long sellerId, @Param("start") int start, @Param("size") int size);

    /**
     * 随机查询指定数量的水果商品(猜你喜欢)
     */
    List<Fruit> findRandomFruits(@Param("limit") int limit);
}