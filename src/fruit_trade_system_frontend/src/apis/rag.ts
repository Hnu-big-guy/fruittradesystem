import request from "@/utils/request";
import { directRequest } from "@/utils/directRequest";//RAG直连专用
import type { 
  RagQuery,
  RagQueryRes,
  CheckHealthRes,
  SysInfoRes,
  SyncNowRes,
  SyncStatusRes,
  GetDetailRes,
  GetListRes,
  TestConnecionRes
} from "@/types/ragType";
export const ragApi = {
  // RAG查询
  queryRag:(data:RagQuery): Promise<RagQueryRes> => {
    return directRequest.post('/rag/query',data)
  },

  // 健康检查
  checkHealth:(): Promise<CheckHealthRes> => {
    return request.get('/rag/health')
  },

  // 系统信息
  getSysInfo:(): Promise<SysInfoRes> => {
    return request.get('/rag/info')
  },

  // 获取同步状态
  getSyncStatus:(): Promise<SyncStatusRes> => {
    return request.get('/rag/sync/status')
  },

  // 数据同步：若数据库更新，知识库也更新
  syncNow:(force:boolean): Promise<SyncNowRes> => {
    return request.post('/rag/sync/now',{force})
  },

  // 获取用户对话列表
  getChatList:(): Promise<GetListRes> => {
    return request.get('/rag/conversations')
  },

  // 获取对话详情
  getChatDetail:(sessionId:string): Promise<GetDetailRes> => {
    return directRequest.get(`/rag/conversations/${sessionId}/messages`)
  },

  // 删除对话
  deleteChat:(sessionId:string): Promise<any> => {
    return request.delete(`/rag/conversations/${sessionId}`)
  },

  // 测试连接
  testConnection:(): Promise<TestConnecionRes> => {
    return request.get(`/rag/test/connection`)
  },
}