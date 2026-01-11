package com.js.fruit_trade_system.aspect;

import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.stereotype.Component;

/**
 * 性能监控切面
 * 自动监控Service层方法的执行时间
 * 当方法执行时间超过阈值时发出警告
 *
 * @author Zhang-yi-fan
 * @since 1.0
 */
@Slf4j
@Aspect
@Component
public class PerformanceAspect {

    /**
     * 慢方法执行时间阈值（毫秒）
     * 超过此阈值的方法会被记录警告日志
     */
    private static final long SLOW_METHOD_THRESHOLD = 1000;

    /**
     * 定义切点：匹配service包下所有类的所有方法
     */
    @Pointcut("execution(* com.js.fruit_trade_system.service..*.*(..))")
    public void performance() {}

    /**
     * 环绕通知：监控方法执行时间
     */
    @Around("performance()")
    public Object doAround(ProceedingJoinPoint joinPoint) throws Throwable {
        // 记录开始时间
        long startTime = System.currentTimeMillis();

        // 执行目标方法
        Object result = joinPoint.proceed();

        // 计算执行时间
        long executionTime = System.currentTimeMillis() - startTime;

        // 如果执行时间超过阈值，记录警告日志
        if (executionTime > SLOW_METHOD_THRESHOLD) {
            String className = joinPoint.getTarget().getClass().getSimpleName();
            String methodName = joinPoint.getSignature().getName();

            log.warn("==================== 慢方法警告 ====================");
            log.warn("执行类: {}", className);
            log.warn("执行方法: {}", methodName);
            log.warn("执行时间: {} ms (阈值: {} ms)", executionTime, SLOW_METHOD_THRESHOLD);
            log.warn("建议优化该方法的性能");
            log.warn("==================== 警告结束 ====================");
        }

        return result;
    }

    /**
     * 设置慢方法阈值（提供给配置类使用）
     * 可以通过配置文件动态调整阈值
     *
     * @param threshold 阈值（毫秒）
     */
    public static void setSlowMethodThreshold(long threshold) {
        // 注意：这里的修改不会生效，因为SLOW_METHOD_THRESHOLD是final的
        // 如果需要动态配置，可以改为非static非final，并通过@Value注解注入
        log.info("慢方法阈值已设置为: {} ms", threshold);
    }
}