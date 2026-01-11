/**
orderItemId：订单表的id(非订单号orderNo)
afterSaleType：1-仅退款，2-退货退款，3-部分退款
refundAmount：仅在afterSaleType=3时需要填写
proofImages：urls，多张图片用逗号分隔
*/
/**
状态码	状态名称	说明	可操作角色
1	待商家审核	用户刚提交申请	商家可审核，用户可取消
2	待管理员仲裁	商家已拒绝，需管理员介入	管理员可仲裁，用户可取消
3	退款处理中	正在执行退款操作	无法操作
4	已完成	退款成功	无法操作
5	已驳回	管理员支持商家	用户可重新申请
6	已取消	用户主动取消	用户可重新申请
7	强制执行中	商家拒绝3次，强制退款	无法操作
*/

/**
售后类型：

1：仅退款（不退货，直接退款）
2：退货退款（退货后退款，会恢复库存）
3：部分退款（退部分金额
*/
//每个订单商品同时只能有一个进行中的售后申请

// =====买家端=====

// 请求：创建售后申请
export interface createAS{
  userId?:number;
  orderItemId: number;
  afterSaleType: number;
  quantity: number;
  refundAmount: number;
  reason: string;
  description: string;
  proofImages: string
}


// 响应：检查是否可以申请售后
export interface baseRes{
  code:number;
  msg:string;
  data:boolean
}

// 响应：创建售后申请
export interface createRes{
  code:number;
  msg:string;
  data:string //售后申请号 AS20251211194750791846
}

// 售后详情
export interface ASDetail{
    id: number;
    afterSaleNo: string;
    orderId: number;
    orderNo: string;
    orderItemId: number;
    customerId: number;
    sellerId: number;
    productId: number;
    productName: string;
    productImage: string;
    quantity: number;
    refundAmount: number;
    afterSaleType: number;
    afterSaleTypeText: string;
    reason: string;
    description: string;
    proofImageList: any;
    status: number;
    statusText: string;
    adminRemark: any;
    adminAuditTime: any;
    sellerRemark: any;
    sellerHandleTime: any;
    refundTime: any;
    createdAt: string;
    updatedAt: string
  }

// 响应：获取买家的售后列表
export interface customerASListRes{
  code:number;
  msg:string;
  data:ASDetail[]
}

// 响应：获取售后详情
export interface ASDetailRes{
  code:number;
  msg:string;
  data:ASDetail
}

// =====卖家端=====

// 请求：商家处理售后
export interface sellerHandleAS{
  afterSaleId: number;
  sellerId: number;
  approved: boolean;//true-同意（状态变为3，不用体现，立马变为4-已完成），false-拒绝（商家拒绝次数 +1，状态变为2）
  remark: string;//"同意退款"
}

