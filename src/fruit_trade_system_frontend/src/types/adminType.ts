// 请求：管理员审核售后
export interface adminHandleData{
    afterSaleId: number;//售后申请ID 即ASDetail中id字段
    approved: number;////true-支持用户退款，false-支持商家驳回
    remark?: string;//管理员留言
}

// 响应：管理员审核售后
export interface adminHandleRes{
    code: number;
    message: string;
    data: any
}

// 响应：查看所有用户
export interface allUsersRes{
    code: number;//1为成功
    msg: string;
    data:userInfo[]
  }

export interface userInfo{
    id: number;
    username: string;
    phone: string;
    email: string;
    password: string;
    avatar: string;
    userNo: string;
    slogan: string;
    gender: number;//0保密 1男 2女
    birthday: string;
    status: number;//0-禁用，1-正常，2-未验证
    lastLoginTime: any;
    userLevel: number;//1-普通，2-会员，3-高级会员
    credit: number;
    balance: number;//账户余额
    createdAt: string;
    updatedAt: string;
    deletedAt: string;//删除时间（软删除）
    shopName: string
  }

// 响应：查看用户详情
export interface userDetailRes{
    code:number;
    msg:string;
    data:userInfo
}

// 获取系统统计数据，包括总用户数和总订单数
export interface statisRes{
    code:number;
    msg:string;
    data:{
    totalUsers: number,
    totalOrders: number
    }
}

export interface UserLicenseRes{
    id: number;
    username: string;
    phone: string;
    email: string;
    password: string;
    avatar: string;
    userNo: string;
    slogan: string;
    gender: number;
    birthday: string;
    status: number;
    lastLoginTime: string;
    userLevel: number;
    credit: number;
    balance: number;
    createdAt: string;
    updatedAt: string;
    deletedAt: string;
    shopName: string;
    businessLicense: string;
    licenseStatus: number;
    rejectReason: string;
  }

  // 查询营业执照列表 查询待审核营业执照列表
  export interface LicenseListRes{
    code:number;//1为成功
    msg:string;
    data:UserLicenseRes[]
  }

  export interface handleLicense{
    userId:number;//待审核用户id
    approved:boolean;//是否通过审核
    rejectReason?:string//拒绝原因（审核不通过时必填
  }