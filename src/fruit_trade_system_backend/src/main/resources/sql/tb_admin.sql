-- 创建数据库
CREATE DATABASE IF NOT EXISTS fruit_trade_system DEFAULT CHARACTER SET utf8mb4;

USE fruit_trade_system;

CREATE TABLE IF NOT EXISTS tb_admin (
                                        id INT PRIMARY KEY AUTO_INCREMENT,
                                        username VARCHAR(50) UNIQUE NOT NULL,
                                        password VARCHAR(255) NOT NULL,
                                        email VARCHAR(100),
                                        phone VARCHAR(20),
                                        real_name VARCHAR(50),
                                        role ENUM('super_admin', 'admin') DEFAULT 'admin',
                                        status TINYINT DEFAULT 1,
                                        last_login_time DATETIME,
                                        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
                                        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员表';
-- 插入超级管理员
INSERT INTO tb_admin (username, password, email, phone, real_name, role, status, created_at, updated_at) VALUES
                                                                                                             ('superadmin', '123456', 'superadmin@fruits.com', '13800138000', '张超级', 'super_admin', 1, NOW(), NOW()),
                                                                                                             ('admin', 'admin123', 'admin@fruits.com', '13800138001', '李管理员', 'admin', 1, NOW(), NOW()),
                                                                                                             ('fruitmaster', 'fruit888', 'master@fruits.com', '13800138002', '王果神', 'super_admin', 1, NOW(), NOW());

-- 插入普通管理员
INSERT INTO tb_admin (username, password, email, phone, real_name, role, status, created_at, updated_at) VALUES
                                                                                                             ('manager1', 'mgr111', 'manager1@fruits.com', '13900139001', '赵经理', 'admin', 1, NOW(), NOW()),
                                                                                                             ('manager2', 'mgr222', 'manager2@fruits.com', '13900139002', '钱助理', 'admin', 1, NOW(), NOW()),
                                                                                                             ('operator1', 'opr111', 'operator1@fruits.com', '13900139003', '孙操作员', 'admin', 0, NOW(), NOW()); -- 禁用状态