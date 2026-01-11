package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.OrderStatusLog;
import org.apache.ibatis.annotations.*;
import java.util.List;

/**
 * 订单状态变更记录Mapper
 */
@Mapper
public interface OrderStatusLogMapper {

    /**
     * 插入状态变更记录
     */
    @Insert("INSERT INTO tb_order_status_logs(order_id, from_status, to_status, remark, " +
            "operator_type, operator_id, created_at) " +
            "VALUES(#{orderId}, #{fromStatus}, #{toStatus}, #{remark}, " +
            "#{operatorType}, #{operatorId}, #{createdAt})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(OrderStatusLog Log);

    /**
     * 根据订单ID查询状态变更记录
     */
    @Select("SELECT * FROM tb_order_status_logs WHERE order_id = #{orderId} " +
            "ORDER BY created_at DESC")
    List<OrderStatusLog> selectByOrderId(@Param("orderId") Long orderId);

    /**
     * 查询订单最近一次状态变更
     */
    @Select("SELECT * FROM tb_order_status_logs WHERE order_id = #{orderId} " +
            "ORDER BY created_at DESC LIMIT 1")
    OrderStatusLog selectLatestByOrderId(@Param("orderId") Long orderId);
}