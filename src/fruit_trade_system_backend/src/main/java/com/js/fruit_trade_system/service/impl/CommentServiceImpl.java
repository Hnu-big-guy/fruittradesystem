package com.js.fruit_trade_system.service.impl;

import com.alibaba.fastjson.JSON;
import com.js.fruit_trade_system.dto.CommentDTO;
import com.js.fruit_trade_system.mapper.CommentMapper;
import com.js.fruit_trade_system.mapper.OrderItemMapper;
import com.js.fruit_trade_system.mapper.OrderMapper;
import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.pojo.OrderItem;
import com.js.fruit_trade_system.service.CommentService;
import com.js.fruit_trade_system.vo.CommentVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.concurrent.TimeUnit;

import static com.js.fruit_trade_system.util.RedisConstants.*;

@Service
@Slf4j
public class CommentServiceImpl implements CommentService {

    @Autowired
    private CommentMapper commentMapper;

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private StringRedisTemplate redisTemplate;

    /**
     * 检查订单内指定商品是否已评论
     */
    @Override
    public boolean checkCommented(String orderNo, Long fruitId) {
        return commentMapper.checkCommented(orderNo, fruitId);
    }

    /**
     * 获取订单已评论商品数
     */
    @Override
    public int getCommentedCount(String orderNo) {
        return commentMapper.getCommentedCount(orderNo);
    }

    /**
     * 评论
     */
    @Override
    public boolean commentSeller(CommentDTO commentDTO) {
        // 插入商品评论
        commentMapper.insertComment(
                commentDTO.getOrderNo(),
                commentDTO.getCustomerId(),
                commentDTO.getSellerId(),
                commentDTO.getFruitId(),
                commentDTO.getComment()
        );

        // 清除该商品的评论缓存
        redisTemplate.delete(COMMENT_FRUIT_KEY + commentDTO.getFruitId());
        log.info("清除商品评论缓存: fruitId={}", commentDTO.getFruitId());

        // 检查订单内商品是否全部评论完毕
        Order order = orderMapper.selectByOrderNo(commentDTO.getOrderNo());
        List<OrderItem> orderItemList = orderItemMapper.selectByOrderId(order.getId());

        // 如果全部评价完，订单状态更新为已完成
        if (getCommentedCount(commentDTO.getOrderNo()) == orderItemList.size()) {
            orderMapper.updateOrderStatus(order.getId(), 5);
            log.info("订单已全部评价完成，状态更新为已完成: orderNo={}", commentDTO.getOrderNo());
        }

        return true;
    }

    /**
     * 获取某商品所有评论
     */
    @Override
    public List<CommentVO> getComments(Long fruitId) {
        String key = COMMENT_FRUIT_KEY + fruitId;

        // 1. 查缓存
        String json = redisTemplate.opsForValue().get(key);
        if (json != null) {
            return JSON.parseArray(json, CommentVO.class);
        }

        // 2. 查数据库
        List<CommentVO> comments = commentMapper.getComments(fruitId);

        // 3. 写入缓存（即使为空也缓存，防止缓存穿透）
        redisTemplate.opsForValue().set(key, JSON.toJSONString(comments), COMMENT_EXPIRE_HOURS, TimeUnit.HOURS);

        return comments;
    }

    /**
     * 获取我的所有评论
     */
    @Override
    public List<CommentVO> getMineComments(Long userId) {
        // 个人评论不缓存，数据实时性要求高
        return commentMapper.getMineComments(userId);
    }

    /**
     * 获取订单内指定商品评论
     */
    @Override
    public CommentVO getOrderFruitComment(String orderNo, Long fruitId) {
        return commentMapper.getOrderFruitComment(orderNo, fruitId);
    }

    /**
     * 获取订单内所有评论
     */
    @Override
    public List<CommentVO> getOrderComments(String orderNo) {
        return commentMapper.getOrderComments(orderNo);
    }
}