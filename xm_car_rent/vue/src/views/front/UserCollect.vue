<template>
  <div class="main-content" style="width: 50%">
    <div style="font-size: 24px; font-weight: bold; margin-bottom: 20px">我收藏的汽车（{{ data.total }}）</div>
    <div style="margin-bottom: 10px">
      <div @click="router.push('/front/carDetail?id=' + item.carId)" class="card" v-for="item in data.tableData" :key="item.id"
           style="margin-bottom: 10px; cursor: pointer">
        <div style="display: flex; grid-gap: 20px">
          <img style="width: 150px; height: 100px; border-radius: 5px" :src="item.carImage" alt="">
          <div style="flex: 1">
            <div style="font-size: 20px; font-weight: bold;">{{ item.carName }}</div>
            <div style="color: #666; margin: 10px 0">{{ item.description }}</div>
            <div style="display: flex; align-items: center">
              <div style="flex: 1">单日租价：<b style="color: red">￥{{ item.price }}</b></div>
              <div><el-button size="small" @click.stop="delCollect(item.id)" plain type="danger">取消收藏</el-button></div>
            </div>

          </div>
        </div>
      </div>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>

  </div>
</template>

<script setup>

import {reactive, ref} from "vue";
import request from "@/utils/request.js";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";
import router from "@/router/index.js";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  formVisible: false,
  form: {},
  tableData: [],
  pageNum: 1,
  pageSize: 5,
  total: 0,
  carName: null,
  ids: [],
})

const load = () => {
  request.get('/collect/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      userId: data.user.id
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
      // 批量查询车辆信息，确保拿到价格
      if (data.tableData.length > 0) {
        request.get('/car/selectAll').then(carRes => {
          if (carRes.code === '200') {
            const carMap = {}
            carRes.data.forEach(car => {
              carMap[car.id] = car
            })
            data.tableData.forEach(item => {
              if (carMap[item.carId]) {
                // 补充车辆信息
                if (!item.price && carMap[item.carId].price) {
                  item.price = carMap[item.carId].price
                }
                if (!item.description && carMap[item.carId].description) {
                  item.description = carMap[item.carId].description
                }
              }
            })
          }
        })
      }
    }
  })
}

load()

const delCollect = (id) => {
  request.delete('/collect/delete/' + id).then(res => {
    ElMessage.success('取消成功')
    load()
  })
}
</script>