package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Coupon;
import com.js.fruit_trade_system.pojo.UserCoupon;
import com.js.fruit_trade_system.vo.CouponVO;
import org.apache.ibatis.annotations.*;
import java.util.List;

/**
 * 优惠券Mapper接口
 */
@Mapper
public interface CouponMapper {

    /**
     * 根据ID查询优惠券
     */
    @Select("SELECT * FROM tb_coupon WHERE id = #{id}")
    Coupon selectById(@Param("id") Long id);

    /**
     * 根据优惠券编号查询
     */
    @Select("SELECT * FROM tb_coupon WHERE coupon_no = #{couponNo}")
    Coupon selectByCouponNo(@Param("couponNo") String couponNo);

    /**
     * 查询可领取的优惠券列表
     */
    @Select("SELECT * FROM tb_coupon WHERE status = 1 " +
            "AND start_time <= NOW() AND end_time >= NOW() " +
            "AND received_count < total_count " +
            "ORDER BY created_at DESC")
    List<Coupon> selectAvailableCoupons();

    /**
     * 增加已领取数量
     */
    @Update("UPDATE tb_coupon SET received_count = received_count + 1, " +
            "updated_at = NOW() WHERE id = #{id}")
    int increaseReceivedCount(@Param("id") Long id);


    /**
     * 增加已使用数量
     */
    @Update("UPDATE tb_coupon SET used_count = used_count + 1, " +
            "updated_at = NOW() WHERE id = #{id}")
    int increaseUsedCount(@Param("id") Long id);

    /**
     * 减少已使用数量
     */
    @Update("UPDATE tb_coupon SET used_count = used_count - 1, " +
            "updated_at = NOW() WHERE id = #{couponId} AND used_count > 0")
    int decreaseUsedCount(@Param("couponId") Long couponId);

    /**
     * 添加用户优惠券
     */
    @Insert("INSERT INTO tb_user_coupons(user_id, coupon_id, coupon_no, status, " +
            "received_time, expire_time) " +
            "VALUES(#{userId}, #{couponId}, #{couponNo}, #{status}, " +
            "#{receivedTime}, #{expireTime})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insertUserCoupon(UserCoupon userCoupon);

    /**
     * 查询用户优惠券列表
     */
    List<CouponVO> selectUserCoupons(@Param("userId") Long userId,
                                     @Param("status") Integer status);

    /**
     * 查询用户已领取该优惠券的数量
     */
    @Select("SELECT COUNT(*) FROM tb_user_coupons " +
            "WHERE user_id = #{userId} AND coupon_id = #{couponId}")
    int countUserCouponByUserId(@Param("userId") Long userId,
                                @Param("couponId") Long couponId);

    /**
     * 根据ID查询用户优惠券
     */
    @Select("SELECT * FROM tb_user_coupons WHERE id = #{id} AND user_id = #{userId}")
    UserCoupon selectUserCouponById(@Param("id") Long id, @Param("userId") Long userId);

    /**
     * 根据订单ID查询用户优惠券
     */
    @Select("SELECT * FROM tb_user_coupons WHERE used_order_id = #{orderId} AND user_id = #{userId}")
    UserCoupon selectUserCouponByOrderId(@Param("orderId") Long orderId, @Param("userId") Long userId);

    /**
     * 更新用户优惠券状态为已使用
     */
    @Update("UPDATE tb_user_coupons SET status = 2, used_time = NOW(), " +
            "used_order_id = #{orderId} WHERE id = #{id} AND user_id = #{userId}")
    int updateUserCouponUsed(@Param("id") Long id,
                             @Param("userId") Long userId,
                             @Param("orderId") Long orderId);

    /**
     * 返还用户优惠券（将状态从已使用改为未使用）
     */
    @Update("UPDATE tb_user_coupons SET status = 1, used_time = NULL, " +
            "used_order_id = NULL WHERE id = #{userCouponId} AND user_id = #{userId}")
    int returnUserCoupon(@Param("userCouponId") Long userCouponId, @Param("userId") Long userId);

    /**
     * 查询用户可用优惠券数量
     */
    @Select("SELECT COUNT(*) FROM tb_user_coupons " +
            "WHERE user_id = #{userId} AND status = 1 AND expire_time > NOW()")
    int countAvailableUserCoupons(@Param("userId") Long userId);
}