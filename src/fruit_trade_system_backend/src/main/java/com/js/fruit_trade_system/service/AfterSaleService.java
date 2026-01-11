package com.js.fruit_trade_system.service;

import com.js.fruit_trade_system.dto.AdminAuditDTO;
import com.js.fruit_trade_system.dto.CreateAfterSaleDTO;
import com.js.fruit_trade_system.dto.SellerHandleDTO;
import com.js.fruit_trade_system.vo.AfterSaleVO;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 售后Service接口
 */
@Service
public interface AfterSaleService {

    /**
     * 创建售后申请
     */
    String createAfterSale(CreateAfterSaleDTO dto);

    /**
     * 获取售后详情
     */
    AfterSaleVO getAfterSaleDetail(String afterSaleNo);

    /**
     * 获取买家的售后列表
     */
    List<AfterSaleVO> getCustomerAfterSaleList(Long customerId, Integer status);

    /**
     * 获取卖家的售后列表
     */
    List<AfterSaleVO> getSellerAfterSaleList(Long sellerId, Integer status);

    /**
     * 获取所有售后列表（管理员用）
     */
    List<AfterSaleVO> getAllAfterSaleList(Integer status);

    /**
     * 管理员审核售后
     */
    void adminAudit(AdminAuditDTO dto);

    /**
     * 商家处理售后
     */
    void sellerHandle(SellerHandleDTO dto);

    /**
     * 买家取消售后
     */
    void cancelAfterSale(Long userId, String afterSaleNo);

    /**
     * 根据订单商品ID检查是否可以申请售后
     */
    boolean canApplyAfterSale(Long orderItemId);
}
