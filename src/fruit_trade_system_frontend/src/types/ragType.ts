
//请求：RAG查询
export interface RagQuery{
  userId:number;
  question:string;
  sessionId:string;//可选，如果为空则创建新会话，返回一个新的sessionId
  k: number // 可选，表示返回的匹配结果数量不超过3，建议1-5
}

/**
 * answer示例：
 * "根据上下文信息，最贵的苹果是：\n\n
 * **商品编号：FR1765870025986559** \n- 
 * 水果名称：Test苹果  \n- 类型：苹果  \n- 价格：20.00元  \n- 品质：poor  \n- 库存：95斤  \n- 重量：1.00kg  \n\n
 * **说明**：  \n上下文中仅有一个苹果类商品（Test苹果），价格为20.00元。
 * 虽然文档3中有一个红富士苹果（商品编号：FR1764767107046445），但价格为10.88元，低于Test苹果。
 * 因此当前最贵的苹果即为Test苹果。",
 */

/**
 * 商品渲染字段（截取answer里“商品编号”后的编号进行查询：
 * productNo: string;
 * name: string;
 * type: string;
 * quality: string;
 * price:number;
 * stock:number;
 */
//响应：RAG查询
export interface RagQueryRes{
  code: number;//1为成功
  msg: string;
  data: {
    id: number;// 消息id，一问一答算一个消息，sessionId是会话id，开启一个会话，里面可以有很多消息
    sessionId: string;//rag_session_1703923200000_abc123
    question: string;
    answer: string;
    sources: any;
    tokensUsed:number;
    queryTime: number;
    createdAt: string;
    fromUser: boolean;
  }
}

// 响应：健康检查(RAG是否初始化成功)
export interface CheckHealthRes{
  code: number;
  msg: string;
  data: {
    status: string;//"healthy"
    serviceUrl: string;
  }
}

// 响应：系统信息
export interface SysInfoRes{
  code: number;
  msg: string;
  data: {
    version: string;
    document_count: number;
    last_sync: string;
  }
}

// 响应：同步状态
export interface SyncStatusRes{
  code: number;
  msg: string;
  data: {
    data: {
      success: boolean;
      vector_store_exists: boolean;
      last_sync_time: string;
      data_hash: string;
      document_count: number;
      needs_sync: boolean;
      timestamp: string;
    },
    success: boolean;
  }
}

// 响应：数据同步
export interface SyncNowRes{
  code: number;
  msg: string;
  data: {
    data: {
      success: boolean;
      message: string;
      timestamp: string;
    },
    success: boolean;
  }
}
// 响应：获取用户对话列表
export interface GetListRes{
  code: number;
  msg: string;
  data: [
    {
      sessionId: string;
      title: string;
      firstQuestion: string;
      messageCount: number;
      createdAt: string;
      updatedAt: string;
      lastMessage: string;
      lastMessageTime: string;
    }
  ]
}

// 响应：获取对话消息
export interface GetDetailRes{
  code: number;
  msg: string;
  data: [
    {
      id: number;
      sessionId: string;
      question: string;
      answer: string;
      sources: any;
      tokensUsed: number;
      queryTime: number;
      createdAt: string;
      fromUser: boolean;
    }
  ]
}

// 响应：测试连接
export interface TestConnecionRes{
  success:boolean;
  data: {
    message: string;
    serviceUrl: string;//http://120.46.212.216:8001
    healthCheck: boolean;
    systemInfo: boolean;
    syncStatus: boolean;
    timestamp: string;
  }
}