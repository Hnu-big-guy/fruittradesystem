import request from '../utils/request'
import type { 
  FruitListPage,
  FruitResponse,
  DetailResponse,
  FruitListResponse,
  RankingResponse,
  Params,
  updateFruitFormData,
  Category,
  CategoryResponse,
  SearchParams,
  AnalysisResult,
  ConsisReq,
  ConsisRes
} from '@/types/fruitType';
export const fruitApi = {
  // AI评估
  analyseFruit: (imageUrl: string): Promise<any> => {
    // 使用 URL 参数
    return request.post(`/fruit/analyse?imageUrl=${encodeURIComponent(imageUrl)}`);
  },
  // 图文一致性评估专用
  analyseConsis:(data:ConsisReq): Promise<ConsisRes> => {
    return request.post(`/ai_viewer/similarity`,data);
  },
  // 上架水果 data:FruitFormData
  addFruit: (data: any): Promise<any> => {
    return request.post('/fruit/add', data)
  },
  //更新水果
  updateFruit: (data: updateFruitFormData): Promise<FruitResponse> => {
    return request.put('/fruit/update', data)
  },
  // 删除水果
  deleteFruit: (id:number): Promise<FruitResponse> => {
    return request.delete(`/fruit/delete/${id}`)
  },
  // 根据id获得水果详情
  getFruitDetail: (id:number): Promise<DetailResponse> => {
    return request.get(`/fruit/detail-by-id/${id}`)
  },
  // 水果详情
  getFruitDetailByProNo: (productNo:string): Promise<DetailResponse> => {
    return request.get(`/fruit/detail-by-productNo/${productNo}`)
  },
  // 分类查询列表
  getFruitList: (params?:Params): Promise<FruitListResponse> => {
    return request.get(`/fruit/list`)
  },
  // 分类分页查询
  getFruitListPage:(params:Params): Promise<FruitListPage> => {
    return request.get(`/fruit/list/page`,{params})
  },
  // 获取排行榜
  getRanking: (type: string, limit: number = 10): Promise<RankingResponse> => {
    return request.get(`fruit/ranking?type=${type}&limit=${limit}`)
  },
  
  // 获取综合排行榜
  getAllRankings: (limit: number = 10): Promise<any> => {
    return request.get(`/fruit/ranking/all?limit=${limit}`)
  },
  //根据卖家ID获取商品列表
  getFruitsBySellerId: (sellerId: number): Promise<any> => {
    return request.get(`/fruit/list-by-sellerId`, { params: { sellerId } })
  },
  searchFruits:(params: SearchParams):Promise<any>=> {
  return request.get('/fruit/search',{params})
},
  // 获取分类列表
  getCategories: (): Promise<CategoryResponse> => {
    return request.get(`/categories/list`)
  },
  // 获取所有水果列表
  getAllFruits: (): Promise<any> => {
    return request.get(`/fruit/list/all`)
  },
  // 根据类型获取水果列表
  getFruitsByType: (type: string): Promise<any> => {
    return request.get(`/fruit/list-by-type`, { params: { type } })
  },
  
  // 查询低库存商品
  getLowStockFruits: (): Promise<any> => {
    return request.get(`/fruit/low-stock`)
  },
  // 获取商品得分
  getFruitScore: (id: number): Promise<any> => {
    return request.get(`/fruit/score/${id}`)
  },
  // 获取商品智能比对得分
  getSmartComparisonScores: (id: number): Promise<any> => {
    return request.get(`/fruit/smart-score/${id}`)
  },

  // 打分
  evaluateFruit: (data:any): Promise<any> => {
    return request.post(`/fruit/evaluate`,data)
  },

  getRecommendFruit: (limit?:number):Promise<any> =>{
    const params: any = { limit }
    if (limit !== undefined) {
      params.limit = limit
    }else{
      params.limt = 7
    }
    return request.get(`/fruit/recommend`,{params})
  }
}