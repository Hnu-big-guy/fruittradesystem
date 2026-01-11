# Agent集成测试用例

## 测试环境准备

### 1. 启动应用
```bash
cd fruit_trade_system_backend
mvn spring-boot:run
```

### 2. 确认配置
检查`application.properties`中的配置：
```properties
agent.enabled=true
agent.fallback.to.ai=true
agent.confidence.threshold=0.6
```

## 测试用例

### 测试用例1：Agent处理简单业务操作

**测试目标**：验证Agent能够正确处理简单的业务操作

**测试步骤**：
1. 发送请求：`POST /api/test/agent`
2. 请求体：
```json
{
  "message": "搜索苹果",
  "sessionId": "test_001",
  "userId": "1"
}
```

**预期结果**：
```json
{
  "success": true,
  "agentEnabled": true,
  "intent": "SEARCH_FRUIT",
  "confidence": 0.8,
  "message": "已为您搜索苹果...",
  "requiresConfirmation": false
}
```

### 测试用例2：Agent处理购物车操作

**测试目标**：验证Agent能够正确处理购物车相关操作

**测试步骤**：
1. 发送请求：`POST /api/test/agent`
2. 请求体：
```json
{
  "message": "查看我的购物车",
  "sessionId": "test_002",
  "userId": "1"
}
```

**预期结果**：
```json
{
  "success": true,
  "agentEnabled": true,
  "intent": "VIEW_CART",
  "confidence": 0.9,
  "message": "您的购物车中有以下商品：...",
  "requiresConfirmation": false
}
```

### 测试用例3：Agent处理需要确认的操作

**测试目标**：验证Agent能够正确识别需要用户确认的操作

**测试步骤**：
1. 发送请求：`POST /api/test/agent`
2. 请求体：
```json
{
  "message": "创建订单",
  "sessionId": "test_003",
  "userId": "1"
}
```

**预期结果**：
```json
{
  "success": true,
  "agentEnabled": true,
  "intent": "CREATE_ORDER",
  "confidence": 0.85,
  "message": "确认要创建订单吗？订单金额：¥XX.XX",
  "requiresConfirmation": true
}
```

### 测试用例4：AI模型处理一般性对话

**测试目标**：验证AI模型能够处理一般性对话

**测试步骤**：
1. 发送请求：`POST /api/test/aichat`
2. 请求体：
```json
{
  "message": "你好，今天天气怎么样？",
  "sessionId": "test_004"
}
```

**预期结果**：
```json
{
  "success": true,
  "sessionId": "test_004",
  "message": "您好！很抱歉，我无法提供天气信息...",
  "agentEnabled": true
}
```

### 测试用例5：集成测试 - Agent优先处理

**测试目标**：验证集成后Agent优先处理业务操作

**测试步骤**：
1. 发送请求：`POST /api/test/aichat`
2. 请求体：
```json
{
  "message": "查看我的订单",
  "sessionId": "test_005"
}
```

**预期结果**：
```json
{
  "success": true,
  "sessionId": "test_005",
  "message": "您的订单列表：...",
  "agentEnabled": true
}
```

**说明**：由于这是明确的业务操作，Agent应该优先处理，而不是调用AI模型。

### 测试用例6：集成测试 - AI模型处理复杂咨询

**测试目标**：验证集成后AI模型处理复杂咨询

**测试步骤**：
1. 发送请求：`POST /api/test/aichat`
2. 请求体：
```json
{
  "message": "哪种水果营养价值最高？",
  "sessionId": "test_006"
}
```

**预期结果**：
```json
{
  "success": true,
  "sessionId": "test_006",
  "message": "关于水果的营养价值，不同水果各有优势...",
  "agentEnabled": true
}
```

**说明**：由于这是复杂的咨询问题，应该由AI模型处理。

### 测试用例7：对比测试 - 性能对比

**测试目标**：对比Agent和AI模型的响应时间

**测试步骤**：
1. 发送请求：`POST /api/test/compare`
2. 请求体：
```json
{
  "message": "搜索香蕉",
  "sessionId": "test_007",
  "userId": "1"
}
```

**预期结果**：
```json
{
  "success": true,
  "userMessage": "搜索香蕉",
  "agent": {
    "response": "已为您搜索香蕉...",
    "intent": "SEARCH_FRUIT",
    "confidence": 0.8,
    "responseTime": 50,
    "requiresConfirmation": false
  },
  "ai": {
    "response": "为您推荐香蕉...",
    "responseTime": 2000
  },
  "recommendation": "Agent"
}
```

**说明**：Agent的响应时间应该明显快于AI模型。

### 测试用例8：降级测试 - Agent失败时降级到AI

**测试目标**：验证Agent失败时能够正确降级到AI模型

**测试步骤**：
1. 临时禁用Agent：修改配置`agent.enabled=false`
2. 发送请求：`POST /api/test/aichat`
3. 请求体：
```json
{
  "message": "搜索苹果",
  "sessionId": "test_008"
}
```

**预期结果**：
```json
{
  "success": true,
  "sessionId": "test_008",
  "message": "为您推荐苹果...",
  "agentEnabled": false
}
```

**说明**：即使Agent被禁用，系统仍应能通过AI模型正常工作。

### 测试用例9：多轮对话测试

**测试目标**：验证多轮对话中Agent和AI模型的协同工作

**测试步骤**：
1. 第一轮对话：
```json
{
  "message": "推荐一些水果",
  "sessionId": "test_009"
}
```

2. 第二轮对话：
```json
{
  "message": "我要买苹果",
  "sessionId": "test_009"
}
```

**预期结果**：
- 第一轮：AI模型提供水果推荐
- 第二轮：Agent处理购买操作

### 测试用例10：错误处理测试

**测试目标**：验证系统对错误输入的处理能力

**测试步骤**：
1. 发送请求：`POST /api/test/agent`
2. 请求体：
```json
{
  "message": "",
  "sessionId": "test_010",
  "userId": "1"
}
```

**预期结果**：
```json
{
  "success": false,
  "error": "请求消息不能为空"
}
```

## 测试数据准备

### 用户数据
确保数据库中存在测试用户：
```sql
INSERT INTO user (id, username, password, phone) 
VALUES (1, 'test_user', 'password', '13800138000');
```

### 水果数据
确保数据库中存在测试水果：
```sql
INSERT INTO fruit (id, name, price, unit, stock, category, rating, sale_count) 
VALUES 
(1, '苹果', 8.5, '斤', 100, '水果', 4.8, 500),
(2, '香蕉', 5.0, '斤', 150, '水果', 4.5, 600),
(3, '橙子', 6.0, '斤', 120, '水果', 4.6, 400);
```

## 性能基准

### Agent响应时间
- 简单操作：< 50ms
- 复杂操作：< 100ms
- 需要确认的操作：< 50ms

### AI模型响应时间
- 简单对话：< 1000ms
- 复杂咨询：< 3000ms
- 商品推荐：< 2000ms

## 监控指标

### 关键指标
1. Agent处理成功率
2. AI模型调用次数
3. 平均响应时间
4. 降级触发次数
5. 意图识别准确率

### 日志监控
```bash
# 查看Agent处理日志
tail -f logs/app.log | grep "智能体处理请求"

# 查看AI模型调用日志
tail -f logs/app.log | grep "AI对话"

# 查看降级日志
tail -f logs/app.log | grep "Agent处理失败"
```

## 故障排查

### 常见问题

1. **Agent无法识别意图**
   - 检查意图分析器的正则表达式
   - 查看日志中的置信度分数
   - 调整置信度阈值

2. **Agent处理失败**
   - 检查工具执行器的实现
   - 查看数据库连接状态
   - 检查Service层的异常处理

3. **AI模型调用失败**
   - 检查API密钥配置
   - 查看网络连接状态
   - 检查API调用次数限制

4. **降级机制不生效**
   - 检查`agent.fallback.to.ai`配置
   - 查看异常处理逻辑
   - 确认AI模型可用性

## 测试报告模板

### 测试摘要
- 测试日期：
- 测试人员：
- 测试环境：
- 测试结果：

### 测试结果统计
- 总测试用例数：
- 通过用例数：
- 失败用例数：
- 通过率：

### 详细测试结果
| 用例编号 | 用例名称 | 测试结果 | 响应时间 | 备注 |
|---------|---------|---------|---------|------|
| TC001   | Agent处理简单业务操作 | 通过/失败 | XXms |     |
| TC002   | Agent处理购物车操作 | 通过/失败 | XXms |     |
| ...     | ...     | ...     | ...     | ... |

### 问题记录
| 问题编号 | 问题描述 | 严重程度 | 状态 |
|---------|---------|---------|------|
| BUG001  | ...     | 高/中/低 | 待修复/已修复 |
| ...     | ...     | ...     | ... |

### 改进建议
1. ...
2. ...
3. ...
