export interface AnalysisResult {
  code: number;
  msg: string;
  data: {
    type: string;      // 水果类型
    quality: string;   // 质量品相分析
  }
}
// 图为一致性分析专用
export interface ConsisReq{
  imageInput:string;
  inputType:string;//固定为"URL"
  textDescription:string;//文字描述
  stream?:boolean;//是否使用流式响应 默认false
  temperature?:number;//AI模型温度参数 默认0.3
  maxTokens?:number;//生成响应的最大令牌 默认512
}
export interface ConsisRes{
  success:boolean;
  analysisResult:string;
  similarityScore:number;
  textDescription:string;
  imageInputType:string;
}
export interface FruitFormData {
  productNo: string;
  name: string;
  type: string;
  sellerId: number;
  mainImage: string;
  subImages?: string;
  detail: string;
  price: number;
  stock: number;
  unit: string;
  weight: number;
  quality: string; 
}

// 其他接口保持不变...
export interface SearchParams {
  keyword: string
  pageNum?: number
  pageSize?: number
}
export interface updateFruitFormData{
  id:number;
  productNo: string;
  name: string;
  type: string;
  quantity: string;
  sellerId: number;
  mainImage: string;
  subImages?: string;
  detail: string;
  price: number;
  stock: number;
  unit: string;
  weight: number;
}
export interface FruitDTO {
  id?: number;
  productNo?: string;
  name: string;
  subtitle?: string;
  type?: String;
  sellerId?: number;
  mainImage: string;
  subImages?: string;
  detail: string;
  price: number;
  originalPrice?: number;
  stock: number;
  stockWarning?: number;
  unit: string;
  weight: number;
  specification?: string;
  shelfLife?: number;
  productionDate?: string;
  originPlace?: string;
  nutritionInfo?: string;
  storageMethod?: string;
  shippingInfo?: string;
  afterSaleService?: string;
  isNew?: number;
  isHot?: number;
  isRecommend?: number;
  sortOrder?: number;
  seoTitle?: string;
  seoKeywords?: string;
  seoDescription?: string;
}
export interface RankedFruitDetail{
  id: number;
  productNo: String;
  sellerId: number;
  name: String;
  categoryId: number;
  price: number;
  originalPrice:number;
  stock: number;
  unit: String;
  detail: String;
  mainImage: String;
  createTime: String;
  updateTime: String;
  status: number;
  rating: number;
  saleCount:number;
  viewCount:number;
  subtitle?:String;
  weight?: number;
}
export interface Fruit extends FruitDTO {
  id: number;
  rating?: number;
  reviewCount?: number;
  saleCount?: number;
  viewCount?: number;
  collectCount?: number;
  createdAt?: string;
  updatedAt?: string;
  deletedAt?: string;
}

export interface EvaluationResult {
  qualityScore: number;
  qualityText: string;
  matchIcon: string;
  matchIconColor: string;
  matchColor: string;
  matchText: string;
  suggestion: string;
}
export interface FruitDetail{
  id: number;
  sellerId:number;
  originalPrice:number;
  productNo: string;
  name: string;
  categoryId: number;
  price: number;
  stock: number;
  unit: string;
  detail: string;
  mainImage: string;
  //251208_wzy添加image与tag字段
  image?: string;
  tag?: string;
  status: number;
  createTime: string;
  updateTime: string;
  rating?: number;
  type?: string;
  sweetness?: string;
  origin?: string;
}
export interface FruitListData{
  pageNum: number;
  pageSize: number;
  total: number;
  list: FruitDetail[];
}
export interface FruitResponse{
  code: number;
  msg: string;
  data:string
}
export interface DetailResponse{
  code: number;
  data: FruitDetail;
}
export interface UploadImagesResponse{
  code: number;
  msg:String;
  data: String;
}
export interface FruitListResponse{
  code: number;
  data: FruitListData;
}
export interface Params{
  pageNum: number;//页码 默认1
  pageSize: number;//每页数量 默认10
  type?: string;
  sellerId?: number;
}
export interface RankingResponse {
  code: number;
  msg: String;
  data: RankedFruitDetail[];
}

export interface Category {
  id: number;
  parent_id?: number;
  name: string;
  code: string;
  level?: number;
  sort_order?: number;
  icon?: string | null;
  image?: string | null;
  description?: string | null;
  is_show?: number;
  created_at?: string;
  updated_at?: string;
}

export interface CategoryResponse {
  code: number;
  data: Category[];
}

export interface AllRankingsResponse {
  code: number;
  msg:String;
  data: {
    topSale: RankedFruitDetail[];
    topRating: RankedFruitDetail[];
    latest: RankedFruitDetail[];
  };
}

export interface FruitListPage{
  code:number;
  msg:string;
  data:{
    total:number;
    list: FruitDetail[];
    pageNum: number;
    pageSize: number;
    size: number;
    startRow: number;
    endRow: number;
    pages: number;
    prePage: number;
    nextPage: number;
    isFirstPage: boolean;
    isLastPage: boolean;
    hasPreviousPage: boolean;
    hasNextPage: boolean;
    navigatePages: number;
    navigatepageNums: number[];
    navigateFirstPage: number;
    navigateLastPage: number;
  }
}