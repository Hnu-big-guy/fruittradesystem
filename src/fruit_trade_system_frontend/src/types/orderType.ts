export interface OrderCreate {
  userId: number;
  productIds: number[];
  receiverName: string;
  receiverPhone: string;
  receiverAddress: string;
  buyerMessage: string;
  userCouponId?: number;
}
export interface DirectBuyRequest {
  userId: number
  productId: number
  quantity: number
  receiverName: string
  receiverPhone: string
  receiverAddress: string
  buyerMessage?: string
  userCouponId?: number
}
export interface OrderItem {
  id: number;
  productId: number;
  fruitName: string;
  fruitImage: string;
  price: number;
  quantity: number;
  subtotal: number;
  stock: number;
  selected?: number;
}

export interface SellerGroup {
  sellerId: number;
  sellerName: string;
  items: OrderItem[];
  subtotal: number;
}

export interface SettlementData {
  sellerGroups: SellerGroup[];
  totalAmount: number;
  shippingFee: number;
  discountAmount: number;
  payAmount: number;
  defaultAddress: {
    id: number;
    receiverName: string;
    receiverPhone: string;
    fullAddress: string;
  } | null;
}

export interface OrderSummary {
  subtotal: number;
  shipping: number;
  discount: number;
  total: number;
  itemCount: number;
}

export interface PaymentMethod {
  id: number;
  name: string;
  icon: string;
  description: string;
}

export interface OrderDetailItem {
  id: number;
  productId: number;
  productName: string;
  productImage: string;
  price: number;
  quantity: number;
  subtotal: number;
  reviewStatus: number;
  discountAmount?:number;
}

export interface OrderDetail {
  id: number;
  orderNo: string;
  sellerId: number;
  sellerName: string;
  totalAmount: number;
  payAmount: number;
  discountAmount: number;
  shippingFee: number;
  receiverName: string;
  receiverPhone: string;
  receiverAddress: string;
  buyerMessage: string;
  orderStatus: number;
  orderStatusText: string;
  payStatus: number;
  payWay: number | null;
  payTime: string | null;
  deliveryCompany: string | null;
  deliveryNo: string | null;
  items: OrderDetailItem[];
  createdAt: string;
}

export interface OrderListResponse {
  id: number;
  orderNo: string;
  sellerId: number;
  sellerName: string;
  userId: number;
  buyerName?: string;
  totalAmount: number;
  payAmount: number;
  orderStatus: number;
  orderStatusText: string;
  items: OrderDetailItem[];
  createdAt: string;
  receiverPhone: string; //收货人电话
}
export interface deliveryCompany{
  sellerId:number;
  orderNo:string;
  deliveryCompany:string;
  deliveryNo:string
}
export interface OrderStatusLog {
  id: number;
  orderId: number;
  fromStatus: number | null;
  fromStatusText: string;
  toStatus: number;
  toStatusText: string;
  remark: string;
  operatorType: number;
  operatorTypeText: string;
  operatorId: number;
  createdAt: string;
}