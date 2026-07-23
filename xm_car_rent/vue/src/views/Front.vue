<template>
  <div>
    <div class="front-header">
      <div class="front-header-left" @click="router.push('/front/home')">
        <img src="../assets/imgs/logo.png" alt="">
        <div class="title">汽车租赁系统</div>
      </div>
      <div class="front-header-center">
        <el-menu :default-active="router.currentRoute.value.path" router mode="horizontal">
          <el-menu-item index="/front/home">首页</el-menu-item>
          <el-menu-item index="/front/rent">租车中心</el-menu-item>
          <el-menu-item index="/front/forum">租车论坛</el-menu-item>
          <el-menu-item index="/front/qa">租车问答</el-menu-item>
          <el-menu-item index="/front/notice">系统公告</el-menu-item>
          <el-menu-item index="/front/carLocation">车辆定位</el-menu-item>
        </el-menu>
      </div>
      <div class="front-header-right">
        <div v-if="!data.user.id">
          <el-button @click="router.push('/login')">登录</el-button>
          <el-button @click="router.push('/register')">注册</el-button>
        </div>
        <div style="display: flex; align-items: center" v-else>
          <div @click="router.push('/front/userMessage')" style="margin-right: 30px; cursor: pointer">
            <el-badge :value="data.messageCount" :hidden="data.messageCount === 0">
              <el-icon color="white" size="28"><Message /></el-icon>
            </el-badge>
          </div>
          <div>
            <el-dropdown style="cursor: pointer; height: 60px; color: white">
              <div style="display: flex; align-items: center">
                <img style="width: 40px; height: 40px; border-radius: 50%;" :src="data.user.avatar" alt="">
                <span style="margin-left: 5px;">{{ data.user.name }}</span><el-icon><arrow-down /></el-icon>
              </div>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item @click="router.push('/front/orders')">租车订单</el-dropdown-item>
                  <el-dropdown-item @click="router.push('/front/userForum')">我的发帖</el-dropdown-item>
                  <el-dropdown-item @click="router.push('/front/userQa')">我的提问</el-dropdown-item>
                  <el-dropdown-item @click="router.push('/front/userCollect')">我的收藏</el-dropdown-item>
                  <el-dropdown-item @click="router.push('/front/person')">个人信息</el-dropdown-item>
                  <el-dropdown-item @click="router.push('/front/password')">修改密码</el-dropdown-item>
                  <el-dropdown-item @click="logout">退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </div>
        </div>
      </div>
    </div>
    <div class="main-body">
      <RouterView @updateUser="updateUser" @updateMessageCount="loadUnreadMessage" />
    </div>

    <Footer />
  </div>
</template>

<script setup>
  import router from "@/router/index.js";
  import { reactive } from "vue";
  import request from "@/utils/request.js";
  import Footer from "@/components/Footer.vue";

  const data = reactive({
    user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
    messageCount: 0
  })

  const logout = () => {
    localStorage.removeItem('xm-user')
    router.push('/login')
  }

  const loadUnreadMessage = () => {
    request.get('/message/selectAll', {
      params: { isRead: '否', userId: data.user.id }
    }).then(res => {
      data.messageCount = res.data?.length
    })
  }
  if (data.user?.id) {
    loadUnreadMessage()
  }

  const updateUser = () => {
    data.user =  JSON.parse(localStorage.getItem('xm-user') || '{}')
  }
</script>

<style scoped>
@import "@/assets/css/front.css";
</style>