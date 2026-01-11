export interface Coupon {
  userCouponId: number;
  userId: number;
  couponId: number;
  couponNo: string;
  name: string;
  type: number; // 1-折扣券, 2-满减券
  discountAmount: number;
  discountPercent: number | null;
  minAmount: number;
  maxDiscountAmount: number | null;
  useScope: number;
  description: string;
  status: number; // 1-未使用, 2-已使用, 3-已过期
  usedTime: string | null;
  receivedTime: string;
  expireTime: string;
}

export interface CouponListResponse {
  code: number;
  msg: string;
  data: Coupon[];
}

export interface CouponCountResponse {
  code: number;
  msg: string;
  data: number;
}