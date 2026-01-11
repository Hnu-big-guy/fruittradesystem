ALTER TABLE tb_user
    ADD COLUMN business_license VARCHAR(500) COMMENT '营业执照图片URL，多张用逗号分隔',
    ADD COLUMN license_status INT DEFAULT 0 COMMENT '执照审核状态：0-未提交，1-审核中，2-审核通过，3-审核拒绝',
    ADD COLUMN reject_reason VARCHAR(500) COMMENT '拒绝原因';