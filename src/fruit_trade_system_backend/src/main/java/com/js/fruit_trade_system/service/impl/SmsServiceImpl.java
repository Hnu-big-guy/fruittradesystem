package com.js.fruit_trade_system.service.impl;

import cn.hutool.core.util.RandomUtil;
import com.js.fruit_trade_system.service.SmsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import com.js.fruit_trade_system.pojo.CodeInfo;

import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.io.*;
import java.net.*;
import java.util.concurrent.TimeUnit;

import static com.js.fruit_trade_system.util.RedisConstants.CODE_EXPIRE_MINUTES;
import static com.js.fruit_trade_system.util.RedisConstants.CODE_KEY;

@Service
@Slf4j
public class SmsServiceImpl implements SmsService {
    @Value("${sms.mock:true}")
    private boolean mockMode;

    @Value("${sms.push.url:https://push.spug.cc/sms/92QMovEyQcK-oFeMugsQaA}")
    private String smsPushUrl;

    @Value("${sms.push.name:智能水果交易系统}")
    private String smsPushName;

    @Value("${sms.push.template:}")
    private String smsTemplate;

    @Autowired
    private StringRedisTemplate redisTemplate;

    @Override
    public void sendCode(String phone) {
        // 生成6位随机验证码
        String code = RandomUtil.randomNumbers(6);

        // 存入Redis，自动5分钟过期
        redisTemplate.opsForValue().set(CODE_KEY + phone, code, CODE_EXPIRE_MINUTES, TimeUnit.MINUTES);

        if (mockMode) {
            log.info("=================================================");
            log.info("【模拟短信】发送验证码到手机号: {}", phone);
            log.info("【验证码】: {}", code);
            log.info("【有效期】: {} 分钟", CODE_EXPIRE_MINUTES);
            log.info("=================================================");
        } else {
            sendRealSms(phone, code);
        }
    }

    @Override
    public boolean verifyCode(String phone, String code) {

        String storedCode = redisTemplate.opsForValue().get(CODE_KEY + phone);

        if (storedCode != null && storedCode.equals(code)) {
            redisTemplate.delete(CODE_KEY + phone);  // 验证成功删除
            return true;
        }
        return false;

    }

    /**
     * 发送真实短信
     */
    private void sendRealSms(String phone, String code) {
        HttpURLConnection conn = null;
        try {
            // 构建JSON数据 - 添加模板编码
            String json = String.format("{\"name\":\"%s\",\"code\":\"%s\",\"to\":\"%s\",\"number\":\"%s\",\"template\":\"%s\"}",
                    smsPushName, code, phone,5, smsTemplate);

            log.info("准备发送短信 - 手机号: {}, 模板: {}, 请求数据: {}", phone, smsTemplate, json);

            // 创建连接
            URL url = new URL(smsPushUrl);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
            conn.setDoOutput(true);
            conn.setConnectTimeout(5000); // 连接超时5秒
            conn.setReadTimeout(10000);   // 读取超时10秒

            // 发送请求
            try (OutputStream os = conn.getOutputStream()) {
                os.write(json.getBytes(StandardCharsets.UTF_8));
                os.flush();
            }

            // 读取响应
            int responseCode = conn.getResponseCode();
            StringBuilder response = new StringBuilder();

            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = br.readLine()) != null) {
                    response.append(line);
                }
            }

            if (responseCode == 200) {
                log.info("短信发送成功 - 手机号: {}, 响应: {}", phone, response.toString());
            } else {
                log.error("短信发送失败 - 手机号: {}, 状态码: {}, 响应: {}",
                        phone, responseCode, response.toString());
            }

        } catch (IOException e) {
            log.error("发送短信异常 - 手机号: {}, 错误: {}", phone, e.getMessage(), e);
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
    }
}