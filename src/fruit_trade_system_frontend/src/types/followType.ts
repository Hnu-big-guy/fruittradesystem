export interface FollowUser {
  id: number
  username: string
  phone: string
  email: string
  avatar?: string
  userNo: string
  slogan?: string
  gender: number
  birthday?: string
  status: number
  userLevel: number
  credit: number
  createdAt: string
  updatedAt: string
  deletedAt?: string
  shopName?: string
}

export interface FollowStats {
  followingCount: number
  followerCount: number
}