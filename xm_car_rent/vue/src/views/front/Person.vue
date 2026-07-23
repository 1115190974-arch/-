<template>
  <div class="main-content" style="width: 40%">
    <el-form class="card" ref="user" :model="data.user" label-width="60px" style="padding: 20px">
      <div style="text-align: right; margin-bottom: 20px">
        <el-button @click="handleRecharge" type="warning">充值</el-button>
      </div>
      <div style="text-align: center; margin-bottom: 20px">
        <el-upload
            :action="baseUrl + '/files/upload'"
            :data="{ oldUrl: data.user.avatar || '' }"
            :on-success="handleFileUpload"
            :show-file-list="false"
            class="avatar-uploader"
        >
          <img v-if="data.user.avatar" :src="data.user.avatar" class="avatar" />
          <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
        </el-upload>
      </div>
      <el-form-item prop="username" label="用户名">
        <el-input disabled v-model="data.user.username" placeholder="请输入用户名"></el-input>
      </el-form-item>
      <el-form-item prop="name" label="姓名">
        <el-input v-model="data.user.name" placeholder="请输入姓名"></el-input>
      </el-form-item>
      <el-form-item prop="phone" label="电话">
        <el-input v-model="data.user.phone" placeholder="请输入电话"></el-input>
      </el-form-item>
      <el-form-item prop="email" label="邮箱">
        <el-input v-model="data.user.email" placeholder="请输入邮箱"></el-input>
      </el-form-item>
      <el-form-item label="余额">
        <div>{{ data.user.price }} 元</div>
      </el-form-item>
      <div style="text-align: center">
        <el-button type="primary" @click="update">保 存</el-button>
      </div>
    </el-form>


    <el-dialog title="充值信息" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="formRef" :model="data.form" :rules="data.rules" label-width="90px" style="padding: 20px">
        <el-form-item prop="payType" label="支付方式">
          <el-select style="width: 100%" v-model="data.form.payType">
            <el-option v-for="item in ['微信支付', '支付宝']" :key="item" :value="item" :label="item"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item prop="money" label="支付方式">
          <el-input-number :min="0" style="width: 200px" v-model="data.form.money" placeholder="请输入充值金额"></el-input-number>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="saveRecharge">确 定</el-button>
        </span>
      </template>
    </el-dialog>

  </div>
</template>

<script setup>
import { reactive, ref } from "vue";
import request from "@/utils/request.js";
import {ElMessage} from "element-plus";

const baseUrl = import.meta.env.VITE_BASE_URL
const formRef = ref()
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  form: {},
  rules: {
    payType: [
      { required: true, message: '请选择支方式', trigger: 'change' }
    ],
    money: [
      { required: true, message: '请输入金额', trigger: 'blur' }
    ]
  }
})

const handleRecharge = () => {
  data.formVisible = true
  data.form = {}
}

const saveRecharge = () => {
  formRef.value.validate(valid => {
    if (valid) {
      data.user.price = data.user.price + data.form.money
      request.put('/user/update', data.user).then(res => {
        if (res.code === '200') {
          ElMessage.success('充值成功')
          loadPrice()
          data.formVisible = false
        } else {
          ElMessage.error(res.msg)
        }
      })
    }
  })
}

const handleFileUpload = (res) => {
  data.user.avatar = res.data
}

const loadPrice  = () => {
  // 页面加载时更新用户的账户余额
  request.get('/user/selectById/' + data.user.id).then(res => {
    data.user.price = res.data.price
  })
}
loadPrice()

const emit = defineEmits(['updateUser'])
const update = () => {
  if (data.user.role === 'USER') {
    request.put('/user/update', data.user).then(res => {
      if (res.code === '200') {
        ElMessage.success('保存成功')
        localStorage.setItem('xm-user', JSON.stringify(data.user))
        emit('updateUser')
      } else {
        ElMessage.error(res.msg)
      }
    })
  }
}
</script>

<style>
.avatar-uploader {
  height: 120px;
}
.avatar-uploader .avatar {
  width: 120px;
  height: 120px;
  display: block;
}
.avatar-uploader .el-upload {
  border: 1px dashed var(--el-border-color);
  border-radius: 50%;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: var(--el-transition-duration-fast);
}

.avatar-uploader .el-upload:hover {
  border-color: var(--el-color-primary);
}

.el-icon.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 120px;
  height: 120px;
  text-align: center;
}
</style>