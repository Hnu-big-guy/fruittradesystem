package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.Follow;
import com.js.fruit_trade_system.pojo.FollowSeller;
import com.js.fruit_trade_system.pojo.FollowUser;
import org.apache.ibatis.annotations.*;

import java.util.List;

/**
 * 关注管理Mapper接口
 */
@Mapper
public interface FollowMapper {

    /**
     * 添加关注关系
     */
    @Insert("INSERT INTO tb_follow (customer_id, seller_id, create_time) VALUES (#{customerId}, #{sellerId}, #{createTime})")
    int insert(Follow follow);

    /**
     * 删除关注关系
     */
    @Delete("DELETE FROM tb_follow WHERE customer_id = #{customerId} AND seller_id = #{sellerId}")
    int delete(@Param("customerId") Long customerId, @Param("sellerId") Long sellerId);

    /**
     * 检查是否已关注
     */
    @Select("SELECT COUNT(*) FROM tb_follow WHERE customer_id = #{customerId} AND seller_id = #{sellerId}")
    int checkFollow(@Param("customerId") Long customerId, @Param("sellerId") Long sellerId);

    /**
     * 根据买家ID查询关注的卖家列表(连表查询用户信息)
     */
    @Select("SELECT u.id, u.username, u.phone, u.email, u.avatar, u.user_no, u.slogan, " +
            "u.gender, u.birthday, u.status, u.user_level, u.credit, " +
            "u.created_at, u.updated_at, u.deleted_at, u.shop_name " +
            "FROM tb_user u " +
            "INNER JOIN tb_follow f ON u.id = f.seller_id " +
            "WHERE f.customer_id = #{customerId} AND u.deleted_at IS NULL " +
            "ORDER BY f.create_time DESC")
    @Results({
            @Result(property = "userNo", column = "user_no"),
            @Result(property = "userLevel", column = "user_level"),
            @Result(property = "createdAt", column = "created_at"),
            @Result(property = "updatedAt", column = "updated_at"),
            @Result(property = "deletedAt", column = "deleted_at"),
            @Result(property = "shopName", column = "shop_name")
    })
    List<FollowSeller> findSellersByCustomerId(@Param("customerId") Long customerId);

    /**
     * 根据卖家ID查询粉丝列表(连表查询用户信息)
     */
    @Select("SELECT u.id, u.username, u.phone, u.email, u.avatar, u.user_no, u.slogan, " +
            "u.gender, u.birthday, u.status, u.user_level, u.credit, " +
            "u.created_at, u.updated_at, u.deleted_at " +
            "FROM tb_user u " +
            "INNER JOIN tb_follow f ON u.id = f.customer_id " +
            "WHERE f.seller_id = #{sellerId} AND u.deleted_at IS NULL " +
            "ORDER BY f.create_time DESC")
    @Results({
            @Result(property = "userNo", column = "user_no"),
            @Result(property = "userLevel", column = "user_level"),
            @Result(property = "createdAt", column = "created_at"),
            @Result(property = "updatedAt", column = "updated_at"),
            @Result(property = "deletedAt", column = "deleted_at")
    })
    List<FollowUser> findUsersBySellerId(@Param("sellerId") Long sellerId);

    /**
     * 统计用户关注数量
     */
    @Select("SELECT COUNT(*) FROM tb_follow WHERE customer_id = #{customerId}")
    int countFollowing(@Param("customerId") Long customerId);

    /**
     * 统计卖家粉丝数量
     */
    @Select("SELECT COUNT(*) FROM tb_follow WHERE seller_id = #{sellerId}")
    int countFollowers(@Param("sellerId") Long sellerId);

    /**
     * 查询所有关注记录（用于缓存预热）
     */
    @Select("SELECT id, customer_id, seller_id, create_time FROM tb_follow")
    List<Follow> findAll();
}