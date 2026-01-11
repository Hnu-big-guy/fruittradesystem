package com.js.fruit_trade_system.aspect;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.js.fruit_trade_system.annotation.BusinessLog;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.stereotype.Component;

import java.lang.reflect.Method;

/**
 * 业务日志切面
 * 记录标注了@BusinessLog注解的方法的执行信息
 * 用于重要业务操作的日志记录
 *
 * @author Zhang-yi-fan
 * @since 1.0
 */
@Slf4j
@Aspect
@Component
public class BusinessLogAspect {

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 定义切点：匹配所有标注了@BusinessLog注解的方法
     */
    @Pointcut("@annotation(com.js.fruit_trade_system.annotation.BusinessLog)")
    public void businessLog() {}

    /**
     * 环绕通知：记录业务操作日志
     */
    @Around("businessLog()")
    public Object doAround(ProceedingJoinPoint joinPoint) throws Throwable {
        long startTime = System.currentTimeMillis();

        // 获取方法签名
        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();

        // 获取@BusinessLog注解
        BusinessLog businessLog = method.getAnnotation(BusinessLog.class);
        String module = businessLog.module();
        String operation = businessLog.operation();
        boolean recordParams = businessLog.recordParams();
        boolean recordResult = businessLog.recordResult();

        // 获取类名和方法名
        String className = joinPoint.getTarget().getClass().getSimpleName();
        String methodName = signature.getName();

        // 记录业务操作开始
        log.info("==================== 业务操作开始 ====================");
        log.info("业务模块: {}", module);
        log.info("业务操作: {}", operation);
        log.info("执行方法: {}.{}", className, methodName);

        // 记录方法参数
        if (recordParams) {
            Object[] args = joinPoint.getArgs();
            if (args != null && args.length > 0) {
                try {
                    String paramsJson = objectMapper.writeValueAsString(args);
                    log.info("方法参数: {}", paramsJson);
                } catch (Exception e) {
                    log.warn("参数序列化失败: {}", e.getMessage());
                }
            } else {
                log.info("方法参数: 无参数");
            }
        }

        Object result = null;
        try {
            // 执行目标方法
            result = joinPoint.proceed();

            // 计算执行时间
            long executionTime = System.currentTimeMillis() - startTime;

            // 记录返回值
            if (recordResult && result != null) {
                try {
                    String resultJson = objectMapper.writeValueAsString(result);
                    // 限制日志长度
                    if (resultJson.length() > 500) {
                        resultJson = resultJson.substring(0, 500) + "...(已截断)";
                    }
                    log.info("返回结果: {}", resultJson);
                } catch (Exception e) {
                    log.warn("返回值序列化失败: {}", e.getMessage());
                }
            }

            log.info("执行时间: {} ms", executionTime);
            log.info("==================== 业务操作成功 ====================");

            return result;
        } catch (Throwable e) {
            // 记录异常信息
            long executionTime = System.currentTimeMillis() - startTime;

            log.error("==================== 业务操作失败 ====================");
            log.error("异常类型: {}", e.getClass().getName());
            log.error("异常消息: {}", e.getMessage());
            log.error("执行时间: {} ms", executionTime);

            // 记录完整堆栈（可选，根据需要开启）
            // log.error("异常堆栈: ", e);

            throw e;
        }
    }
}
