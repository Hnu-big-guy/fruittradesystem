//package com.js.fruit_trade_system.controller;
//
//import com.fasterxml.jackson.databind.ObjectMapper;
//import com.js.fruit_trade_system.common.Result;
//import com.js.fruit_trade_system.dto.LoginDTO;
//import com.js.fruit_trade_system.dto.RegisterDTO;
//import com.js.fruit_trade_system.dto.SendCodeDTO;
//import com.js.fruit_trade_system.pojo.User;
//import com.js.fruit_trade_system.service.UserService;
//import com.js.fruit_trade_system.vo.LoginVO;
//import org.junit.jupiter.api.BeforeEach;
//import org.junit.jupiter.api.Test;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
//import org.springframework.boot.test.context.SpringBootTest;
//import org.springframework.boot.test.mock.mockito.MockBean;
//import org.springframework.http.MediaType;
//import org.springframework.test.web.servlet.MockMvc;
//import org.springframework.test.web.servlet.MvcResult;
//
//import static org.mockito.ArgumentMatchers.any;
//import static org.mockito.ArgumentMatchers.anyLong;
//import static org.mockito.Mockito.when;
//import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
//import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
//
///**
// * 用户控制器测试类
// */
//@SpringBootTest
//@AutoConfigureMockMvc
//public class UserControllerTest {
//
//    @Autowired
//    private MockMvc mockMvc;
//
//    @Autowired
//    private ObjectMapper objectMapper;
//
//    @MockBean
//    private UserService userService;
//
//    private String testToken;
//    private User testUser;
//
//    @BeforeEach
//    void setUp() {
//        // 准备测试数据
//        testToken = "Bearer eyJhbGciOiJIUzI1NiJ9.test_token";
//        testUser = new User();
//        testUser.setId(1);
//        testUser.setName("testuser");
//        testUser.setPhone("13800138000");
//        testUser.setEmail("test@example.com");
//    }
//
//    @Test
//    void testSendCode() throws Exception {
//        SendCodeDTO sendCodeDTO = new SendCodeDTO();
//        sendCodeDTO.setPhone("13800138000");
//
//        mockMvc.perform(post("/api/auth/code/send")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(sendCodeDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.msg").value("success"));
//    }
//
//    @Test
//    void testRegister() throws Exception {
//        RegisterDTO registerDTO = new RegisterDTO();
//        registerDTO.setUsername("testuser");
//        registerDTO.setPhone("13800138000");
//        registerDTO.setCode("123456");
//        registerDTO.setPassword("password123");
//        registerDTO.setConfirmPassword("password123");
//
//        mockMvc.perform(post("/api/auth/register")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(registerDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.msg").value("success"));
//    }
//
//    @Test
//    void testLogin() throws Exception {
//        LoginDTO loginDTO = new LoginDTO();
//        loginDTO.setAccount("testuser");
//        loginDTO.setPassword("password123");
//
//        LoginVO loginVO = new LoginVO(1, "testuser", "13800138000", "test_token");
//        when(userService.login(any(LoginDTO.class))).thenReturn(loginVO);
//
//        mockMvc.perform(post("/api/auth/login")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(loginDTO)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.data.username").value("testuser"));
//    }
//
//    @Test
//    void testGetCurrentUserInfo() throws Exception {
//        when(userService.getUserById(anyLong())).thenReturn(testUser);
//
//        mockMvc.perform(get("/api/user/info")
//                .header("Authorization", testToken))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.data.name").value("testuser"));
//    }
//
//    @Test
//    void testGetUserById() throws Exception {
//        when(userService.getUserById(1L)).thenReturn(testUser);
//
//        mockMvc.perform(get("/api/user/1")
//                .header("Authorization", testToken))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.data.name").value("testuser"));
//    }
//
//    @Test
//    void testUpdateUser() throws Exception {
//        User updateUser = new User();
//        updateUser.setName("updateduser");
//        updateUser.setEmail("updated@example.com");
//
//        mockMvc.perform(put("/api/user/update")
//                .header("Authorization", testToken)
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(updateUser)))
//                .andExpect(status().isOk())
//                .andExpect(jsonPath("$.code").value(1))
//                .andExpect(jsonPath("$.msg").value("success"));
//    }
//
//    @Test
//    void testAccessProtectedEndpointWithoutToken() throws Exception {
//        mockMvc.perform(get("/api/user/info"))
//                .andExpect(status().isUnauthorized())
//                .andExpect(content().json("{\"code\":401,\"message\":\"未登录或登录已过期\"}"));
//    }
//
//    @Test
//    void testInvalidPhoneFormat() throws Exception {
//        SendCodeDTO sendCodeDTO = new SendCodeDTO();
//        sendCodeDTO.setPhone("invalid_phone");
//
//        mockMvc.perform(post("/api/auth/code/send")
//                .contentType(MediaType.APPLICATION_JSON)
//                .content(objectMapper.writeValueAsString(sendCodeDTO)))
//                .andExpect(status().isBadRequest());
//    }
//}