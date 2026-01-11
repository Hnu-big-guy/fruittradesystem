//package com.js.fruit_trade_system;
//
//import com.js.fruit_trade_system.mapper.AdminMapper;
//import com.js.fruit_trade_system.mapper.UserMapper;
//import com.js.fruit_trade_system.pojo.Admin;
//import com.js.fruit_trade_system.pojo.User;
//import com.js.fruit_trade_system.service.AdminService;
//import org.junit.jupiter.api.Test;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.boot.test.context.SpringBootTest;
//import org.springframework.transaction.annotation.Transactional;
//
//import java.time.LocalDateTime;
//import java.util.Date;
//import java.util.List;
//
//import static org.junit.jupiter.api.Assertions.*;
//
//@SpringBootTest
//@Transactional
//class FruitTradeSystemApplicationTests {
//
//  @Autowired
//  private AdminMapper adminMapper;
//
//  @Autowired
//  private UserMapper userMapper;
//
//  @Autowired
//  private AdminService adminService;
//
//  // ========== 管理员基础功能测试 ==========
//
//  @Test
//  void testAdminLogin() {
//    System.out.println("=== 测试管理员登录 ===");
//
//    // 测试正确密码登录
//    Admin admin = adminMapper.login("superadmin", "123456");
//    assertNotNull(admin, "超级管理员登录应该成功");
//    System.out.println("登录成功: " + admin.getRealName() + " - 角色: " + admin.getRole());
//
//    // 测试错误密码登录
//    Admin failedAdmin = adminMapper.login("superadmin", "wrongpassword");
//    assertNull(failedAdmin, "错误密码应该登录失败");
//
//    // 测试不存在的用户
//    Admin notExistAdmin = adminMapper.login("notexist", "123456");
//    assertNull(notExistAdmin, "不存在的用户应该登录失败");
//
//    System.out.println("管理员登录测试通过 ✓");
//  }
//
//  @Test
//  void testFindAllAdmins() {
//    System.out.println("=== 测试查询所有管理员 ===");
//
//    List<Admin> admins = adminMapper.findAll();
//    assertFalse(admins.isEmpty(), "管理员列表不应为空");
//
//    System.out.println("管理员总数: " + admins.size());
//    for (Admin admin : admins) {
//      System.out.println("管理员: " + admin.getUsername() + " - " + admin.getRealName() + " - 状态: " + admin.getStatus());
//    }
//
//    System.out.println("查询所有管理员测试通过 ✓");
//  }
//
//  @Test
//  void testFindAdminById() {
//    System.out.println("=== 测试根据ID查询管理员 ===");
//
//    Admin admin = adminMapper.findById(1);
//    assertNotNull(admin, "ID为1的管理员应该存在");
//    assertEquals("superadmin", admin.getUsername(), "用户名应该匹配");
//
//    System.out.println("找到管理员: " + admin.getRealName() + " - 邮箱: " + admin.getEmail());
//    System.out.println("根据ID查询管理员测试通过 ✓");
//  }
//
//  // ========== 用户管理功能测试 ==========
//
//  @Test
//  void testFindAllUsers() {
//    System.out.println("=== 测试查询所有用户 ===");
//
//    List<User> users = userMapper.findAllUsers();
//    assertFalse(users.isEmpty(), "用户列表不应为空");
//
//    System.out.println("启用用户总数: " + users.size());
//    for (User user : users) {
//      System.out.println("用户: " + user.getName() + " - " + user.getEmail() + " - 状态: " + user.getStatus());
//    }
//
//    System.out.println("查询所有用户测试通过 ✓");
//  }
//
//  @Test
//  void testFindUserById() {
//    System.out.println("=== 测试根据ID查询用户 ===");
//
//    User user = userMapper.findById(1);
//    assertNotNull(user, "ID为1的用户应该存在");
//    assertEquals("张三", user.getName(), "用户名应该匹配");
//
//    System.out.println("找到用户: " + user.getName() + " - 手机: " + user.getPhone());
//    System.out.println("根据ID查询用户测试通过 ✓");
//  }
//
//  @Test
//  void testUserLogin() {
//    System.out.println("=== 测试用户登录 ===");
//
//    User user = userMapper.findByUsername("张三");
//    assertNotNull(user, "用户张三应该存在");
//
//    // 模拟登录验证
//    if (user != null && "user123".equals(user.getPassword()) && user.getStatus() == 1) {
//      System.out.println("用户登录成功: " + user.getName());
//    } else {
//      fail("用户登录应该成功");
//    }
//
//    System.out.println("用户登录测试通过 ✓");
//  }
//
//  // ========== 管理员服务层测试 ==========
//
//  @Test
//  void testAdminServiceLogin() {
//    System.out.println("=== 测试管理员服务层登录 ===");
//
//    Admin admin = adminService.login("admin", "admin123");
//    assertNotNull(admin, "管理员服务登录应该成功");
//    assertEquals("李管理员", admin.getRealName(), "真实姓名应该匹配");
//
//    System.out.println("服务层登录成功: " + admin.getRealName());
//    System.out.println("管理员服务层登录测试通过 ✓");
//  }
//
//  @Test
//  void testGetAllUsersThroughService() {
//    System.out.println("=== 测试通过服务层获取用户 ===");
//
//    List<User> users = adminService.getAllUsers();
//    assertFalse(users.isEmpty(), "通过服务层获取的用户列表不应为空");
//
//    System.out.println("通过服务层获取用户数量: " + users.size());
//    users.forEach(user ->
//        System.out.println("用户: " + user.getName() + " - 状态: " + user.getStatus())
//    );
//
//    System.out.println("服务层获取用户测试通过 ✓");
//  }
//
//  @Test
//  void testUserStatusManagement() {
//    System.out.println("=== 测试用户状态管理 ===");
//
//    // 先找到一个启用状态的用户
//    User user = userMapper.findById(1);
//    assertNotNull(user);
//    int originalStatus = user.getStatus();
//
//    System.out.println("用户原始状态: " + originalStatus);
//
//    // 测试禁用用户
//    if (originalStatus == 1) {
//      boolean disabled = adminService.disableUser(user.getId());
//      assertTrue(disabled, "禁用用户应该成功");
//
//      User disabledUser = userMapper.findById(user.getId());
//      assertEquals(0, disabledUser.getStatus(), "用户状态应该变为禁用");
//      System.out.println("用户禁用成功");
//
//      // 测试启用用户
//      boolean enabled = adminService.enableUser(user.getId());
//      assertTrue(enabled, "启用用户应该成功");
//
//      User enabledUser = userMapper.findById(user.getId());
//      assertEquals(1, enabledUser.getStatus(), "用户状态应该变为启用");
//      System.out.println("用户启用成功");
//    }
//
//    System.out.println("用户状态管理测试通过 ✓");
//  }
//
//  // ========== 高级功能测试 ==========
//
//  @Test
//  void testUserPagination() {
//    System.out.println("=== 测试用户分页查询 ===");
//
//    List<User> users = adminMapper.findUsersByPage(0, 5, 1, null);
//    assertNotNull(users, "分页查询结果不应为null");
//    assertTrue(users.size() <= 5, "分页大小应该正确");
//
//    System.out.println("第一页用户数量: " + users.size());
//    users.forEach(user ->
//        System.out.println("用户: " + user.getName() + " - " + user.getEmail())
//    );
//
//    System.out.println("用户分页查询测试通过 ✓");
//  }
//
//  @Test
//  void testUserSearch() {
//    System.out.println("=== 测试用户搜索 ===");
//
//    List<User> users = adminMapper.findUsersByPage(0, 10, 1, "张");
//    assertNotNull(users);
//
//    System.out.println("搜索'张'的结果数量: " + users.size());
//    users.forEach(user -> {
//      assertTrue(user.getName().contains("张") || user.getEmail().contains("张"),
//          "搜索结果应该包含关键词");
//      System.out.println("搜索结果: " + user.getName() + " - " + user.getEmail());
//    });
//
//    System.out.println("用户搜索测试通过 ✓");
//  }
//
//  @Test
//  void testUserStatistics() {
//    System.out.println("=== 测试用户统计 ===");
//
//    Long totalUsers = adminMapper.countUsers(null);
//    Long activeUsers = adminMapper.countUsers(1);
//    Long inactiveUsers = adminMapper.countUsers(0);
//
//    assertNotNull(totalUsers);
//    assertNotNull(activeUsers);
//    assertNotNull(inactiveUsers);
//
//    System.out.println("总用户数: " + totalUsers);
//    System.out.println("活跃用户数: " + activeUsers);
//    System.out.println("禁用用户数: " + inactiveUsers);
//
//    assertEquals(totalUsers, activeUsers + inactiveUsers, "用户总数应该等于活跃加禁用");
//
//    System.out.println("用户统计测试通过 ✓");
//  }
//
//  // ========== 权限测试 ==========
//
//  @Test
//  void testSuperAdminCheck() {
//    System.out.println("=== 测试超级管理员权限检查 ===");
//
//    // 假设ID 1是超级管理员
//    boolean isSuperAdmin = adminService.isSuperAdmin(1);
//    assertTrue(isSuperAdmin, "ID 1应该是超级管理员");
//
//    System.out.println("超级管理员权限检查通过 ✓");
//  }
//
//  @Test
//  void testAddNewUser() {
//    System.out.println("=== 测试添加新用户 ===");
//
//    User newUser = User.builder()
//        .name("测试用户")
//        .email("testuser@fruits.com")
//        .password("test123")
//        .phone("13999999999")
//        .avatar("/avatars/test.jpg")
//        .payCode("/paycodes/test_qr.png")
//        .status(1)
//        .createdAt(LocalDateTime.now())
//        .updatedAt(LocalDateTime.now())
//        .build();
//
//    boolean success = adminService.addUser(newUser);
//    assertTrue(success, "添加新用户应该成功");
//
//    System.out.println("新用户添加成功，ID: " + newUser.getId());
//    System.out.println("添加新用户测试通过 ✓");
//  }
//
//  // ========== 综合测试 ==========
//
//  @Test
//  void testCompleteAdminWorkflow() {
//    System.out.println("=== 测试完整的管理员工作流程 ===");
//
//    // 1. 管理员登录
//    Admin admin = adminService.login("manager1", "mgr111");
//    assertNotNull(admin, "管理员登录应该成功");
//    System.out.println("步骤1 - 管理员登录成功: " + admin.getRealName());
//
//    // 2. 查看所有用户
//    List<User> users = adminService.getAllUsers();
//    assertFalse(users.isEmpty(), "应该能获取到用户列表");
//    System.out.println("步骤2 - 获取用户列表成功，数量: " + users.size());
//
//    // 3. 查看用户详情
//    if (!users.isEmpty()) {
//      User firstUser = adminService.getUserById(users.get(0).getId());
//      assertNotNull(firstUser, "应该能获取用户详情");
//      System.out.println("步骤3 - 获取用户详情成功: " + firstUser.getName());
//    }
//
//    // 4. 用户统计
//    Long userCount = adminMapper.countUsers(1);
//    assertTrue(userCount > 0, "活跃用户数量应该大于0");
//    System.out.println("步骤4 - 用户统计成功，活跃用户: " + userCount);
//
//    System.out.println("完整的管理员工作流程测试通过 ✓");
//  }
//
//  @Test
//  void runAllBasicTests() {
//    System.out.println("🚀 开始执行所有基础测试...\n");
//
//    testAdminLogin();
//    System.out.println();
//
//    testFindAllAdmins();
//    System.out.println();
//
//    testFindAdminById();
//    System.out.println();
//
//    testFindAllUsers();
//    System.out.println();
//
//    testFindUserById();
//    System.out.println();
//
//    testUserLogin();
//    System.out.println();
//
//    testAdminServiceLogin();
//    System.out.println();
//
//    testGetAllUsersThroughService();
//    System.out.println();
//
//    System.out.println("🎉 所有基础测试完成！");
//  }
//}