package com.js.fruit_trade_system.vo;

import com.js.fruit_trade_system.pojo.Address;
import lombok.Data;
import java.math.BigDecimal;
import java.util.List;

/**
 * 购物车结算页面VO
 */
@Data
public class CartSettlementVO {

    /**
     * 按卖家分组的购物车商品
     */
    private List<SellerCartGroup> sellerGroups;

    /**
     * 商品总金额
     */
    private BigDecimal totalAmount;

    /**
     * 运费
     */
    private BigDecimal shippingFee;

    /**
     * 优惠金额
     */
    private BigDecimal discountAmount;

    /**
     * 应付总额
     */
    private BigDecimal payAmount;

    /**
     * 选中的收货地址
     */
    private Address defaultAddress;

    /**
     * 卖家购物车分组
     */
    @Data
    public static class SellerCartGroup {
        /**
         * 卖家ID
         */
        private Long sellerId;

        /**
         * 卖家名称
         */
        private String sellerName;

        /**
         * 该卖家的商品列表
         */
        private List<CartVO> items;

        /**
         * 该卖家的小计金额
         */
        private BigDecimal subtotal;
    }
}