package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.CommentDTO;
import com.js.fruit_trade_system.vo.CommentVO;

import java.util.List;

public interface CommentService {

    /**
     * 检查订单内指定商品是否已评论
     */
    boolean checkCommented(String orderNo, Long fruitId);

    /**
     * 获取订单已评论商品数
     */
    int getCommentedCount(String orderNo);

    /**
     * 评论
     */
    boolean commentSeller(CommentDTO commentDTO);

    /**
     * 获取某商品所有评论
     */
    List<CommentVO> getComments(Long fruitId);

    /**
     * 获取我的所有评论
     */
    List<CommentVO> getMineComments(Long userId);

    /**
     * 获取订单内指定商品评论
     */
    CommentVO getOrderFruitComment(String orderNo, Long fruitId);

    /**
     * 获取订单内所有评论
     */
    List<CommentVO> getOrderComments(String orderNo);
}
