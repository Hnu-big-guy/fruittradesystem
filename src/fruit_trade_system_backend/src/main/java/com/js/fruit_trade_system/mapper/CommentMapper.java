package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.vo.CommentVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CommentMapper {

    /**
     * 检查订单内指定商品是否已评论
     */
    boolean checkCommented(@Param("orderNo") String orderNo, @Param("fruitId") Long fruitId);

    /**
     * 获取订单已评论商品数
     */
    int getCommentedCount(@Param("orderNo") String orderNo);

    /**
     * 插入评论
     */
    boolean insertComment(
            @Param("orderNo") String orderNo,
            @Param("customerId") Long customerId,
            @Param("sellerId") Long sellerId,
            @Param("fruitId") Long fruitId,
            @Param("comment") String comment);

    /**
     * 获取某商品所有评论
     */
    List<CommentVO> getComments(@Param("fruitId") Long fruitId);

    /**
     * 获取我的所有评论
     */
    List<CommentVO> getMineComments(@Param("userId") Long userId);

    /**
     * 获取订单内指定商品评论
     */
    CommentVO getOrderFruitComment(@Param("orderNo") String orderNo, @Param("fruitId") Long fruitId);

    /**
     * 获取订单内所有评论
     */
    List<CommentVO> getOrderComments(@Param("orderNo") String orderNo);
}
