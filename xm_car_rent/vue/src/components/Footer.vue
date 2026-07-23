<template>
  <div style="background-color: #3c3c3c; height: 300px">
    <div style="width: 60%; margin: 0 auto; padding: 30px 0; display: flex; color: #ddd; ">
      <div style="flex: 1; font-size: 12px; line-height: 25px">
        <div style="font-size: 12px; line-height: 25px">
          <div style="font-size: 18px; margin-bottom: 20px">汽车租赁系统</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/front/home')" >租车首页</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/front/forum')">论坛中心</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/front/information')">资讯中心</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/front/qa')">用户问答</div>
        </div>
      </div>
      <div style="flex: 1; font-size: 12px; line-height: 25px">
        <div style="font-size: 12px; line-height: 25px">
          <div style="font-size: 18px; margin-bottom: 20px">新手指南</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/register')">注册新用户</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer " @click="router.push('/front/password')">修改密码</div>
        </div>
      </div>
      <div style="flex: 1; font-size: 12px; line-height: 25px">
        <div style="font-size: 12px; line-height: 25px">
          <div style="font-size: 18px; margin-bottom: 20px">其他功能</div>
          <div style="font-size: 15px; margin-bottom: 10px; cursor: pointer" @click="router.push('/front/person')">个人中心</div>
          <div style="font-size: 15px; margin-bottom: 10px ">联系我们</div>
        </div>
      </div>
      <div style="flex: 1; text-align: center; padding-top: 20px; font-size: 20px;">
        <img src="../assets/imgs/logo.png" alt="" style="width: 50px; margin-bottom: 10px">
        <div style="margin-bottom: 10px">轻松出行，从这里开始</div>
      </div>
    </div>
  </div>
</template>
<script setup>
import router from "@/router/index.js";

</script>