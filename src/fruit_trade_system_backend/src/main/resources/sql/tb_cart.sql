CREATE TABLE IF NOT EXISTS tb_cart (
                                       id INT PRIMARY KEY AUTO_INCREMENT,
                                       user_id INT NOT NULL COMMENT '用户ID',
                                       fruit_id INT NOT NULL COMMENT '水果ID',
                                       quantity DECIMAL(8,2) NOT NULL COMMENT '数量',
                                       selected TINYINT DEFAULT 1 COMMENT '是否选中(1:是,0:否)',
                                       created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                       updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                       FOREIGN KEY (user_id) REFERENCES tb_user(id),
                                       FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
                                       UNIQUE KEY uk_user_fruit (user_id, fruit_id)
) COMMENT='购物车表';