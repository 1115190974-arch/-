import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    { path: '/', redirect: '/login' },
    {
      path: '/manager',
      component: () => import('@/views/Manager.vue'),
      children: [
        { path: 'home', meta: { name: '系统首页' }, component: () => import('@/views/manager/Home.vue'),  },
        { path: 'admin', meta: { name: '管理员信息' }, component: () => import('@/views/manager/Admin.vue'), },
        { path: 'notice', meta: { name: '系统公告' }, component: () => import('@/views/manager/Notice.vue'), },
        { path: 'person', meta: { name: '个人资料' }, component: () => import('@/views/manager/Person.vue'), },
        { path: 'password', meta: { name: '修改密码' }, component: () => import('@/views/manager/Password.vue'), },
        { path: 'user', meta: { name: '普通用户信息' }, component: () => import('@/views/manager/User.vue'), },
        { path: 'category', meta: { name: '汽车分类' }, component: () => import('@/views/manager/Category.vue'), },
        { path: 'brand', meta: { name: '汽车品牌' }, component: () => import('@/views/manager/Brand.vue'), },
        { path: 'city', meta: { name: '城市信息' }, component: () => import('@/views/manager/City.vue'), },
        { path: 'car', meta: { name: '汽车信息' }, component: () => import('@/views/manager/Car.vue'), },
        { path: 'carLocation', meta: { name: '车辆定位' }, component: () => import('@/views/manager/CarLocation.vue'), },
        { path: 'orders', meta: { name: '租车订单' }, component: () => import('@/views/manager/Orders.vue'), },
        { path: 'collect', meta: { name: '用户收藏' }, component: () => import('@/views/manager/Collect.vue'), },
        { path: 'qa', meta: { name: '租车问答' }, component: () => import('@/views/manager/Qa.vue'), },
        { path: 'forum', meta: { name: '租车问答' }, component: () => import('@/views/manager/Forum.vue'), },
        { path: 'comment', meta: { name: '评论信息' }, component: () => import('@/views/manager/Comment.vue'), },
        { path: 'message', meta: { name: '消息通知' }, component: () => import('@/views/manager/Message.vue'), },
      ]
    },
    {
      path: '/front',
      component: () => import('@/views/Front.vue'),
      children: [
        { path: 'home', component: () => import('@/views/front/Home.vue'),  },
        { path: 'person', component: () => import('@/views/front/Person.vue'),  },
        { path: 'password', component: () => import('@/views/front/Password.vue'),  },
        { path: 'rent', component: () => import('@/views/front/Rent.vue'),  },
        { path: 'carDetail', component: () => import('@/views/front/CarDetail.vue'),  },
        { path: 'orders', component: () => import('@/views/front/Orders.vue'),  },
        { path: 'userCollect', component: () => import('@/views/front/UserCollect.vue'),  },
        { path: 'userQa', component: () => import('@/views/front/UserQa.vue'),  },
        { path: 'userForum', component: () => import('@/views/front/UserForum.vue'),  },
        { path: 'forum', component: () => import('@/views/front/Forum.vue'),  },
        { path: 'forumDetail', component: () => import('@/views/front/ForumDetail.vue'),  },
        { path: 'information', component: () => import('@/views/front/Information.vue'),  },
        { path: 'informationDetail', component: () => import('@/views/front/InformationDetail.vue'),  },
        { path: 'qa', component: () => import('@/views/front/Qa.vue'),  },
        { path: 'userMessage', component: () => import('@/views/front/UserMessage.vue'),  },
        { path: 'notice', component: () => import('@/views/front/Notice.vue'),  },
        { path: 'carLocation', component: () => import('@/views/front/CarLocation.vue'),  },
      ]
    },
    { path: '/login', component: () => import('@/views/Login.vue') },
    { path: '/register', component: () => import('@/views/Register.vue') },
    { path: '/404', component: () => import('@/views/404.vue') },
    { path: '/:pathMatch(.*)', redirect: '/404' }
  ]
})

router.beforeEach(() => {
  window.scroll({ top: 0, behavior: "smooth" })
})

export default router
