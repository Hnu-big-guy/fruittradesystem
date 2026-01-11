package com.js.fruit_trade_system.mapper;

import com.js.fruit_trade_system.pojo.AfterSaleLog;
import org.apache.ibatis.annotations.*;
import java.util.List;

/**
 * 售后日志Mapper接口
 */
@Mapper
public interface AfterSaleLogMapper {

    /**
     * 插入日志
     */
    @Insert("INSERT INTO tb_after_sale_log(after_sale_id, from_status, to_status, " +
            "operator_type, operator_id, remark, created_at) " +
            "VALUES(#{afterSaleId}, #{fromStatus}, #{toStatus}, #{operatorType}, " +
            "#{operatorId}, #{remark}, NOW())")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    int insert(AfterSaleLog log);

    /**
     * 根据售后ID查询日志列表
     */
    @Select("SELECT * FROM tb_after_sale_log WHERE after_sale_id = #{afterSaleId} " +
            "ORDER BY created_at DESC")
    List<AfterSaleLog> selectByAfterSaleId(@Param("afterSaleId") Long afterSaleId);
}