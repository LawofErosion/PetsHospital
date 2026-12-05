/**
 * @description: 路由页面列表
 */

const ListPage = () => import("@/views/list/list.vue");

const routes = [
  {
    path: '/',
    component: () => import('@/views/layout/layout.vue'),
    redirect: '/login',
    children: [
      {
        path: '/home',
        component: () => import('@/views/home/home.vue'),
        meta: {
          title: '首页'
        },        
      },
      {
        path: '/center',
        component: () => import('@/views/center.vue'),
        meta: {
          title: '个人信息'
        },
      },
      {
        path: '/updatePassword',
        component: () => import('@/views/updatePassword.vue'),
        meta: {
          title: '修改密码',
        },
      },
      {
        path: '/config/:type',
        component: ListPage,
      },
      {
        path: '/stat/:tableName',
        component: () => import('@/components/Echart/StatPage.vue'),
      },
      {
        path: '/yonghu',
        component: ListPage,
        meta: {
          title: "用户",
        },        
      },  
      {
        path: '/yishi',
        component: ListPage,
        meta: {
          title: "医师",
        },        
      },  
      {
        path: '/chongwuleixing',
        component: ListPage,
        meta: {
          title: "宠物类型",
        },        
      },  
      {
        path: '/chongwuxinxi',
        component: ListPage,
        meta: {
          title: "宠物信息",
        },        
      },  
      {
        path: '/yishixinxi',
        component: ListPage,
        meta: {
          title: "医师信息",
        },        
      },  
      {
        path: '/yuyuejiuzhen',
        component: ListPage,
        meta: {
          title: "预约就诊",
        },        
      },  
      {
        path: '/quxiaoyuyue',
        component: ListPage,
        meta: {
          title: "取消预约",
        },        
      },  
      {
        path: '/jiuzhenjilu',
        component: ListPage,
        meta: {
          title: "就诊记录",
        },        
      },  
      {
        path: '/binglixinxi',
        component: ListPage,
        meta: {
          title: "病历信息",
        },        
      },  
      {
        path: '/yaopinfenlei',
        component: ListPage,
        meta: {
          title: "药品分类",
        },        
      },  
      {
        path: '/chongwuyaopin',
        component: ListPage,
        meta: {
          title: "宠物药品",
        },        
      },  
      {      
        path: '/orders/:status',
        component: ListPage
      },     
      {
        path: '/qingjiaxinxi',
        component: ListPage,
        meta: {
          title: "请假信息",
        },        
      },  
      {
        path: '/chatmessage',
        component: ListPage,
        meta: {
          title: "消息表",
        },        
      },  
      {
        path: '/friend',
        component: ListPage,
        meta: {
          title: "好友表",
        },        
      },  
      {
        path: '/chat',
        component: ListPage,
        meta: {
          title: "在线反馈",
        },        
      },  
      {
        path: '/syslog',
        component: ListPage,
        meta: {
          title: "系统日志",
        },        
      },  
      {
        path: '/cart',
        component: ListPage,
        meta: {
          title: "购物车表",
        },        
      },  
      {
        path: '/chargerecord',
        component: ListPage,
        meta: {
          title: "充值记录表",
        },        
      },  
      {
        path: '/storeup',
        component: ListPage,
        meta: {
          title: "收藏表",
        },        
      },  
      {
        path: '/users',
        component: ListPage,
        meta: {
          title: "管理员",
        },        
      },  
      {
        path: '/discussyishixinxi',
        component: ListPage,
        meta: {
          title: "医师信息评论",
        },        
      },  
      {
        path: '/discusschongwuyaopin',
        component: ListPage,
        meta: {
          title: "宠物药品评论",
        },        
      },  
    ],
  },
  {
    path: '/login',
    component: () => import('@/views/login/login.vue'),
    meta: {
      title: "登录",
    },
  },
  {
    path: '/register',
    component: () => import('@/views/register/register.vue'),
    meta: {
      title: "注册",
    },
  },
  {
    path: '/forgetPassword',
    component: () => import('@/views/forgetPassword.vue'),
    meta: {
      title: '忘记密码',
    },
  },
]


export default routes