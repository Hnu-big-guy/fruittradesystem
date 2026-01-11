package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.vo.OrderVO;
import org.apache.ibatis.annotations.*;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 订单Mapper接口
 */
@Mapper
public interface OrderMapper {

    /**
     * 插入订单
     */
    @Insert("INSERT INTO tb_order(order_no, customer_id, seller_id, seller_name, total_amount, pay_amount, " +
            "discount_amount, shipping_fee, coupon_id, coupon_discount_amount, receiver_name, " +
            "receiver_phone, receiver_address, buyer_message, order_status, pay_status, expire_time, " +
            "created_at, updated_at) " +
            "VALUES(#{orderNo}, #{customerId}, #{sellerId}, #{sellerName}, #{totalAmount}, #{payAmount}, " +
            "#{discountAmount}, #{shippingFee}, #{couponId}, #{couponDiscountAmount}, #{receiverName}, " +
            "#{receiverPhone}, #{receiverAddress}, #{buyerMessage}, #{orderStatus}, #{payStatus}, #{expireTime}, " +
            "NOW(), NOW())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Order order);
    /**
     * 根据订单号查询订单
     */
    @Select("SELECT * FROM tb_order WHERE order_no = #{orderNo}")
    Order selectByOrderNo(@Param("orderNo") String orderNo);

    /**
     * 根据订单ID查询订单
     */
    @Select("SELECT * FROM tb_order WHERE id = #{id}")
    Order selectById(@Param("id") Long id);

    /**
     * 查询用户订单列表
     */
    List<OrderVO> selectOrderListByCustomerId(@Param("customerId") Long customerId,
                                              @Param("orderStatus") Integer orderStatus);

    /**
     * 查询卖家订单列表
     */
    List<OrderVO> selectOrderListBySellerId(@Param("sellerId") Long sellerId,
                                            @Param("orderStatus") Integer orderStatus);

    /**
     * 更新订单状态
     */
    @Update("UPDATE tb_order SET order_status = #{orderStatus}, updated_at = NOW() " +
            "WHERE id = #{id}")
    int updateOrderStatus(@Param("id") Long id, @Param("orderStatus") Integer orderStatus);

    /**
     * 更新支付状态
     */
    @Update("UPDATE tb_order SET pay_status = #{payStatus}, pay_way = #{payWay}, " +
            "pay_time = #{payTime}, pay_transaction_no = #{payTransactionNo}, " +
            "order_status = 2, updated_at = NOW() " +
            "WHERE id = #{id}")
    int updatePayStatus(@Param("id") Long id,
                        @Param("payStatus") Integer payStatus,
                        @Param("payWay") Integer payWay,
                        @Param("payTime") LocalDateTime payTime,
                        @Param("payTransactionNo") String payTransactionNo);

    /**
     * 取消订单
     */
    @Update("UPDATE tb_order SET order_status = 6, cancel_time = NOW(), " +
            "cancel_reason = #{cancelReason}, updated_at = NOW() " +
            "WHERE id = #{id}")
    int cancelOrder(@Param("id") Long id, @Param("cancelReason") String cancelReason);

    /**
     * 发货
     */
    @Update("UPDATE tb_order SET order_status = 3, delivery_time = NOW(), " +
            "delivery_company = #{deliveryCompany}, delivery_no = #{deliveryNo}, updated_at = NOW() " +
            "WHERE id = #{id}")
    int deliverOrder(@Param("id") Long id,
                     @Param("deliveryCompany") String deliveryCompany,
                     @Param("deliveryNo") String deliveryNo);

    /**
     * 确认收货
     */
    @Update("UPDATE tb_order SET order_status = 4, receive_time = NOW(), updated_at = NOW() " +
            "WHERE id = #{id}")
    int receiveOrder(@Param("id") Long id);

    /**
     * 查询总订单数
     * 注意：根据你的实际订单表名修改 tb_order
     */
    @Select("SELECT COUNT(*) FROM tb_order")
    int countTotalOrders();

    /**
     * 查询超时订单
     */
    List<Order> selectExpiredOrders(@Param("now") LocalDateTime now);
}
