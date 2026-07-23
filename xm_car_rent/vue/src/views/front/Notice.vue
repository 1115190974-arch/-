<template>
  <div class="main-content" style="width: 50%">
    <div class="card" style="padding: 30px">
      <el-timeline style="max-width: 100%">
        <el-timeline-item
            color="#006eff"
            v-for="(item, index) in data.noticeData"
            :key="index"
            :timestamp="item.time"
        >
          <div style="font-size: 24px; font-weight: bold; margin-bottom: 15px">{{ item.title }}</div>
          <div style="font-size: 18px; line-height: 32px; text-align: justify; white-space: pre-wrap; margin-bottom: 20px">{{ item.content }}</div>
          <div>
            <img :src="bgImg" style="width: 100%; border-radius: 8px" alt="系统公告"/>
          </div>
          <div style="margin-top: 20px">
            <div style="font-size: 20px; font-weight: bold; margin-bottom: 15px; color: #333;">视频介绍</div>
            <video 
              controls 
              style="width: 100%; border-radius: 8px; background: #000;"
              :src="videoUrl"
              preload="metadata"
            >
              您的浏览器不支持视频播放
            </video>
          </div>
        </el-timeline-item>
      </el-timeline>
    </div>

  </div>
</template>

<script setup>
import { reactive } from 'vue'
import request from "@/utils/request.js";
import {ElMessage} from "element-plus";
import bgImg from "@/assets/imgs/bg.jpg";
import videoUrl from "@/assets/imgs/car_rental.mp4";

const data = reactive({
  noticeData: []
})

const loadNotice = () => {
  request.get('/notice/selectAll').then(res => {
    if (res.code === '200') {
      data.noticeData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadNotice()
</script>