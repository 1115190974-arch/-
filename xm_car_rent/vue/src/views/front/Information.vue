<template>
  <div class="main-content">
    <div style="margin-bottom: 20px">
      <el-input clearable @clear="load" v-model="data.title" placeholder="请输入资讯标题搜索" style="width: 350px; height: 40px"></el-input>
      <el-button @click="load" type="primary" style="width: 80px; height: 40px; margin-left: 5px">搜 索</el-button>
    </div>
    <div>
      <el-row :gutter="20">
       <el-col style="cursor: pointer" @click="router.push('/front/informationDetail?id=' + item.id)" :span="12" v-for="item in data.tableData" :key="item.id">
         <div class="card" style="display: flex; grid-gap: 20px; margin-bottom: 20px">
           <img :src="item.image" alt="" style="width: 140px; height: 110px; display: block">
           <div style="flex: 1">
             <div class="line1" style="font-size: 20px; margin-bottom: 10px">{{ item.title }}</div>
             <div class="line2" style="line-height: 20px; height: 40px; color: #666; margin-bottom: 10px">{{ item.simpleContent }}</div>
             <div style="color: #666; display: flex; align-items: center">
               <el-icon size="16" style="margin-right: 2px"><Clock /></el-icon> {{ item.time }}
               <el-icon size="16" style="margin-left: 20px; margin-right: 2px"><View /></el-icon> {{ item.readCount }}
             </div>
           </div>
         </div>
       </el-col>
      </el-row>
    </div>
    <div v-if="data.total" style="margin-top: 20px">
      <el-pagination @current-change="load" layout="total,prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>
  </div>
</template>

<script setup>
import { reactive } from "vue";
import request from "@/utils/request.js";
import router from "@/router/index.js";
import {ElMessage} from "element-plus";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,  // 当前的页码
  pageSize: 8,  // 每页的个数
  title: null
})

// 加载数据
const load = () => {
  request.get('/information/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      title: data.title
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
load()
</script>

<style scoped>

</style>