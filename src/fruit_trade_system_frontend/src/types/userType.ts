export interface userInfo{
  avatar:string;
  balance:number;
  birthday:string;
  createdAt:string;
  credit:number;
  deletedAt:any;
  email:string;
  gender:number;
  id:number;
  lastLoginTime:any;
  password:string;
  phone:string;
  shopName:string;
  slogan:string;
  statusL:number
  updatedAt:string;
  userLevel:number;
  userNo:string;
  username:string
}
export interface updatePsw{
  oldPassword:string;
  newPassword:string;
  confirmPassword:string
}
export interface verifyStatusRes{
    code: number;
    message: string;
    data: {
      verified: boolean;//是否已认证
      licenseStatus: number;//营业执照审核状态：0-未提交，1-审核中，2-审核通过，3-审核拒绝
      rejectReason: any;//拒绝原因（审核拒绝时有值）否则null
      userStatus: number//用户状态：0-封禁，1-正常，2-未认证
    }
}