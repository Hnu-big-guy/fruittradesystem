//package com.js.fruit_trade_system.integration;
//
//import com.fasterxml.jackson.databind.ObjectMapper;
//import com.js.fruit_trade_system.common.Result;
//import com.js.fruit_trade_system.dto.LoginDTO;
//import com.js.fruit_trade_system.dto.RegisterDTO;
//import com.js.fruit_trade_system.dto.SendCodeDTO;
//import com.js.fruit_trade_system.vo.LoginVO;
//import org.junit.jupiter.api.Test;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
//import org.springframework.boot.test.context.SpringBootTest;
//import org.springframework.http.MediaType;
//import org.springframework.test.web.servlet.MockMvc;
//import org.springframework.test.web.servlet.MvcResult;
//
//import static org.junit.jupiter.api.Assertions.*;
//import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
//import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
//
///**
// * 认证功能集成测试
// * 测试完整的注册登录流程
// */
//// 集成测试类_wzy_251107
//@SpringBootTest(properties = {
//    "spring.main.allow-bean-definition-overriding=true",
//    "auth.interceptor.enabled=false"
//})
//@AutoConfigureMockMvc
//public class AuthIntegrationTest {
//
//    @Autowired
//    private MockMvc mockMvc;
//
//    @Autowired
//    private ObjectMapper objectMapper;
//
//    @Test
//    void testCompleteAuthFlow() throws Exception {
//        String testPhone = "13800138000";
//        String testUsername = "integrationtest";
//        String testPassword = "password123";
//
//        // 1. 发送验证码
//        SendCodeDTO sendCodeDTO = new SendCodeDTO();
//        sendCodeDTO.setPhone(testPhone);
//
//        MvcResult sendCodeResult = mockMvc.perform(post("/api/auth/code/send")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(sendCodeDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andReturn();
//
//        // 2. 用户注册
//        RegisterDTO registerDTO = new RegisterDTO();
//        registerDTO.setUsername(testUsername);
//        registerDTO.setPhone(testPhone);
//        registerDTO.setCode("123456"); // 在mock模式下使用这个验证码
//        registerDTO.setPassword(testPassword);
//        registerDTO.setConfirmPassword(testPassword);
//
//        MvcResult registerResult = mockMvc.perform(post("/api/auth/register")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(registerDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andReturn();
//
//        // 3. 用户登录
//        LoginDTO loginDTO = new LoginDTO();
//        loginDTO.setAccount(testUsername);
//        loginDTO.setPassword(testPassword);
//
//        MvcResult loginResult = mockMvc.perform(post("/api/auth/login")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(loginDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andReturn();
//
//        // 提取token
//        String responseContent = loginResult.getResponse().getContentAsString();
//        Result loginResponse = objectMapper.readValue(responseContent, Result.class);
//        LoginVO loginVO = objectMapper.convertValue(loginResponse.getData(), LoginVO.class);
//        String token = loginVO.getToken();
//
//        assertNotNull(token, "登录应该返回有效的token");
//        assertEquals(testUsername, loginVO.getUsername());
//        assertEquals(testPhone, loginVO.getPhone());
//
//        // 4. 使用token访问受保护的接口
//        mockMvc.perform(get("/api/user/info")
//                .header("Authorization", "Bearer " + token))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.data.name").value(testUsername));
//
//        // 5. 测试无效token
//        mockMvc.perform(get("/api/user/info")
//                .header("Authorization", "Bearer invalid_token"))
//                .andExpect(status().isUnauthorized());
//
//        // 6. 测试无token访问
//        mockMvc.perform(get("/api/user/info"))
//                .andExpect(status().isUnauthorized());
//    }
//
//    @Test
//    void testInvalidRegistration() throws Exception {
//        // 测试密码不一致
//        RegisterDTO registerDTO = new RegisterDTO();
//        registerDTO.setUsername("testuser");
//        registerDTO.setPhone("13800138000");
//        registerDTO.setCode("123456");
//        registerDTO.setPassword("password123");
//        registerDTO.setConfirmPassword("differentpassword");
//
//        mockMvc.perform(post("/api/auth/register")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(registerDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(0));
//    }
//
//    @Test
//    void testInvalidLogin() throws Exception {
//        LoginDTO loginDTO = new LoginDTO();
//        loginDTO.setAccount("nonexistent");
//        loginDTO.setPassword("wrongpassword");
//
//        mockMvc.perform(post("/api/auth/login")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(loginDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(0));
//    }
//
//    @Test
//    void testParameterValidation() throws Exception {
//        // 测试无效手机号格式
//        SendCodeDTO sendCodeDTO = new SendCodeDTO();
//        sendCodeDTO.setPhone("invalid_phone");
//
//        mockMvc.perform(post("/api/auth/code/send")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(sendCodeDTO)))
//                .andExpect(status().isBadRequest());
//
//        // 测试无效用户名长度
//        RegisterDTO registerDTO = new RegisterDTO();
//        registerDTO.setUsername("ab"); // 太短
//        registerDTO.setPhone("13800138000");
//        registerDTO.setCode("123456");
//        registerDTO.setPassword("password123");
//        registerDTO.setConfirmPassword("password123");
//
//        mockMvc.perform(post("/api/auth/register")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(registerDTO)))
//                .andExpect(status().isBadRequest());
//    }
//}