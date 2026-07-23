<template>
  <div class="main-content" style="width: 50%">
    <div style="margin-bottom: 20px">
      <el-input clearable @clear="load" v-model="data.title" placeholder="请输入标题搜索" style="width: 350px; height: 40px"></el-input>
      <el-button @click="load" type="primary" style="width: 80px; height: 40px; margin-left: 5px">搜 索</el-button>
    </div>
    <div>
      <div v-for="item in data.tableData" :key="item.id">
        <div @click="router.push('/front/forumDetail?id=' + item.id)" class="card"
             style="cursor: pointer; display: flex; grid-gap: 20px; margin-bottom: 10px">
          <img :src="item.image" alt="" style="width: 150px; height: 110px; display: block; border-radius: 5px">
          <div>
            <div style="font-size: 20px; font-weight: bold">{{ item.title }}</div>
            <div class="line2" style="height: 40px; line-height: 20px; margin: 10px 0; color: #666">{{ item.simpleContent }}</div>
            <div style="display: flex; align-items: center; color: #666">
              <el-icon style="position: relative; top: 1px; right: 3px"><User /></el-icon>{{ item.userName }}
              <el-icon style="position: relative; top: 1px; right: 3px; margin-left: 30px"><Clock /></el-icon>{{ item.time }}
              <el-icon style="position: relative; top: 1px; right: 3px; margin-left: 30px"><View /></el-icon>{{ item.count }}
            </div>
          </div>
        </div>
      </div>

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
  pageSize: 5,  // 每页的个数
  title: null
})

// 加载数据
const load = () => {
  request.get('/forum/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      title: data.title,
      state: '通过'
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