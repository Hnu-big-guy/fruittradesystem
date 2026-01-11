USE fruit_trade_system;
CREATE TABLE IF NOT EXISTS tb_order (
                                        id INT PRIMARY KEY AUTO_INCREMENT,
                                        order_no VARCHAR(50) UNIQUE NOT NULL COMMENT '订单编号',
                                        buyer_id INT NOT NULL COMMENT '买家ID',
                                        seller_id INT NOT NULL COMMENT '卖家ID',
                                        total_amount DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
                                        actual_amount DECIMAL(10,2) NOT NULL COMMENT '实付金额',
                                        order_status ENUM('待付款','待发货','待收货','已完成','已取消','退款中') DEFAULT '待付款',
                                        payment_status ENUM('未支付','已支付','支付失败','已退款') DEFAULT '未支付',
                                        payment_time DATETIME COMMENT '支付时间',
                                        delivery_time DATETIME COMMENT '发货时间',
                                        receive_time DATETIME COMMENT '收货时间',
                                        cancel_time DATETIME COMMENT '取消时间',
                                        cancel_reason VARCHAR(200) COMMENT '取消原因',
                                        buyer_notes VARCHAR(200) COMMENT '买家备注',
                                        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                        FOREIGN KEY (buyer_id) REFERENCES tb_user(id),
                                        FOREIGN KEY (seller_id) REFERENCES tb_user(id)
) COMMENT='订单表';