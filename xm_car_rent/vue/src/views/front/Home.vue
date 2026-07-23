<template>
  <div style="background-color: #efefef">
    <el-carousel height="500px" style="margin-bottom: 40px">
      <el-carousel-item v-for="item in data.imgs" :key="item">
        <img :src="item" alt="" style="width: 100%; height: 100%; object-fit: cover;">
      </el-carousel-item>
    </el-carousel>


    <div style="min-height: 70vh; width: 60%; margin: 0 auto">
      <div style="margin-bottom: 40px">
        <div style="text-align: center; font-size: 30px; font-weight: 300; margin-bottom: 10px">推荐汽车</div>
        <div style="text-align: center; color: #666; margin-bottom: 10px">精选最受用户欢迎的汽车</div>
        <div style="text-align: right; color: #006eff; cursor: pointer; margin-bottom: 10px" @click="router.push('/front/rent')">更多车型</div>
        <div style="margin-bottom: 40px">
          <el-row :gutter="20">
           <el-col :span="6" v-for="item in data.carList" :key="item.id">
             <div @click="router.push('/front/carDetail?id=' + item.id)" class="card item" style="cursor: pointer; margin-bottom: 20px; padding: 0">
               <img style="display: block; width: 100%; height: 180px; border-radius: 5px 5px 0 0" :src="item.image" alt="">
               <div style="padding: 10px">
                 <div style="font-weight: bold; font-size: 18px; margin-bottom: 10px">{{ item.name }}</div>
                 <div style="font-weight: bold; margin-bottom: 10px">
                   <el-tag type="primary" style="margin-right: 5px">{{item.seats }}</el-tag>
                   <el-tag type="success" style="margin-right: 5px">{{item.displacement }}</el-tag>
                   <el-tag type="info" style="margin-right: 5px">{{item.fuel }}</el-tag>
                   <el-tag style="color: orange" type="warning">{{item.color }}</el-tag>
                 </div>
                 <div style="display: flex; align-items: center">
                   <div style="color: #666; flex: 1">单日租价：<b style="color: red">￥{{ item.price }}</b></div>
                   <div style="color: #666">已租：{{ item.rentCount }}辆</div>
                 </div>
               </div>
             </div>
           </el-col>
          </el-row>
        </div>




      </div>

      <div style="padding-bottom: 100px">
        <div style="display: flex; grid-gap: 20px; flex-wrap: wrap; justify-content: space-between">
          <div @click="router.push('/front/rent?brandId=' + item.id)" v-for="item in data.brandList" :key="item.id" style="cursor: pointer; margin-bottom: 20px">
            <img style="display: block; width: 120px; height: 120px; border-radius: 50%" :src="item.img" alt="">
            <div style="margin-top: 10px; text-align: center">{{ item.name }}</div>
          </div>
        </div>
      </div>


    </div>

  </div>
</template>

<script setup>
import { reactive } from "vue";
import feichi from '@/assets/imgs/feichi.jpg'
import ren from '@/assets/imgs/ren.jpg'
import sheng from '@/assets/imgs/sheng.jpg'
import router from "@/router/index.js";
import request from "@/utils/request.js";

const data = reactive({
  imgs: [feichi, ren, sheng],
  carList: [],
  brandList: []
})

request.get('/brand/selectAll').then(res => {
  data.brandList = res.data
})

request.get('/car/selectAll', {
  params: {
    state: '可租'
  }
}).then(res => {
  // 根据租车的数据从高到低排序
  data.carList = res.data.sort((c1, c2) => c2.rentCount - c1.rentCount).splice(0, 8)
})
</script>