<template>
  <div class="main-content" style="width: 80%">
    <div style="font-size: 24px; font-weight: bold; margin-bottom: 20px">我的租车订单（{{ data.total }}）</div>
    <div class="card" style="margin-bottom: 5px">
      <el-input v-model="data.carName" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入汽车名称查询"></el-input>
      <el-button type="info" plain @click="load">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px">
      <el-table stripe :data="data.tableData" @selection-change="handleSelectionChange">
        <el-table-column prop="userName" label="用户"></el-table-column>
        <el-table-column prop="carName" label="车辆"></el-table-column>
        <el-table-column prop="startTime" label="取车时间"></el-table-column>
        <el-table-column prop="endTime" label="还车时间"></el-table-column>
        <el-table-column prop="actualDate" label="实际还车时间"></el-table-column>
        <el-table-column prop="totalPrice" label="总价格">
          <template #default="scope">
            <b style="color: red">￥{{scope.row.totalPrice }}</b>
          </template>
        </el-table-column>
        <el-table-column prop="phone" label="联系电话"></el-table-column>
        <el-table-column prop="totalDays" label="租车时间">
          <template #default="scope">
            <span>{{scope.row.totalDays }}天</span>
          </template>
        </el-table-column>
        <el-table-column prop="state" label="状态">
          <template v-slot="scope">
            <el-tag type="danger" v-if="scope.row.state === '已取消'">已取消</el-tag>
            <el-tag type="info" v-if="scope.row.state === '待发车'">待发车</el-tag>
            <el-tag type="primary" v-if="scope.row.state === '待取车'">待取车</el-tag>
            <el-tag type="warning" v-if="scope.row.state === '待还车'">待还车</el-tag>
            <el-tag type="success" v-if="scope.row.state === '已还车'">已还车</el-tag>
            <el-tag type="danger" v-if="scope.row.state === '车辆异常'">车辆异常</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="description" label="异常说明"></el-table-column>
        <el-table-column prop="address" label="取车地点"></el-table-column>
        <el-table-column prop="rentPhone" label="取车联系电话"></el-table-column>
        <el-table-column label="操作" width="100">
          <template v-slot="scope">
            <el-button type="danger" @click="cancel(scope.row)" v-if="scope.row.state === '待发车'">取消</el-button>
            <el-button type="primary" @click="update(scope.row, '待还车')" v-if="scope.row.state === '待取车'">取车</el-button>
            <el-button type="success" @click="update(scope.row, '已还车')" v-if="scope.row.state === '待还车'">还车</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>

    <el-dialog title="发车信息" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="formRef" :model="data.form" :rules="data.rules" label-width="120px" style="padding: 20px">
        <el-form-item prop="address" label="取车地点">
          <el-input type="textarea" :rows="3" v-model="data.form.address" placeholder="请输入取车地点"></el-input>
        </el-form-item>
        <el-form-item prop="rentPhone" label="取车联系电话">
          <el-input v-model="data.form.rentPhone" placeholder="请输入取车联系电话"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="save">确 定</el-button>
        </span>
      </template>
    </el-dialog>

    <el-dialog title="车辆异常" v-model="data.formVisible1" width="40%" destroy-on-close>
      <el-form ref="formRef" :model="data.form" :rules="data.rules" label-width="90px" style="padding: 20px">
        <el-form-item prop="description" label="异常说明">
          <el-input type="textarea" :rows="3" v-model="data.form.description" placeholder="请输入异常说明"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible1 = false">取 消</el-button>
          <el-button type="primary" @click="save">确 定</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>

import {reactive, ref} from "vue";
import request from "@/utils/request.js";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";

const formRef = ref()
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  formVisible: false,
  formVisible1: false,
  form: {},
  tableData: [],
  pageNum: 1,
  pageSize: 10,
  total: 0,
  name: null,
  ids: [],
  rules: {
    address: [
      { required: true, message: '请输入取车地点', trigger: 'blur' }
    ],
    rentPhone: [
      { required: true, message: '请输入取车联系电话', trigger: 'blur' }
    ],
    description: [
      { required: true, message: '请输入异常说明', trigger: 'blur' }
    ]
  }
})

const load = () => {
  request.get('/orders/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      carName: data.carName,
      userId: data.user.id
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    }
  })
}

const handleEdit = (row) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.form.state = '待取车'
  data.formVisible = true
}
const handleWrong = (row) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.form.state = '车辆异常'
  data.formVisible1 = true
}


const update = (row, state) => {
  let str = '取车'
  if (state === '已还车') {
    str = '还车'
  }
  ElMessageBox.confirm('您确定' + str + '吗？', str + '确认', { type: 'warning' }).then(res => {
    data.form = JSON.parse(JSON.stringify(row))
    data.form.state = state
    request.put('/orders/update', data.form).then(res => {
      if (res.code === '200') {
        ElMessage.success(str + "成功")
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}

const save = () => {
  formRef.value.validate(valid => {
    if (valid) {
      data.form.id ? update() : add()
    }
  })
}

const cancel = (row) => {
  ElMessageBox.confirm('取消订单后您租车金额会退回账户，您确定取消吗？', '取消确认', { type: 'warning' }).then(res => {
    data.form = JSON.parse(JSON.stringify(row))
    data.form.state = '已取消'
    request.put('/orders/update', data.form).then(res => {
      if (res.code === '200') {
        ElMessage.success("取消成功")
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const delBatch = () => {
  if (!data.ids.length) {
    ElMessage.warning("请选择数据")
    return
  }
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete("/orders/delete/batch", {data: data.ids}).then(res => {
      if (res.code === '200') {
        ElMessage.success('操作成功')
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const handleSelectionChange = (rows) => {
  data.ids = rows.map(v => v.id)
}

const reset = () => {
  data.carName = null
  load()
}

load()
</script>