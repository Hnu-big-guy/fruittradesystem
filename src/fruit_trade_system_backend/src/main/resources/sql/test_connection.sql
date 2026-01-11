-- 测试数据库连接和基础操作
CREATE DATABASE IF NOT EXISTS fruit_trade_system_test DEFAULT CHARACTER SET utf8mb4;
USE fruit_trade_system_test;

-- 创建测试表
CREATE TABLE IF NOT EXISTS test_table (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 插入测试数据
INSERT INTO test_table (name) VALUES ('测试数据1'), ('测试数据2');

-- 查询测试数据
SELECT '数据库连接测试成功！' AS message;
SELECT * FROM test_table;

-- 清理测试
DROP TABLE test_table;
DROP DATABASE fruit_trade_system_test;