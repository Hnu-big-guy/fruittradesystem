package com.js.fruit_trade_system.exception;

import com.js.fruit_trade_system.common.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.sql.SQLIntegrityConstraintViolationException;
import java.util.stream.Collectors;

/**
 * 全局异常处理器
 * 统一处理系统中的异常
 */
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    public GlobalExceptionHandler() {
        log.info("==================== GlobalExceptionHandler 已初始化 ====================");
    }

    /**
     * 处理参数验证异常
     */
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public Result handleValidationException(MethodArgumentNotValidException e) {
        BindingResult bindingResult = e.getBindingResult();
        String errorMessage = bindingResult.getFieldErrors().stream()
                .map(FieldError::getDefaultMessage)
                .collect(Collectors.joining(", "));

        log.error("参数验证失败: {}", errorMessage);
        return Result.error(errorMessage);
    }

    /**
     * 处理业务异常
     */
    @ExceptionHandler(BusinessException.class)
    public Result handleBusinessException(BusinessException e) {
        log.error("业务异常: {}", e.getMessage());
        return Result.error(e.getMessage());
    }

    /**
     * 处理数据完整性异常（外键约束、唯一约束等）
     * 注意：这个方法要放在 RuntimeException 之前，因为 DataIntegrityViolationException 继承自 RuntimeException
     */
    @ExceptionHandler(DataIntegrityViolationException.class)
    public Result handleDataIntegrityViolationException(DataIntegrityViolationException e) {
        log.error("==================== 捕获到数据完整性异常 ====================");
        log.error("数据完整性异常: ", e);

        String message = e.getMessage();
        String userMessage = "操作失败";

        // 解析具体的错误类型，返回友好提示
        if (message != null) {
            if (message.contains("foreign key constraint fails")) {
                // 外键约束违反
                if (message.contains("fk_fruit_category_name") || message.contains("`type`")) {
                    userMessage = "商品分类不存在，请先创建对应的分类";
                } else if (message.contains("seller_id")) {
                    userMessage = "商家信息不存在";
                } else {
                    userMessage = "关联数据不存在，请检查相关信息";
                }
            } else if (message.contains("Duplicate entry")) {
                // 唯一键冲突
                if (message.contains("product_no")) {
                    userMessage = "商品编号已存在";
                } else if (message.contains("username")) {
                    userMessage = "用户名已存在";
                } else if (message.contains("phone")) {
                    userMessage = "手机号已注册";
                } else {
                    userMessage = "数据已存在，请勿重复添加";
                }
            } else if (message.contains("cannot be null")) {
                // 非空约束
                userMessage = "必填信息不能为空";
            } else if (message.contains("Data too long")) {
                // 数据过长
                userMessage = "输入内容过长，请精简后重试";
            }
        }

        log.error("返回给前端的消息: {}", userMessage);
        return Result.error(userMessage);
    }

    /**
     * 处理重复键异常
     */
    @ExceptionHandler(DuplicateKeyException.class)
    public Result handleDuplicateKeyException(DuplicateKeyException e) {
        log.error("数据重复异常: ", e);

        String message = e.getMessage();
        String userMessage = "数据已存在";

        if (message != null) {
            if (message.contains("product_no")) {
                userMessage = "商品编号已存在";
            } else if (message.contains("username")) {
                userMessage = "用户名已存在";
            } else if (message.contains("phone")) {
                userMessage = "手机号已注册";
            }
        }

        return Result.error(userMessage);
    }

    /**
     * 处理SQL完整性约束异常
     */
    @ExceptionHandler(SQLIntegrityConstraintViolationException.class)
    public Result handleSQLIntegrityConstraintViolationException(SQLIntegrityConstraintViolationException e) {
        log.error("SQL完整性约束异常: ", e);
        return Result.error("数据操作失败，请检查输入信息");
    }

    /**
     * 处理运行时异常
     */
    @ExceptionHandler(RuntimeException.class)
    public Result handleRuntimeException(RuntimeException e) {
        log.error("运行时异常: ", e);

        // 如果是已知的业务异常消息，直接返回
        String message = e.getMessage();
        if (message != null && isBusinessMessage(message)) {
            return Result.error(message);
        }

        // 否则返回通用错误
        return Result.error("系统错误，请联系管理员");
    }

    /**
     * 处理其他异常
     */
    @ExceptionHandler(Exception.class)
    public Result handleException(Exception e) {
        log.error("系统异常: ", e);
        return Result.error("系统错误，请联系管理员");
    }

    /**
     * 判断是否为业务相关的错误消息
     */
    private boolean isBusinessMessage(String message) {
        String[] keywords = {
                "已存在", "已注册", "不一致", "验证码",
                "不存在", "密码错误", "格式错误", "已过期",
                "余额不足", "库存不足", "权限不足", "未登录"
        };

        for (String keyword : keywords) {
            if (message.contains(keyword)) {
                return true;
            }
        }
        return false;
    }
}