USE fruit_trade_system;

CREATE TABLE IF NOT EXISTS tb_notification (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '接收用户ID',
    title VARCHAR(100) NOT NULL COMMENT '通知标题',
    content TEXT NOT NULL COMMENT '通知内容',
    type ENUM('订单','系统','活动','安全') DEFAULT '系统' COMMENT '通知类型',
    is_read TINYINT DEFAULT 0 COMMENT '是否已读',
    related_id INT COMMENT '关联ID(如订单ID)',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES tb_user(id)
) COMMENT='消息通知表';