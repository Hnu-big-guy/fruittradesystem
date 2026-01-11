package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Cart;
import com.js.fruit_trade_system.vo.CartSummaryVO;
import com.js.fruit_trade_system.vo.CartVO;
import org.apache.ibatis.annotations.*;
import java.util.List;

/**
 * 购物车Mapper接口
 */
@Mapper
public interface CartMapper {

    /**
     * 添加购物车
     */
    @Insert("INSERT INTO tb_cart(user_id, product_id, quantity, fruit_name, fruit_image, " +
            "seller_id, seller_name, price, selected) " +
            "VALUES(#{userId}, #{productId}, #{quantity}, #{fruitName}, #{fruitImage}, " +
            "#{sellerId}, #{sellerName}, #{price}, #{selected})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Cart cart);

    /**
     * 根据用户ID和商品ID查询购物车
     */
    @Select("SELECT * FROM tb_cart WHERE user_id = #{userId} AND product_id = #{productId}")
    Cart selectByUserIdAndProductId(@Param("userId") Long userId, @Param("productId") Long productId);

    /**
     * 更新购物车商品数量
     */
    @Update("UPDATE tb_cart SET quantity = #{quantity}, updated_at = NOW() " +
            "WHERE user_id = #{userId} AND product_id = #{productId}")
    int updateQuantity(@Param("userId") Long userId,
                       @Param("productId") Long productId,
                       @Param("quantity") Integer quantity);


    /**
     * 更新购物车选中状态（根据商品ID）
     */
    @Update("UPDATE tb_cart SET selected = #{selected}, updated_at = NOW() " +
            "WHERE user_id = #{userId} AND product_id = #{productId}")
    int updateSelected(@Param("userId") Long userId,
                       @Param("productId") Long productId,
                       @Param("selected") Integer selected);
    /**
     * 删除单个商品
     */
    @Delete("DELETE FROM tb_cart WHERE product_id = #{productId} AND user_id = #{userId}")
    int deleteById(@Param("productId") Long productId, @Param("userId") Long userId);

    /**
     * 批量删除商品
     */
    int deleteBatch(@Param("ids") List<Long> ids, @Param("userId") Long userId);

    /**
     * 查询用户购物车列表（关联商品表获取最新库存）
     */
    List<CartVO> selectCartListByUserId(@Param("userId") Long userId);

    /**
     * 获取购物车统计信息（只统计选中的商品）
     */
    @Select("SELECT " +
            "COUNT(*) as selectedCount, " +
            "SUM(quantity) as totalQuantity, " +
            "SUM(price * quantity) as totalAmount " +
            "FROM tb_cart " +
            "WHERE user_id = #{userId} AND selected = 1")
    CartSummaryVO getCartSummary(@Param("userId") Long userId);

    /**
     * 根据ID查询购物车
     */
    @Select("SELECT * FROM tb_cart WHERE id = #{id} AND user_id = #{userId}")
    Cart selectById(@Param("id") Long id, @Param("userId") Long userId);

    /**
     * 根据ID列表查询商品
     */
    List<Cart> selectByIds(@Param("ids") List<Long> ids, @Param("userId") Long userId);

    /**
     * 根据用户ID和商品ID列表查询购物车商品
     */
    List<Cart> selectByProductIds(@Param("userId") Long userId,
                                  @Param("productIds") List<Long> productIds);
}