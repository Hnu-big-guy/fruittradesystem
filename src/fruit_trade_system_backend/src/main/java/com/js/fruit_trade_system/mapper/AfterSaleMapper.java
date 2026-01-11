package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.AfterSale;
import org.apache.ibatis.annotations.*;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 售后Mapper接口
 */
@Mapper
public interface AfterSaleMapper {

    /**
     * 插入售后申请
     */
    @Insert("INSERT INTO tb_after_sale(after_sale_no, order_id, order_no, order_item_id, " +
            "customer_id, seller_id, product_id, product_name, product_image, quantity, " +
            "refund_amount, after_sale_type, reason, description, proof_images, status, " +
            "seller_reject_count, created_at) " +
            "VALUES(#{afterSaleNo}, #{orderId}, #{orderNo}, #{orderItemId}, #{customerId}, " +
            "#{sellerId}, #{productId}, #{productName}, #{productImage}, #{quantity}, " +
            "#{refundAmount}, #{afterSaleType}, #{reason}, #{description}, #{proofImages}, #{status}, " +
            "#{sellerRejectCount}, NOW())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(AfterSale afterSale);

    /**
     * 根据售后单号查询
     */
    @Select("SELECT * FROM tb_after_sale WHERE after_sale_no = #{afterSaleNo}")
    AfterSale selectByAfterSaleNo(@Param("afterSaleNo") String afterSaleNo);

    /**
     * 根据ID查询
     */
    @Select("SELECT * FROM tb_after_sale WHERE id = #{id}")
    AfterSale selectById(@Param("id") Long id);

    /**
     * 根据订单商品ID查询
     */
    @Select("SELECT * FROM tb_after_sale WHERE order_item_id = #{orderItemId} ORDER BY created_at DESC")
    List<AfterSale> selectByOrderItemId(@Param("orderItemId") Long orderItemId);

    /**
     * 查询买家的售后列表
     */
    List<AfterSale> selectByCustomerId(@Param("customerId") Long customerId,
                                       @Param("status") Integer status);

    /**
     * 查询卖家的售后列表
     */
    List<AfterSale> selectBySellerId(@Param("sellerId") Long sellerId,
                                     @Param("status") Integer status);

    /**
     * 查询所有售后（管理员用）
     */
    List<AfterSale> selectAll(@Param("status") Integer status);

    /**
     * 更新售后状态
     * @deprecated 使用 updateStatus(Long, Integer, String, LocalDateTime) 替代
     */
    @Deprecated
    @Update("UPDATE tb_after_sale SET status = #{status}, updated_at = NOW() WHERE id = #{id}")
    int updateStatusSimple(@Param("id") Long id, @Param("status") Integer status);

    /**
     * 管理员更新售后状态
     */
    @Update("UPDATE tb_after_sale SET status = #{status}, " +
            "admin_remark = CASE WHEN #{remark} IS NOT NULL THEN #{remark} ELSE admin_remark END, " +
            "admin_audit_time = #{auditTime}, " +
            "updated_at = #{updateTime} " +
            "WHERE id = #{id}")
    void updateStatusByAdmin(@Param("id") Long id,
                             @Param("status") Integer status,
                             @Param("remark") String remark,
                             @Param("auditTime") LocalDateTime auditTime,
                             @Param("updateTime") LocalDateTime updateTime);

    /**
     * 商家更新售后状态
     */
    @Update("UPDATE tb_after_sale SET status = #{status}, " +
            "seller_remark = CASE WHEN #{remark} IS NOT NULL THEN #{remark} ELSE seller_remark END, " +
            "seller_handle_time = #{handleTime}, " +
            "updated_at = #{updateTime} " +
            "WHERE id = #{id}")
    void updateStatusBySeller(@Param("id") Long id,
                              @Param("status") Integer status,
                              @Param("remark") String remark,
                              @Param("handleTime") LocalDateTime handleTime,
                              @Param("updateTime") LocalDateTime updateTime);

    /**
     * 更新商家拒绝次数
     */
    @Update("UPDATE tb_after_sale SET seller_reject_count = #{count}, updated_at = NOW() WHERE id = #{id}")
    void updateSellerRejectCount(@Param("id") Long id, @Param("count") Integer count);

}