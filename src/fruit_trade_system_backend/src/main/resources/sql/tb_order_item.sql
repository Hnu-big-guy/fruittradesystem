USE fruit_trade_system;

CREATE TABLE IF NOT EXISTS tb_order_item (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL COMMENT '订单ID',
    fruit_id INT NOT NULL COMMENT '水果ID',
    fruit_name VARCHAR(100) NOT NULL COMMENT '水果名称(快照)',
    fruit_price DECIMAL(10,2) NOT NULL COMMENT '单价(快照)',
    quantity DECIMAL(8,2) NOT NULL COMMENT '购买数量',
    subtotal DECIMAL(10,2) NOT NULL COMMENT '小计金额',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES tb_order(id),
    FOREIGN KEY (fruit_id) REFERENCES tb_fruit(id)
) COMMENT='订单商品明细表';