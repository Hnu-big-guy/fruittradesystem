export interface CartSettlementVO {
  sellerGroups: SellerCartGroup[]
  totalAmount: number
  shippingFee: number
  discountAmount: number
  payAmount: number
  defaultAddress: Address | null
}

export interface SellerCartGroup {
  sellerId: number
  sellerName: string
  items: CartItem[]
  subtotal: number
}

export interface CartItem {
  id: number
  productId: number
  fruitName: string
  fruitImage: string
  sellerId: number
  shopName: string
  price: number
  quantity: number
  subtotal: number
  selected: number
  stock: number
}

export interface Address {
  id: number
  receiverName: string
  receiverPhone: string
  province: string
  city: string
  district: string
  detailAddress: string
  isDefault: number
  tag?: string
}