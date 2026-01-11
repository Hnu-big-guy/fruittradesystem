USE fruit_trade_system;
CREATE TABLE IF NOT EXISTS tb_address (
                                          id INT PRIMARY KEY AUTO_INCREMENT,
                                          user_id INT NOT NULL COMMENT '用户ID',
                                          consignee VARCHAR(50) NOT NULL COMMENT '收货人',
                                          phone VARCHAR(20) NOT NULL COMMENT '手机号',
                                          province VARCHAR(50) NOT NULL COMMENT '省',
                                          city VARCHAR(50) NOT NULL COMMENT '市',
                                          district VARCHAR(50) NOT NULL COMMENT '区',
                                          detail_address VARCHAR(200) NOT NULL COMMENT '详细地址',
                                          is_default TINYINT DEFAULT 0 COMMENT '是否默认地址',
                                          created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                          updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                          FOREIGN KEY (user_id) REFERENCES tb_user(id)
) COMMENT='用户地址表';