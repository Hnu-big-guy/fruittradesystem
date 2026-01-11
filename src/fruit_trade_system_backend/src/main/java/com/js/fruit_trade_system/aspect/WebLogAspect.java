package com.js.fruit_trade_system.aspect;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.multipart.MultipartFile;

import java.util.Arrays;

/**
 * Web层日志切面
 * 自动记录所有Controller的请求信息、响应结果和执行时间
 *
 * @author Zhang-yi-fan
 * @since 1.0
 */
@Slf4j
@Aspect
@Component
public class WebLogAspect {

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 定义切点：匹配controller包下所有类的所有方法
     */
    @Pointcut("execution(* com.js.fruit_trade_system.controller..*.*(..))")
    public void webLog() {}

    /**
     * 环绕通知：记录请求和响应信息
     */
    @Around("webLog()")
    public Object doAround(ProceedingJoinPoint joinPoint) throws Throwable {
        long startTime = System.currentTimeMillis();

        // 获取请求信息
        ServletRequestAttributes attributes =
                (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();

        if (attributes == null) {
            // 非HTTP请求场景，直接执行
            return joinPoint.proceed();
        }

        HttpServletRequest request = attributes.getRequest();

        // 收集请求信息
        String uri = request.getRequestURI();
        String method = request.getMethod();
        String ip = getIpAddress(request);
        String classMethod = joinPoint.getSignature().getDeclaringTypeName()
                + "." + joinPoint.getSignature().getName();

        // 获取请求参数
        Object[] args = joinPoint.getArgs();
        String params = getRequestParams(args);

        // 记录请求信息
        log.info("==================== 开始请求 ====================");
        log.info("请求URI: {}", uri);
        log.info("请求方式: {}", method);
        log.info("请求IP: {}", ip);
        log.info("执行方法: {}", classMethod);
        log.info("请求参数: {}", params);

        Object result = null;
        try {
            // 执行目标方法
            result = joinPoint.proceed();

            // 计算执行时间
            long executionTime = System.currentTimeMillis() - startTime;

            // 记录响应信息
            String response = getResponseString(result);
            log.info("响应结果: {}", response);
            log.info("执行时间: {} ms", executionTime);
            log.info("==================== 请求结束 ====================");

            return result;
        } catch (Throwable e) {
            // 记录异常信息
            long executionTime = System.currentTimeMillis() - startTime;
            log.error("==================== 请求异常 ====================");
            log.error("异常信息: {}", e.getMessage());
            log.error("执行时间: {} ms", executionTime);
            log.error("==================== 异常结束 ====================");
            throw e;
        }
    }

    /**
     * 获取请求参数的JSON字符串
     */
    private String getRequestParams(Object[] args) {
        if (args == null || args.length == 0) {
            return "无参数";
        }

        try {
            // 过滤掉不需要记录的参数类型
            Object[] filteredArgs = Arrays.stream(args)
                    .filter(arg -> !(arg instanceof HttpServletRequest)
                            && !(arg instanceof HttpServletResponse)
                            && !(arg instanceof MultipartFile))
                    .toArray();

            if (filteredArgs.length == 0) {
                return "无业务参数";
            }

            return objectMapper.writeValueAsString(filteredArgs);
        } catch (Exception e) {
            log.warn("请求参数序列化失败: {}", e.getMessage());
            return "参数序列化失败";
        }
    }

    /**
     * 获取响应结果的JSON字符串
     */
    private String getResponseString(Object result) {
        if (result == null) {
            return "null";
        }

        try {
            String resultStr = objectMapper.writeValueAsString(result);
            // 限制日志长度，避免过长
            if (resultStr.length() > 1000) {
                return resultStr.substring(0, 1000) + "...(已截断)";
            }
            return resultStr;
        } catch (Exception e) {
            log.warn("响应结果序列化失败: {}", e.getMessage());
            return "结果序列化失败";
        }
    }

    /**
     * 获取真实的客户端IP地址
     * 考虑了代理、负载均衡等场景
     */
    private String getIpAddress(HttpServletRequest request) {
        String ip = request.getHeader("X-Forwarded-For");

        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("X-Real-IP");
        }
        if (ip == null || ip.isEmpty() || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }

        // 对于通过多个代理的情况，第一个IP为客户端真实IP
        if (ip != null && ip.contains(",")) {
            ip = ip.split(",")[0].trim();
        }

        return ip;
    }
}

