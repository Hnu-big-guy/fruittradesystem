package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.PaymentOrder;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface PaymentOrderMapper {

    @Insert("INSERT INTO tb_payment_order (payment_id, order_id, order_no, amount, created_at) " +
            "VALUES (#{paymentId}, #{orderId}, #{orderNo}, #{amount}, NOW())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(PaymentOrder paymentOrder);

    @Select("SELECT * FROM tb_payment_order WHERE payment_id = #{paymentId}")
    List<PaymentOrder> selectByPaymentId(@Param("paymentId") Long paymentId);

    @Select("SELECT * FROM tb_payment_order WHERE order_id = #{orderId}")
    PaymentOrder selectByOrderId(@Param("orderId") Long orderId);

    @Select("SELECT * FROM tb_payment_order WHERE order_no = #{orderNo}")
    PaymentOrder selectByOrderNo(@Param("orderNo") String orderNo);

    @Delete("DELETE FROM tb_payment_order WHERE payment_id = #{paymentId}")
    int deleteByPaymentId(@Param("paymentId") Long paymentId);
}