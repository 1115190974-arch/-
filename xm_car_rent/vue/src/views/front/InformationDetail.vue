<template>
  <div class="main-content" style="width: 60%">
    <div class="card" style="padding: 20px">
      <div style="font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 20px">{{ data.information.title }}</div>
      <div style="text-align: center; color: #666; margin-bottom: 40px">
        <span>发布时间：{{ data.information.time }}</span>
        <span style="margin-left: 20px">浏览量：{{ data.information.readCount }}</span>
      </div>
      <div style="line-height: 24px; padding: 0 20px">
        <div v-html="data.information.content"></div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive } from "vue";
import request from "@/utils/request.js";
import router from "@/router/index.js";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  id: router.currentRoute.value.query.id,
  information: {}
})


request.get('/information/selectById/' + data.id).then(res => {
  data.information = res.data
})
</script>

<style>

</style>