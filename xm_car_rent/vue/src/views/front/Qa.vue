<template>
  <div class="main-content">
    <div style="margin-bottom: 20px">
      <el-input clearable @clear="load" v-model="data.question" placeholder="请输入问题名称搜索" style="width: 350px; height: 40px"></el-input>
      <el-button @click="load" type="primary" style="width: 80px; height: 40px; margin-left: 5px">搜 索</el-button>
    </div>
    <div>
      <el-row :gutter="20">
       <el-col @click="view(item)" :span="8" v-for="item in data.tableData" :key="item.id" style="margin-bottom: 20px; cursor: pointer">
         <div class="card" style="background-color: #f4f3ff; padding: 20px">
           <div style="font-size: 18px; font-weight: bold; margin-bottom: 10px" class="line2">{{ item.question }}</div>
           <div style="color: #999; font-size: 14px">
             <span v-if="item.answer">已回复</span>
             <span v-else style="color: #e6a23c">待回复</span>
           </div>
         </div>
       </el-col>
      </el-row>
    </div>
    <div v-if="data.total" style="margin-top: 20px">
      <el-pagination @current-change="load" layout="total,prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total"/>
    </div>

    <el-dialog title="问答详情" v-model="data.formVisible" width="40%" destroy-on-close>
      <div style="padding: 20px">
        <div style="margin-bottom: 15px; font-size: 20px"><b>Q：</b>{{ data.qa.question }}</div>
        <div style="line-height: 24px"><b>A：</b>{{ data.qa.answer }}</div>
      </div>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">关 闭</el-button>
        </span>
      </template>
    </el-dialog>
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
  question: null,
  formVisible: false,
  qa: {}
})

const view = (qa) => {
  data.qa = qa
  data.formVisible = true
}

// 加载数据
const load = () => {
  request.get('/qa/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      question: data.question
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
.line2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
}
</style>