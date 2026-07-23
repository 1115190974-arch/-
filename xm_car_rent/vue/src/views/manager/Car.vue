<template>
  <div>
    <div class="card" style="margin-bottom: 5px">
      <el-input v-model="data.name" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入汽车名称查询"></el-input>
      <el-button type="info" plain @click="load">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>
    <div class="card" style="margin-bottom: 5px">
      <el-button type="primary" plain @click="handleAdd">新增</el-button>
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px">
      <el-table stripe :data="data.tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" />
        <el-table-column prop="brandName" label="品牌"></el-table-column>
        <el-table-column prop="categoryName" label="分类"></el-table-column>
        <el-table-column prop="cityName" label="城市"></el-table-column>
        <el-table-column prop="image" label="图片">
          <template #default="scope">
            <el-image style="width: 50px; height: 50px; display: block; border-radius: 5px" :src="scope.row.image" :preview-src-list="[scope.row.image]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="name" label="汽车名称"></el-table-column>
        <el-table-column prop="description" label="汽车简介" show-overflow-tooltip></el-table-column>
        <el-table-column label="汽车详情">
          <template #default="scope">
            <el-button size="small" type="primary" @click="view(scope.row.content)">查看详情</el-button>
          </template>
        </el-table-column>
        <el-table-column prop="seats" label="座位数"></el-table-column>
        <el-table-column prop="year" label="年款"></el-table-column>
        <el-table-column prop="volume" label="油箱容积"></el-table-column>
        <el-table-column prop="displacement" label="排量"></el-table-column>
        <el-table-column prop="fuel" label="燃油型号"></el-table-column>
        <el-table-column prop="price" label="价格"></el-table-column>
        <el-table-column prop="color" label="车辆颜色"></el-table-column>
        <el-table-column prop="rentCount" label="租车数量"></el-table-column>
        <el-table-column prop="count" label="剩余数量"></el-table-column>
        <el-table-column prop="collect" label="收藏量"></el-table-column>
        <el-table-column prop="state" label="状态">
          <template v-slot="scope">
            <el-tag type="danger" v-if="scope.row.state === '不可租'">不可租</el-tag>
            <el-tag type="success" v-if="scope.row.state === '可租'">可租</el-tag>
          </template>
        </el-table-column>

        <el-table-column label="操作" width="100" fixed="right">
          <template v-slot="scope">
            <el-button type="primary" circle :icon="Edit" @click="handleEdit(scope.row)"></el-button>
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>

    <el-dialog title="汽车信息" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="formRef" :model="data.form" :rules="data.rules" label-width="90px" style="padding: 20px">
        <el-form-item prop="brandId" label="品牌">
          <el-select style="width: 100%" v-model="data.form.brandId">
            <el-option v-for="item in data.brandList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item prop="categoryId" label="分类">
          <el-select style="width: 100%" v-model="data.form.categoryId">
            <el-option v-for="item in data.categoryList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item prop="cityId" label="城市">
          <el-select style="width: 100%" v-model="data.form.cityId">
            <el-option v-for="item in data.cityList" :key="item.id" :value="item.id" :label="item.name"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item prop="image" label="图片">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :headers="{ 'token': data.user.token }"
              :data="{ oldUrl: data.form.image || '' }"
              :on-success="handleFileUpload"
              list-type="picture"
          >
            <el-button type="primary">上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="name" label="汽车名称">
          <el-input v-model="data.form.name" placeholder="请输入汽车名称"></el-input>
        </el-form-item>
        <el-form-item prop="description" label="汽车描述">
          <el-input type="textarea" :rows="3" v-model="data.form.description" placeholder="请输入汽车描述"></el-input>
        </el-form-item>
        <el-form-item prop="seats" label="座位数">
          <el-input v-model="data.form.seats" placeholder="请输入座位数"></el-input>
        </el-form-item>
        <el-form-item prop="year" label="年款">
          <el-input v-model="data.form.year" placeholder="请输入年款"></el-input>
        </el-form-item>
        <el-form-item prop="volume" label="油箱容积">
          <el-input v-model="data.form.volume" placeholder="请输入油箱容积"></el-input>
        </el-form-item>
        <el-form-item prop="displacement" label="排量">
          <el-input v-model="data.form.displacement" placeholder="请输入排量"></el-input>
        </el-form-item>
        <el-form-item prop="fuel" label="燃油型号">
          <el-input v-model="data.form.fuel" placeholder="请输入燃油型号"></el-input>
        </el-form-item>
        <el-form-item prop="price" label="价格">
          <el-input-number style="width: 200px" :min="0" v-model="data.form.price" placeholder="请输入价格"></el-input-number>
        </el-form-item>
        <el-form-item prop="color" label="车辆颜色">
          <el-input v-model="data.form.color" placeholder="请输入车辆颜色"></el-input>
        </el-form-item>
        <el-form-item prop="state" label="状态">
          <el-radio-group v-model="data.form.state">
            <el-radio-button label="可租"></el-radio-button>
            <el-radio-button label="不可租"></el-radio-button>
          </el-radio-group>
        </el-form-item>

        <el-form-item prop="content" label="详情">
          <div style="border: 1px solid #ccc; width: 100%">
            <Toolbar
                style="border-bottom: 1px solid #ccc"
                :editor="editorRef"
                :mode="mode"
            />
            <Editor
                style="height: 500px; overflow-y: hidden;"
                v-model="data.form.content"
                :mode="mode"
                :defaultConfig="editorConfig"
                @onCreated="handleCreated"
            />
          </div>
        </el-form-item>

      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="save">确 定</el-button>
        </span>
      </template>
    </el-dialog>

    <el-dialog title="汽车详情" v-model="data.viewVisible" width="50%" :close-on-click-modal="false" destroy-on-close>
      <div class="editor-content-view" style="padding: 20px" v-html="data.content"></div>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.viewVisible = false">关 闭</el-button>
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

import '@wangeditor/editor/dist/css/style.css' // 引入 css
import {onBeforeUnmount, shallowRef} from "vue";
import { Editor, Toolbar } from '@wangeditor/editor-for-vue'

const formRef = ref()
const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-admin') || '{}'),
  formVisible: false,
  form: {},
  tableData: [],
  pageNum: 1,
  pageSize: 10,
  total: 0,
  title: null,
  ids: [],
  brandList: [],
  categoryList: [],
  cityList: [],
  viewVisible: false,
  content: null,
  rules: {
    name: [
      { required: true, message: '请输入分类名称', trigger: 'blur' }
    ],
    brandId: [
      { required: true, message: '请选择品牌', trigger: 'change' }
    ],
    categoryId: [
      { required: true, message: '请选择分类', trigger: 'change' }
    ],
    cityId: [
      { required: true, message: '请选择城市', trigger: 'change' }
    ],
    image: [
      { required: true, message: '请上传图片', trigger: 'blur' }
    ],
    description: [
      { required: true, message: '请输入描述', trigger: 'blur' }
    ],
    seats: [
      { required: true, message: '请输入座位数', trigger: 'blur' }
    ],
    year: [
      { required: true, message: '请输入年款', trigger: 'blur' }
    ],
    volume: [
      { required: true, message: '请输入油箱容积', trigger: 'blur' }
    ],
    displacement: [
      { required: true, message: '请输入排量', trigger: 'blur' }
    ],
    fuel: [
      { required: true, message: '请输入燃油型号', trigger: 'blur' }
    ],
    price: [
      { required: true, message: '请输入价格', trigger: 'blur' }
    ],
    color: [
      { required: true, message: '请输入车辆颜色', trigger: 'blur' }
    ],
    content: [
      { required: true, message: '请输入详情', trigger: 'blur' }
    ],

  }
})

/* wangEditor5 初始化开始 */
const baseUrl = import.meta.env.VITE_BASE_URL
const editorRef = shallowRef()  // 编辑器实例，必须用 shallowRef
const mode = 'default'
const editorConfig = { MENU_CONF: {} }
// 图片上传配置
editorConfig.MENU_CONF['uploadImage'] = {
  headers: {
    token: data.user.token,
  },
  server: baseUrl + '/files/wang/upload',  // 服务端图片上传接口
  fieldName: 'file'  // 服务端图片上传接口参数
}
// 组件销毁时，也及时销毁编辑器，否则可能会造成内存泄漏
onBeforeUnmount(() => {
  const editor = editorRef.value
  if (editor == null) return
  editor.destroy()
})
// 记录 editor 实例，重要！
const handleCreated = (editor) => {
  editorRef.value = editor
}
/* wangEditor5 初始化结束 */

const handleFileUpload = (res) => {
  data.form.image = res.data
}

const view = (content) => {
  data.content = content
  data.viewVisible = true
}

request.get('/brand/selectAll').then(res => {
  data.brandList = res.data
})

request.get('/category/selectAll').then(res => {
  data.categoryList = res.data
})

request.get('/city/selectAll').then(res => {
  data.cityList = res.data
})

const load = () => {
  request.get('/car/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      name: data.name
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    }
  })
}
const handleAdd = () => {
  data.form = { state: '上架' }
  data.formVisible = true
}
const handleEdit = (row) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.formVisible = true
}
const add = () => {
  request.post('/car/add', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const update = () => {
  request.put('/car/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    }
  })
}

const save = () => {
  formRef.value.validate(valid => {
    if (valid) {
      data.form.id ? update() : add()
    }
  })
}

const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/car/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("删除成功")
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
    request.delete("/car/delete/batch", {data: data.ids}).then(res => {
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
  data.name = null
  load()
}

load()
</script>