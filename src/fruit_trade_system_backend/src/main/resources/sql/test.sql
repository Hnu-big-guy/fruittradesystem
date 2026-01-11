Use fruit_trading_sys;


desc tb_user_coupons;

ALTER TABLE tb_after_sale
    ADD COLUMN seller_reject_count INT DEFAULT 0 COMMENT '商家拒绝次数' AFTER status;

UPDATE tb_after_sale
SET status = CASE
                 WHEN status = 1 THEN 1  -- 待审核 -> 待商家审核
                 WHEN status = 2 THEN 2  -- 待商家处理 -> 待管理员仲裁
                 WHEN status = 3 THEN 3  -- 商家同意 -> 退款处理中
                 WHEN status = 4 THEN 5  -- 商家拒绝 -> 已驳回
                 WHEN status = 5 THEN 5  -- 管理员拒绝 -> 已驳回
                 WHEN status = 6 THEN 4  -- 已完成 -> 已完成
                 WHEN status = 7 THEN 6  -- 已取消 -> 已取消
                 ELSE status
    END;

ALTER TABLE tb_after_sale
    MODIFY COLUMN status TINYINT COMMENT '1: 待商家审核
2: 待管理员仲裁（商家已拒绝）
3: 退款处理中
4: 已完成
5: 已驳回（管理员支持商家）
6: 已取消
7: 强制执行中';
