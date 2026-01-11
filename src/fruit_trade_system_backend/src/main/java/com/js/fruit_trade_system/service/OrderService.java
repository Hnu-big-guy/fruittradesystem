package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.CreateOrderDTO;
import com.js.fruit_trade_system.dto.DirectBuyDTO;
import com.js.fruit_trade_system.pojo.Order;
import com.js.fruit_trade_system.vo.OrderStatusLogVO;
import com.js.fruit_trade_system.vo.OrderVO;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 订单Service接口
 */
@Service
public interface OrderService {

    /**
     * 创建订单（从购物车）
     * 如果订单使用了优惠券，会自动标记优惠券为已使用
     */
    String createOrderFromCart(CreateOrderDTO dto);

    /**
     * 直接购买（从商品详情页）
     * @param dto 直接购买参数
     * @return 订单号
     */
    String directBuy(DirectBuyDTO dto);

    /**
     * 根据订单号查询订单详情
     */
    OrderVO getOrderDetail(String orderNo);

    /**
     * 获取订单列表（买家）
     */
    List<OrderVO> getUserOrderList(Long userId, Integer orderStatus);

    /**
     * 获取订单列表（卖家）
     */
    List<OrderVO> getSellerOrderList(Long sellerId, Integer orderStatus);

    /**
     * 取消订单
     */
    void cancelOrder(Long userId, String orderNo, String cancelReason);

    /**
     * 确认收货
     * 确认收货后，如果订单金额超过100元，会自动发放累计消费优惠券（减20元）
     */
    void confirmReceipt(Long userId, String orderNo);

    /**
     * 发货
     */
    void deliverOrder(Long sellerId, String orderNo, String deliveryCompany, String deliveryNo);

    /**
     * 查询订单状态变更记录
     */
    List<OrderStatusLogVO> getOrderStatusLogs(String orderNo);

    /**
     * 取消超时订单（供定时任务调用）
     * @param order 要取消的订单
     */
    void cancelExpiredOrder(Order order);
}