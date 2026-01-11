//对订单内某个商品评论
export interface addCommentData{
  orderNo:string;
  customerId:number;
  sellerId:number;
  fruitId:number;
  comment?:string
}
export interface addCommentDataRes{
  code:number;
  message:string;
  data:null
}

// 获取指定商品所有评论,获取当前用户发表的所有评论,获取订单内所有商品的评论
export interface commentListRes{
  code:number;
  msg:string;
  data:commentDetailRes[]
}

// 商品评论详情
export interface commentDetailRes{
  id:number;
  orderNo:string;
  customerId:number;
  sellerId:number;
  fruitId:number;
  comment:string;
  createdAt:string;
  updatedAt:string
}


// 获取订单内指定商品的评论
export interface specifiedCommentRes{
  code:number;
  msg:string;
  data:commentDetailRes
}
