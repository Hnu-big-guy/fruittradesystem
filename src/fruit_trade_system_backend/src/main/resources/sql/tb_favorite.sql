USE fruit_trade_system;

CREATE TABLE IF NOT EXISTS tb_favorite (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id),
    UNIQUE KEY uk_user_fruit (user_id, fruit_id)
) COMMENT='收藏表';