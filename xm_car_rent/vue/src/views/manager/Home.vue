<template>
  <div>
    <div style="display: flex; grid-gap: 10px; margin-bottom: 10px">
      <div class="card" style="flex: 1; padding: 20px; display: flex; align-items: center">
        <div style="text-align: center">
          <img src="@/assets/imgs/h1.png" alt="" style="display: inline-block; width: 30%">
        </div>
        <div>
          <div style="font-size: 20px; margin-bottom: 10px">车辆总数</div>
          <div style="font-size: 20px; font-weight: bold">{{ data.count.car }}</div>
        </div>
      </div>
      <div class="card" style="flex: 1; padding: 20px; display: flex; align-items: center">
        <div style="text-align: center">
          <img src="@/assets/imgs/h2.png" alt="" style="display: inline-block; width: 30%">
        </div>
        <div>
          <div style="font-size: 20px; margin-bottom: 10px">服务用户量</div>
          <div style="font-size: 20px; font-weight: bold">{{ data.count.user }}</div>
        </div>
      </div>
      <div class="card" style="flex: 1; padding: 20px; display: flex; align-items: center">
        <div style="text-align: center">
          <img src="@/assets/imgs/h3.png" alt="" style="display: inline-block; width: 30%">
        </div>
        <div>
          <div style="font-size: 20px; margin-bottom: 10px">订单总数</div>
          <div style="font-size: 20px; font-weight: bold">{{ data.count.orders }}</div>
        </div>
      </div>
      <div class="card" style="flex: 1; padding: 20px; display: flex; align-items: center">
        <div style="text-align: center">
          <img src="@/assets/imgs/h4.png" alt="" style="display: inline-block; width: 30%">
        </div>
        <div>
          <div style="font-size: 20px; margin-bottom: 10px">品牌数量</div>
          <div style="font-size: 20px; font-weight: bold">{{ data.count.brand }}</div>
        </div>
      </div>
    </div>

    <div style="display: flex; grid-gap: 10px">
      <div style="flex: 1">
        <div id="pie" class="card" style="padding: 20px; height: 500px"></div>
      </div>
      <div style="flex: 1">
        <div id="line" class="card" style="padding: 20px; height: 500px"></div>
      </div>
    </div>
  </div>
</template>

<script setup>

import {reactive, onMounted, onUnmounted} from "vue";
import request from "@/utils/request.js";
import {ElMessage} from "element-plus";
import * as echarts from 'echarts'

const pieOption = {
  title: {
    text: '各品牌汽车销售统计',
    subtext: '比例图',
    left: 'center'
  },
  tooltip: {
    trigger: 'item'
  },
  legend: {
    orient: 'vertical',
    left: 'left',
    top: 0
  },
  series: [
    {
      type: 'pie',
      center: ['50%', '60%'],
      radius: '50%',
      data: [],
      label: {
        show: true,
        formatter(param) {
          return param.name + ' (' + param.percent + '%)';
        }
      },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowOffsetX: 0,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }
  ]
}

const lineOption = {
  title: {
    text: '订单销量趋势图',
    left: 'center'
  },
  tooltip: {
    trigger: 'axis'
  },
  legend: {
    left: 'left'
  },
  xAxis: {
    name: '日期',
    type: 'category',
    data: []
  },
  yAxis: {
    name: '销量',
    type: 'value',
    min: 0,
    max: 25,
    interval: 5
  },
  grid: {
    top: '20%',
    bottom:'10%'
  },
  series: [
    {
      data: [],
      type: 'line',
      smooth: true,
      areaStyle: {
        opacity: 0.8, // 阴影的透明度
        color: 'rgb(185,190,255)' // 阴影的颜色和透明度
      },
      markPoint: {
        data: [
          { type: 'max', name: 'Max' },
          { type: 'min', name: 'Min' }
        ]
      },
      markLine: {
        data: [{ type: 'average', name: 'Avg' }]
      }
    },
  ]
}

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-admin') || '{}'),
  count: {}
})
request.get('/count').then(res => {
  data.count = res.data
})

let pieChart = null
let lineChart = null
let refreshTimer = null

const loadPieChart = () => {
  request.get('/pie').then(res => {
    pieOption.series[0].data = res.data || []
    pieChart.setOption(pieOption)
  })
}

const loadLineChart = () => {
  request.get('/line').then(res => {
    lineOption.xAxis.data = res.data.x || []
    lineOption.series[0].data = res.data.y || []
    lineChart.setOption(lineOption)
  })
}

// 等页面所有元素加载完成后再设置 echarts图表
onMounted(() => {
  // 初始化饼图
  let pieDom = document.getElementById('pie')
  pieChart = echarts.init(pieDom)
  loadPieChart()

  // 初始化折线图
  let lineDom = document.getElementById('line')
  lineChart = echarts.init(lineDom)
  loadLineChart()

  // 每30秒自动刷新数据
  refreshTimer = setInterval(() => {
    loadPieChart()
    loadLineChart()
    // 同时更新顶部统计数据
    request.get('/count').then(res => {
      data.count = res.data
    })
  }, 30000)
})

onUnmounted(() => {
  // 组件卸载时清除定时器
  if (refreshTimer) {
    clearInterval(refreshTimer)
  }
  // 销毁图表实例
  if (pieChart) {
    pieChart.dispose()
  }
  if (lineChart) {
    lineChart.dispose()
  }
})




</script>