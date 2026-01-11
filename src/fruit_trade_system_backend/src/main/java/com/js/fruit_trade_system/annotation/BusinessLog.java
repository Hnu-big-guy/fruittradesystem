package com.js.fruit_trade_system.annotation;

import java.lang.annotation.*;

/**
 * 业务日志注解
 * 用于标记需要记录业务日志的方法
 *
 * @author Zhang-yi-fan
 * @since 1.0
 */
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface BusinessLog {
    /**
     * 业务模块名称
     * 例如: "用户管理"、"订单管理"、"商品管理"
     */
    String module() default "";

    /**
     * 业务操作描述
     * 例如: "用户登录"、"创建订单"、"更新商品"
     */
    String operation() default "";

    /**
     * 是否记录方法参数
     * 默认: true
     */
    boolean recordParams() default true;

    /**
     * 是否记录方法返回值
     * 默认: true
     */
    boolean recordResult() default true;
}
