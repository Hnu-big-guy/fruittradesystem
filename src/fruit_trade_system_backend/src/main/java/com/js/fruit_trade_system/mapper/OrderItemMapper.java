package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.OrderItem;
import com.js.fruit_trade_system.vo.OrderItemVO;
import org.apache.ibatis.annotations.*;
import java.util.List;

/**
 * 订单商品Mapper接口
 */
@Mapper
public interface OrderItemMapper {

    /**
     * 批量插入订单商品
     */
    int insertBatch(@Param("items") List<OrderItem> items);
    /**
     * 插入单条订单商品
     */
    @Insert("INSERT INTO tb_order_items (order_id, product_id, product_name, product_image, price, quantity, subtotal, created_at) " +
            "VALUES (#{orderId}, #{productId}, #{productName}, #{productImage}, #{price}, #{quantity}, #{subtotal}, NOW())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(OrderItem orderItem);

    /**
     * 根据订单ID查询订单商品列表
     */
    @Select("SELECT * FROM tb_order_items WHERE order_id = #{orderId}")
    List<OrderItem> selectByOrderId(@Param("orderId") Long orderId);

    /**
     * 根据订单ID查询订单商品VO列表
     */
    List<OrderItemVO> selectVOListByOrderId(@Param("orderId") Long orderId);

    //12.10

    /**
     * 更新订单商品售后状态
     */
    @Update("UPDATE tb_order_items SET after_sale_status = #{afterSaleStatus} WHERE id = #{id}")
    int updateAfterSaleStatus(@Param("id") Long id, @Param("afterSaleStatus") Integer afterSaleStatus);

    /**
     * 根据订单商品ID查询单个订单商品
     */
    @Select("SELECT * FROM tb_order_items WHERE id = #{id}")
    OrderItem selectByItemId(@Param("id") Long id);
}