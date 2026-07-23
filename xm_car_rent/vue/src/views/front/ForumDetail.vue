<template>
  <div class="main-content" style="width: 50%">
    <div class="card" style="padding: 20px; margin-bottom: 10px">
      <div style="font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 15px">{{ data.forum.title }}</div>
      <div style="text-align: center; color: #666; margin-bottom: 30px">
        <el-icon style="position: relative; top: 1px; right: 3px"><User /></el-icon>{{ data.forum.userName }}
        <el-icon style="position: relative; top: 1px; right: 3px; margin-left: 30px"><Clock /></el-icon>{{ data.forum.time }}
        <el-icon style="position: relative; top: 1px; right: 3px; margin-left: 30px"><View /></el-icon>{{ data.forum.count }}
      </div>
      <div style="line-height: 25px; font-size: 16px">
        <div v-html="data.forum.content"></div>
      </div>
    </div>

    <div class="card" style="padding: 20px">
      <div style="font-size: 20px; font-weight: bold; margin-bottom: 10px">评论（{{ data.total }}）</div>
      <div style="margin-bottom: 20px">
        <div>
          <el-input type="textarea" :rows="3" v-model="data.form.content" placeholder="请输入你的评论"></el-input>
        </div>
        <div style="text-align: right; margin-top: 5px">
          <el-button @click="addComment" type="primary">评论</el-button>
        </div>
      </div>

      <div>
        <div v-for="item in data.tableData" :key="item.id">
          <div style="display: flex; grid-gap: 20px; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #dee">
            <img :src="item.userAvatar" alt="" style="display: block; width: 50px; height: 50px; border-radius: 50%">
            <div style="flex: 1">
              <div style="color: #666; margin-bottom: 5px">{{ item.userName }}</div>
              <div style="margin-bottom: 10px">{{ item.content }}</div>
              <div style="color: #666; font-size: 13px; margin-bottom: 20px">
                {{ item.time }}
                <span :style="{ color: item.replyShow ? 'blue' : '#666' }" style="margin-left: 50px; cursor: pointer" @click="showReply(item)">回复</span>
                <span @click="del(item.id)" v-if="data.user.id === item.userId" style="margin-left: 20px; cursor: pointer">删除</span>
              </div>
              <div v-if="item.replyShow" style="margin-bottom: 20px">
                <el-input type="textarea" v-model="item.replyContent" placeholder="请输入回复内容"></el-input>
                <div style="margin-top: 5px; text-align: right"><el-button @click="reply(item)" type="primary">回复</el-button></div>
              </div>

              <div v-for="sub in item.children" :key="sub.id">
                <div style="display: flex; grid-gap: 20px; margin-bottom: 10px;">
                  <img :src="sub.userAvatar" alt="" style="display: block; width: 50px; height: 50px; border-radius: 50%">
                  <div style="flex: 1">
                    <div style="color: #666; margin-bottom: 5px">{{ sub.userName }}</div>
                    <div style="margin-bottom: 10px">{{ sub.content }}</div>
                    <div style="color: #666; font-size: 13px; margin-bottom: 10px">
                      {{ sub.time }}
                      <span :style="{ color: sub.replyShow ? 'blue' : '#666' }" style="margin-left: 50px; cursor: pointer" @click="showReply(sub)">回复</span>
                      <span @click="del(sub.id)" v-if="data.user.id === sub.userId" style="margin-left: 20px; cursor: pointer">删除</span>
                    </div>
                    <div v-if="sub.replyShow">
                      <el-input type="textarea" v-model="sub.replyContent" placeholder="请输入回复内容"></el-input>
                      <div style="margin-top: 5px; text-align: right"><el-button @click="reply(sub)" type="primary">回复</el-button></div>
                    </div>
                  </div>
                </div>
              </div>

            </div>
          </div>
        </div>
      </div>

      <div style="margin-top: 20px" v-if="data.total">
        <el-pagination @current-change="loadComment" layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
      </div>
    </div>

  </div>
</template>

<script setup>
import { reactive } from "vue";
import request from "@/utils/request.js";
import router from "@/router/index.js";
import {ElMessage, ElMessageBox} from "element-plus";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  id: router.currentRoute.value.query.id,
  forum: {},
  tableData: [],
  pageNum: 1,
  pageSize: 10,
  total: 0,
  form: {},
})

const reply = (comment) => {
  if (!comment.replyContent) {
    ElMessage.warning('请输入回复内容')
    return
  }
  let form = {}
  form.userId = data.user.id
  form.forumId = data.id
  form.pid = comment.id
  form.content = comment.replyContent
  request.post('/comment/add', form).then(res => {
    if (res.code === '200') {
      ElMessage.success('回复成功')
      loadComment()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const showReply = (comment) => {
  comment.replyShow = !comment.replyShow
}

const addComment = () => {
  if (!data.form.content) {
    ElMessage.warning('请输入评论内容')
    return
  }
  data.form.userId = data.user.id
  data.form.forumId = data.id
  request.post('/comment/add', data.form).then(res => {
    if (res.code === '200') {
      data.form = {}
      ElMessage.success('评论成功')
      loadComment()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const del = (id) => {
  request.delete('/comment/deepDelete/' + id).then(res => {
    if (res.code === '200') {
      ElMessage.success("删除成功")
      loadComment()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const loadComment = () => {
  request.get('/comment/selectFrontPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      forumId: data.id
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    }
  })
}
loadComment()

request.get('/forum/selectById/' + data.id).then(res => {
  data.forum = res.data
})
</script>

<style>

</style>