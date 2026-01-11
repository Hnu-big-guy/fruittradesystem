package com.js.fruit_trade_system.aspect;

import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.AfterThrowing;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.stereotype.Component;

/**
 * 异常日志切面
 * 统一记录Service层的异常信息
 * 便于问题排查和监控
 *
 * @author Zhang-yi-fan
 * @since 1.0
 */
@Slf4j
@Aspect
@Component
public class ExceptionLogAspect {

    /**
     * 定义切点：匹配service包下所有类的所有方法
     */
    @Pointcut("execution(* com.js.fruit_trade_system.service..*.*(..))")
    public void serviceException() {}

    /**
     * 异常通知：当方法抛出异常时记录日志
     *
     * @param joinPoint 连接点
     * @param exception 抛出的异常
     */
    @AfterThrowing(pointcut = "serviceException()", throwing = "exception")
    public void afterThrowing(JoinPoint joinPoint, Exception exception) {
        // 获取类名和方法名
        String className = joinPoint.getTarget().getClass().getSimpleName();
        String methodName = joinPoint.getSignature().getName();

        // 获取方法参数
        Object[] args = joinPoint.getArgs();
        String params = "无参数";
        if (args != null && args.length > 0) {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < args.length; i++) {
                sb.append("arg").append(i).append("=").append(args[i]);
                if (i < args.length - 1) {
                    sb.append(", ");
                }
            }
            params = sb.toString();
        }

        // 记录异常信息
        log.error("==================== Service层异常 ====================");
        log.error("异常类: {}", className);
        log.error("异常方法: {}", methodName);
        log.error("方法参数: {}", params);
        log.error("异常类型: {}", exception.getClass().getName());
        log.error("异常消息: {}", exception.getMessage());
        log.error("异常堆栈: ", exception);
        log.error("==================== 异常信息结束 ====================");
    }
}
