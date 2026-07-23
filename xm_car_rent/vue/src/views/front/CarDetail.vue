<template>
  <div class="main-content" style="width: 60%">
    <div class="card" style="padding: 20px; margin-bottom: 10px">
      <div style="display: flex; grid-gap: 20px; margin-bottom: 10px">
        <img :src="data.car.image" alt="" style="width: 350px; height: 240px; display: block; border-radius: 5px">
        <div style="flex: 1">
          <div style="display: flex; align-items: center; margin-bottom: 20px">
            <div style="flex: 1; font-size: 20px; font-weight: bold;">{{ data.car.name }}</div>
            <div>
              <el-button :disabled="data.car.state === '不可租'" type="success" plain @click="handleAdd">租车</el-button>
              <el-button type="warning" plain @click="addCollect">收藏({{ data.car.collect }})</el-button>
            </div>
          </div>

          <div style="background-color: #eee; padding: 10px; border-radius: 5px; box-shadow: 0 0 10px #eee; color: #666; margin-bottom: 10px">
            <div style="display: flex; align-items: center; margin-bottom: 15px">
              <div style="flex: 1; display: flex; align-items: center">车辆配置：
                <el-tag type="primary" style="margin-right: 5px">{{ data.car.seats }}</el-tag>
                <el-tag type="warning" style="margin-right: 5px">{{ data.car.displacement }}</el-tag>
                <el-tag type="info">{{ data.car.fuel }}</el-tag>
              </div>
              <div style="flex: 1; display: flex; align-items: center">状态：<el-tag type="success" v-if="data.car.state === '可租'">{{ data.car.state }}</el-tag>
                <el-tag type="danger" v-if="data.car.state === '不可租'">{{ data.car.state }}</el-tag>
              </div>
            </div>

            <div style="display: flex; align-items: center; margin-bottom: 15px">
              <div style="flex: 1; display: flex; align-items: center">所在城市：{{ data.car.cityName }}</div>
              <div style="flex: 1; display: flex; align-items: center">剩余数量：{{ data.car.count }}</div>
            </div>

            <div style="display: flex; align-items: center">
              <div style="flex: 1; display: flex; align-items: center">车辆颜色：{{ data.car.color }}</div>
              <div style="flex: 1; display: flex; align-items: center">单日租价：<b style="color: red">￥{{ data.car.price }}</b></div>
            </div>

          </div>

          <div style="background-color: #eee; padding: 10px; border-radius: 5px; box-shadow: 0 0 10px #eee; color: #666;
            display: flex; align-items: center; grid-gap: 10px">
            <div style="width: 20px; color: #000">提示</div>
            <div>在租车前，要了解清楚车辆的行驶区域是否有限制。如果只能在特定区域行驶，超出范围可能会产生额外费用或面临违约风险。</div>
          </div>
        </div>
      </div>

    </div>

    <div class="card" style="padding: 20px">
      <div v-html="data.car.content"></div>
    </div>

    <el-dialog title="租车信息" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="formRef" :model="data.form" :rules="data.rules" label-width="90px" style="padding: 20px">
        <div style="display: flex; align-items: center; grid-gap: 10px">
          <el-form-item prop="startTime" label="取车时间" style="flex: 1">
              <el-date-picker :disabled-date="disabledDate" v-model="data.form.startTime" type="date" placeholder="取车时间" format="YYYY-MM-DD" value-format="YYYY-MM-DD" />
          </el-form-item>
          <el-form-item prop="endTime" label="还车时间" style="flex: 1">
            <el-date-picker :disabled-date="disabledDate" v-model="data.form.endTime" type="date" placeholder="还车时间" format="YYYY-MM-DD" value-format="YYYY-MM-DD" />
          </el-form-item>
        </div>
        <el-form-item prop="phone" label="联系电话">
          <el-input v-model="data.form.phone" placeholder="请输入取车联系电话"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="add">确 定</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { reactive, ref } from "vue";
import request from "@/utils/request.js";
import router from "@/router/index.js";
import {ElMessage} from "element-plus";

const formRef = ref()
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  id: router.currentRoute.value.query.id,
  car: {},
  rules: {
    startTime: [
      { required: true, message: '请选择取车时间', trigger: 'change' }
    ],
    endTime: [
      { required: true, message: '请选择还车时间', trigger: 'change' }
    ],
    phone: [
      { required: true, message: '请输入联系方式', trigger: 'blur' }
    ]
  }
})

const disabledDate = (time) => {
  return time.getTime() <= Date.now()
}

const handleAdd = () => {
  data.form = {}
  data.formVisible = true
}

const add = () => {
  formRef.value.validate(valid => {
    if (valid) {
      data.form.carId = data.id
      data.form.userId = data.user.id
      request.post('/orders/add', data.form).then(res => {
        if (res.code === '200') {
          ElMessage.success('操作成功')
          data.formVisible = false
          loadCar()
        } else {
          ElMessage.error(res.msg)
        }
      })
    }
  })

}

const addCollect = () => {
  request.post('/collect/add', { userId: data.user.id, carId: data.id }).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      loadCar()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const loadCar = () => {
  request.get('/car/selectById/' + data.id).then(res => {
    data.car = res.data
  })
}
loadCar()

</script>

<style>

</style>