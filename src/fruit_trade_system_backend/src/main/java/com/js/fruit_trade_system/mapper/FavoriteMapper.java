package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Favorite;
import com.js.fruit_trade_system.pojo.FavoriteFruit;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 收藏管理Mapper接口
 */
@Mapper
public interface FavoriteMapper {

    /**
     * 添加收藏
     */
    @Insert("INSERT INTO tb_favorite (user_id, fruit_id, created_at) VALUES (#{userId}, #{fruitId}, #{createdAt})")
    int insert(Favorite favorite);

    /**
     * 删除收藏
     */
    @Delete("DELETE FROM tb_favorite WHERE user_id = #{userId} AND fruit_id = #{fruitId}")
    int delete(@Param("userId") Long userId, @Param("fruitId") Long fruitId);

    /**
     * 检查是否已收藏
     */
    @Select("SELECT COUNT(*) FROM tb_favorite WHERE user_id = #{userId} AND fruit_id = #{fruitId}")
    int checkFavorite(@Param("userId") Long userId, @Param("fruitId") Long fruitId);

    /**
     * 根据用户ID查询收藏列表
     */
    @Select("SELECT * FROM tb_favorite WHERE user_id = #{userId} ORDER BY created_at DESC")
    @Results({
            @Result(property = "userId", column = "user_id"),
            @Result(property = "fruitId", column = "fruit_id"),
            @Result(property = "createdAt", column = "created_at")
    })
    List<Favorite> findByUserId(@Param("userId") Long userId);

    /**
     * 根据商品ID查询收藏该商品的用户列表
     */
    @Select("SELECT * FROM tb_favorite WHERE fruit_id = #{fruitId} ORDER BY created_at DESC")
    @Results({
            @Result(property = "userId", column = "user_id"),
            @Result(property = "fruitId", column = "fruit_id"),
            @Result(property = "createdAt", column = "created_at")
    })
    List<Favorite> findByFruitId(@Param("fruitId") Long fruitId);

    /**
     * 统计用户收藏数量
     */
    @Select("SELECT COUNT(*) FROM tb_favorite WHERE user_id = #{userId}")
    int countByUserId(@Param("userId") Long userId);

    /**
     * 统计商品被收藏数量
     */
    @Select("SELECT COUNT(*) FROM tb_favorite WHERE fruit_id = #{fruitId}")
    int countByFruitId(@Param("fruitId") Long fruitId);

    /**
     * 根据用户ID查询收藏的商品详情列表(连表查询)
     */
    @Select("SELECT f.id, f.product_no, f.name, f.subtitle, f.type, f.quality, f.seller_id, " +
            "f.main_image, f.sub_images, f.detail, f.price, f.original_price, f.stock, " +
            "f.unit, f.weight, f.specification, f.shelf_life, f.production_date, f.origin_place, " +
            "f.nutrition_info, f.storage_method, f.shipping_info, f.after_sale_service, " +
            "f.rating, f.review_count, f.sale_count, f.view_count, f.collect_count, " +
            "f.created_at, f.updated_at, f.deleted_at " +
            "FROM tb_fruit f " +
            "INNER JOIN tb_favorite fav ON f.id = fav.fruit_id " +
            "WHERE fav.user_id = #{userId} AND f.deleted_at IS NULL " +
            "ORDER BY fav.created_at DESC")
    @Results({
            @Result(property = "productNo", column = "product_no"),
            @Result(property = "sellerId", column = "seller_id"),
            @Result(property = "mainImage", column = "main_image"),
            @Result(property = "subImages", column = "sub_images"),
            @Result(property = "originalPrice", column = "original_price"),
            @Result(property = "shelfLife", column = "shelf_life"),
            @Result(property = "productionDate", column = "production_date"),
            @Result(property = "originPlace", column = "origin_place"),
            @Result(property = "nutritionInfo", column = "nutrition_info"),
            @Result(property = "storageMethod", column = "storage_method"),
            @Result(property = "shippingInfo", column = "shipping_info"),
            @Result(property = "afterSaleService", column = "after_sale_service"),
            @Result(property = "reviewCount", column = "review_count"),
            @Result(property = "saleCount", column = "sale_count"),
            @Result(property = "viewCount", column = "view_count"),
            @Result(property = "collectCount", column = "collect_count"),
            @Result(property = "createdAt", column = "created_at"),
            @Result(property = "updatedAt", column = "updated_at"),
            @Result(property = "deletedAt", column = "deleted_at")
    })
    List<FavoriteFruit> findFruitsByUserId(@Param("userId") Long userId);

    /**
     * 查询所有收藏记录（用于缓存预热）
     */
    @Select("SELECT id, user_id, fruit_id, created_at FROM tb_favorite")
    List<Favorite> findAll();
}