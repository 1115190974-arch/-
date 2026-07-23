<template>
  <div class="main-content" style="width: 70%">
    <div style="display: flex; grid-gap: 20px">
      <!-- 左侧主要内容区 -->
      <div style="flex: 1">
        <!-- 筛选区域 -->
        <div class="card" style="margin-bottom: 20px; padding: 20px">
          <!-- 城市选择 -->
          <div style="margin-bottom: 20px; display: flex; align-items: center">
            <span style="margin-right: 10px; font-weight: bold">城市：</span>
            <el-select @change="load" style="width: 200px" v-model="data.cityId" placeholder="请选择租车城市">
              <el-option v-for="item in data.cityList" :key="item.id" :value="item.id" :label="item.name"></el-option>
            </el-select>
            <el-button type="success" @click="reset" style="margin-left: 10px">重置查询</el-button>
          </div>
          <!-- 类型筛选 -->
          <div style="margin-bottom: 15px; display: flex; align-items: flex-start">
            <span style="margin-right: 10px; font-weight: bold; white-space: nowrap">类型：</span>
            <div>
              <el-button 
                :type="data.categoryId === null ? 'primary' : 'default'" 
                @click="loadByCategory(null)" 
                style="margin-bottom: 10px; margin-left: 0; margin-right: 10px">全部</el-button>
              <el-button 
                :type="data.categoryId === item.id ? 'primary' : 'default'" 
                @click="loadByCategory(item.id)" 
                style="margin-bottom: 10px; margin-left: 0; margin-right: 10px" 
                v-for="item in data.categoryList" 
                :key="item.id">{{ item.name }}</el-button>
            </div>
          </div>
          <!-- 品牌筛选 -->
          <div style="display: flex; align-items: flex-start">
            <span style="margin-right: 10px; font-weight: bold; white-space: nowrap">品牌：</span>
            <div style="flex: 1">
              <el-button 
                :type="data.brandId === null ? 'primary' : 'default'" 
                @click="loadByBrand(null)" 
                style="margin-bottom: 10px; margin-left: 0; margin-right: 10px">全部</el-button>
              <el-button 
                :type="data.brandId === item.id ? 'primary' : 'default'" 
                @click="loadByBrand(item.id)" 
                style="margin-bottom: 10px; margin-left: 0; margin-right: 10px" 
                v-for="item in data.brandList" 
                :key="item.id">{{ item.name }}</el-button>
            </div>
          </div>
        </div>

        <!-- 车辆列表 -->
        <div>
          <div v-for="item in data.tableData" :key="item.id" style="margin-bottom: 15px">
            <div @click="router.push('/front/carDetail?id=' + item.id)" class="card" style="cursor: pointer; display: flex; padding: 15px; align-items: center">
              <!-- 车辆图片 -->
              <img style="display: block; width: 200px; height: 130px; border-radius: 5px; object-fit: cover" :src="item.image" alt="">
              <!-- 车辆信息 -->
              <div style="flex: 1; margin-left: 20px">
                <div style="font-size: 20px; font-weight: bold; margin-bottom: 10px; color: #333">{{ item.name }}</div>
                <div style="color: #666; margin-bottom: 15px; line-height: 22px; font-size: 14px">{{ item.description || '暂无描述' }}</div>
                <div style="display: flex; align-items: center; margin-bottom: 10px">
                  <el-tag type="primary" style="margin-right: 8px">{{ item.seats }}</el-tag>
                  <el-tag type="success" style="margin-right: 8px">{{ item.displacement }}</el-tag>
                  <el-tag type="info" style="margin-right: 8px">{{ item.fuel }}</el-tag>
                  <el-tag type="warning">{{ item.color }}</el-tag>
                </div>
                <div style="display: flex; align-items: center; justify-content: space-between">
                  <div style="color: #ff4d4f; font-size: 18px; font-weight: bold">
                    ￥{{ item.price }}<span style="font-size: 14px; color: #999; font-weight: normal">/天</span>
                  </div>
                  <div style="color: #666; font-size: 14px">
                    <el-icon style="position: relative; top: 2px; margin-right: 3px"><Location /></el-icon>{{ item.cityName }}
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 分页 -->
        <div v-if="data.total" style="margin-top: 30px; display: flex; justify-content: center">
          <el-pagination 
            @current-change="load" 
            layout="total, prev, pager, next" 
            :page-size="data.pageSize" 
            v-model:current-page="data.pageNum" 
            :total="data.total"/>
        </div>


      </div>

      <!-- 右侧边栏 -->
      <div style="width: 280px">
        <!-- 租车排行榜 -->
        <div class="card" style="padding: 20px; margin-bottom: 20px">
          <div style="display: flex; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #006eff; padding-bottom: 10px">
            <el-icon style="font-size: 20px; color: #006eff; margin-right: 8px"><Trophy /></el-icon>
            <span style="font-size: 18px; font-weight: bold">租车量排行榜</span>
          </div>

          <div @click="router.push('/front/carDetail?id=' + item.id)" 
               v-for="(item, index) in data.carList" 
               :key="item.id"
               style="padding: 12px 0; border-bottom: 1px solid #eee; cursor: pointer; display: flex; align-items: center; justify-content: space-between">
            <div style="display: flex; align-items: center">
              <div style="width: 24px; height: 24px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 14px; margin-right: 10px"
                   :style="{ 
                     backgroundColor: index === 0 ? '#ff4d4f' : index === 1 ? '#ff7a45' : index === 2 ? '#ffa940' : '#f0f0f0',
                     color: index < 3 ? '#fff' : '#666'
                   }">
                {{ index + 1 }}
              </div>
              <span style="font-size: 15px; color: #333">{{ item.name }}</span>
            </div>
            <div style="font-size: 12px; color: #999">已租{{ item.rentCount }}辆</div>
          </div>
        </div>

        <!-- 租车常见问题 -->
        <div class="card" style="padding: 20px">
          <div style="display: flex; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #52c41a; padding-bottom: 10px">
            <el-icon style="font-size: 20px; color: #52c41a; margin-right: 8px"><QuestionFilled /></el-icon>
            <span style="font-size: 18px; font-weight: bold">租车常见问题</span>
          </div>
          <div v-for="item in data.qaList" :key="item.id" style="margin-bottom: 15px; padding-bottom: 15px; border-bottom: 1px dashed #eee">
            <div style="margin-bottom: 8px; display: flex; align-items: flex-start">
              <div style="min-width: 20px; height: 20px; border-radius: 50%; background-color: #faad14; color: #fff; display: flex; align-items: center; justify-content: center; font-size: 12px; margin-right: 8px; margin-top: 2px">Q</div>
              <span style="font-size: 14px; color: #333; line-height: 22px; font-weight: 500">{{ item.question }}</span>
            </div>
            <div style="display: flex; align-items: flex-start">
              <div style="min-width: 20px; height: 20px; border-radius: 50%; background-color: #52c41a; color: #fff; display: flex; align-items: center; justify-content: center; font-size: 12px; margin-right: 8px; margin-top: 2px">A</div>
              <span style="font-size: 13px; color: #666; line-height: 22px">{{ item.answer }}</span>
            </div>
          </div>
        </div>
      </div>

    </div>

  </div>
</template>

<script setup>
import { reactive } from "vue";
import request from "@/utils/request.js";
import router from "@/router/index.js";
import {ElMessage} from "element-plus";
import { Trophy, QuestionFilled, Location } from '@element-plus/icons-vue'

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  tableData: [],
  total: 0,
  pageNum: 1,
  pageSize: 5,
  name: null,
  cityList: [],
  categoryList: [],
  carList: [],
  brandList: [],
  cityId: null,
  categoryId: null,
  brandId: parseInt(router.currentRoute.value.query.brandId || '0') || null,
  qaList: []
})

const loadByCategory = (categoryId) => {
  data.categoryId = categoryId
  load()
}

const loadByBrand = (brandId) => {
  data.brandId = brandId
  load()
}

request.get('/city/selectAll').then(res => { data.cityList = res.data })
request.get('/category/selectAll').then(res => { data.categoryList = res.data })
request.get('/brand/selectAll').then(res => { data.brandList = res.data })

request.get('/car/selectAll').then(res => { data.carList = res.data.sort((c1, c2) => c2.rentCount - c1.rentCount).splice(0, 5) })

request.get('/qa/selectAll', { params: { status: '已回复' } }).then(res => { data.qaList = res.data.splice(0, 5) })

const load = () => {
  request.get('/car/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      cityId: data.cityId,
      categoryId: data.categoryId,
      brandId: data.brandId,
      state: '可租'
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

const reset = () => {
  data.cityId = null
  data.categoryId = null
  data.brandId = null
  load()
}
</script>

<style scoped>
</style>
