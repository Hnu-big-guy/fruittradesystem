export interface Product {
  id: number
  name: string
  detail: string
  originalPrice: number
  price: number
  mainImage: string
  images?: string[]
  stock: number
  unit: string
  sellerId: number
  rating?: number
  saleCount?: number
  viewCount?: number
  isHot?: number
  isNew?: number
}

export interface SellerInfo {
  id: number
  username: string
  shopName?: string
  avatar?: string
}

export interface Comment {
  id: number
  username: string
  avatar: string
  content: string
  time: string
}