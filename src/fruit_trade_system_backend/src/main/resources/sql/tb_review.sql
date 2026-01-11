USE fruit_trade_system;
CREATE TABLE IF NOT EXISTS tb_review (
                                         id INT PRIMARY KEY AUTO_INCREMENT,
                                         order_id INT NOT NULL COMMENT '订单ID',
                                         user_id INT NOT NULL COMMENT '评价用户ID',
                                         fruit_id INT NOT NULL COMMENT '水果ID',
                                         seller_id INT NOT NULL COMMENT '卖家ID',
                                         rating TINYINT NOT NULL COMMENT '评分(1-5星)',
                                         content TEXT COMMENT '评价内容',
                                         images JSON COMMENT '评价图片',
                                         is_anonymous TINYINT DEFAULT 0 COMMENT '是否匿名',
                                         reply_content TEXT COMMENT '卖家回复',
                                         reply_time DATETIME COMMENT '回复时间',
                                         created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                         FOREIGN KEY (order_id) REFERENCES tb_order(id),
                                         FOREIGN KEY (user_id) REFERENCES tb_user(id),
                                         FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
                                         FOREIGN KEY (seller_id) REFERENCES tb_user(id)
) COMMENT='商品评价表';