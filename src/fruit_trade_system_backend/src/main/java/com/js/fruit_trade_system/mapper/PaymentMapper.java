package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Payment;
import org.apache.ibatis.annotations.*;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 支付记录Mapper接口
 */
@Mapper
public interface PaymentMapper {

    /**
     * 插入支付记录
     */
    @Insert("INSERT INTO tb_payment_records (payment_no, user_id, pay_way, amount, status, expire_time, created_at, updated_at) " +
            "VALUES (#{paymentNo}, #{userId}, #{payWay}, #{amount}, #{status}, #{expireTime}, #{createdAt}, #{updatedAt})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(Payment payment);

    /**
     * 根据支付流水号查询
     */
    @Select("SELECT * FROM tb_payment_records WHERE payment_no = #{paymentNo}")
    @Results(id = "PaymentResultMap", value = {
            @Result(property = "id", column = "id", id = true),
            @Result(property = "userId", column = "user_id"),
            @Result(property = "paymentNo", column = "payment_no"),
            @Result(property = "payWay", column = "pay_way"),
            @Result(property = "amount", column = "amount"),
            @Result(property = "status", column = "status"),
            @Result(property = "thirdPartyTransactionNo", column = "third_party_transaction_no"),
            @Result(property = "paymentTime", column = "payment_time"),
            @Result(property = "refundAmount", column = "refund_amount"),
            @Result(property = "refundTime", column = "refund_time"),
            @Result(property = "refundReason", column = "refund_reason"),
            @Result(property = "expireTime", column = "expire_time"),
            @Result(property = "notifyData", column = "notify_data"),
            @Result(property = "createdAt", column = "created_at"),
            @Result(property = "updatedAt", column = "updated_at")
    })
    Payment selectByPaymentNo(@Param("paymentNo") String paymentNo);

    /**
     * 根据ID查询
     */
    @Select("SELECT * FROM tb_payment_records WHERE id = #{id}")
    @ResultMap("PaymentResultMap")
    Payment selectById(@Param("id") Long id);

    /**
     * 更新支付状态（支付成功时）
     */
    @Update("UPDATE tb_payment_records " +
            "SET status = #{status}, " +
            "third_party_transaction_no = #{thirdPartyTransactionNo}, " +
            "payment_time = #{paymentTime}, " +
            "updated_at = NOW() " +
            "WHERE payment_no = #{paymentNo}")
    int updatePaymentStatus(@Param("paymentNo") String paymentNo,
                            @Param("status") Integer status,
                            @Param("thirdPartyTransactionNo") String thirdPartyTransactionNo,
                            @Param("paymentTime") LocalDateTime paymentTime);

    /**
     * 取消支付
     */
    @Update("UPDATE tb_payment_records SET status = 2, updated_at = NOW() WHERE payment_no = #{paymentNo}")
    int cancelPayment(@Param("paymentNo") String paymentNo);

    /**
     * 查询已过期的待支付记录
     */
    @Select("SELECT * FROM tb_payment_records WHERE status = 0 AND expire_time IS NOT NULL AND expire_time < #{now}")
    @ResultMap("PaymentResultMap")
    List<Payment> selectExpiredPayments(@Param("now") LocalDateTime now);
}