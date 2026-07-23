<template>
  <div class="car-location-container">
    <div class="card" style="margin-bottom: 10px">
      <el-radio-group v-model="data.mapType" @change="switchMapType">
        <el-radio-button label="all">全部显示</el-radio-button>
        <el-radio-button label="stations">仅管理处</el-radio-button>
        <el-radio-button label="mylocation">仅我的位置</el-radio-button>
      </el-radio-group>
      <el-button type="primary" style="margin-left: 20px" @click="refreshData">刷新数据</el-button>
      <el-button type="success" style="margin-left: 10px" @click="getMyLocation" :loading="data.locating">
        <el-icon><Location /></el-icon> 定位我的位置
      </el-button>
      <el-button type="danger" style="margin-left: 10px" @click="deleteMyLocation" :disabled="!data.myLocation.lat">
        <el-icon><Delete /></el-icon> 删除定位
      </el-button>
      <el-switch
        v-model="data.autoUpdate"
        active-text="实时更新位置"
        inactive-text="停止更新"
        style="margin-left: 20px"
        @change="toggleAutoUpdate"
      />
    </div>
    <div class="card" v-if="data.myLocation.lat">
      <el-descriptions :column="3" border>
        <el-descriptions-item label="我的纬度">{{ data.myLocation.lat.toFixed(6) }}</el-descriptions-item>
        <el-descriptions-item label="我的经度">{{ data.myLocation.lng.toFixed(6) }}</el-descriptions-item>
        <el-descriptions-item label="定位精度">{{ data.myLocation.accuracy ? data.myLocation.accuracy.toFixed(2) + ' 米' : '未知' }}</el-descriptions-item>
        <el-descriptions-item label="定位时间">{{ data.myLocation.time }}</el-descriptions-item>
        <el-descriptions-item label="定位状态">
          <el-tag :type="data.autoUpdate ? 'success' : 'info'">
            {{ data.autoUpdate ? '实时更新中' : '已停止' }}
          </el-tag>
        </el-descriptions-item>
      </el-descriptions>
    </div>
    <div class="card" style="margin-top: 10px">
      <div id="map-container" style="width: 100%; height: 600px"></div>
    </div>
  </div>
</template>

<script setup>
/**
 * 用户端定位组件脚本
 * 实现用户位置获取、保存、删除、实时更新等功能
 * 使用Leaflet地图库展示位置，高德地图瓦片服务
 */
import { reactive, onMounted, onBeforeUnmount, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Location, Delete } from '@element-plus/icons-vue'
import L from 'leaflet'  // Leaflet地图库
import 'leaflet/dist/leaflet.css'
import request from '@/utils/request.js'  // 封装的HTTP请求工具

/**
 * 坐标转换算法：WGS84转GCJ02（火星坐标系）
 * 背景：GPS设备返回的是WGS84坐标系，而中国地图使用GCJ02坐标系
 * 如果不转换，定位点会有几百米的偏移
 * @param {number} lng - WGS84经度
 * @param {number} lat - WGS84纬度
 * @returns {object} GCJ02坐标 {lng, lat}
 */
const wgs84togcj02 = (lng, lat) => {
  const pi = 3.1415926535897932384626
  const a = 6378245.0      // 长半轴
  const ee = 0.00669342162296594323  // 扁率
  
  // 如果坐标在中国境外，直接返回原坐标
  if (outOfChina(lng, lat)) {
    return { lng, lat }
  }
  
  // 计算偏移量
  let dLat = transformLat(lng - 105.0, lat - 35.0)
  let dLng = transformLng(lng - 105.0, lat - 35.0)
  const radLat = lat / 180.0 * pi
  let magic = Math.sin(radLat)
  magic = 1 - ee * magic * magic
  const sqrtMagic = Math.sqrt(magic)
  dLat = (dLat * 180.0) / ((a * (1 - ee)) / (magic * sqrtMagic) * pi)
  dLng = (dLng * 180.0) / (a / sqrtMagic * Math.cos(radLat) * pi)
  
  // 返回转换后的坐标
  const mgLat = lat + dLat
  const mgLng = lng + dLng
  return { lng: mgLng, lat: mgLat }
}

/**
 * 判断坐标是否在中国境内
 * @param {number} lng - 经度
 * @param {number} lat - 纬度
 * @returns {boolean} true-境外，false-境内
 */
const outOfChina = (lng, lat) => {
  return !(lng > 73.66 && lng < 135.05 && lat > 3.86 && lat < 53.55)
}

/**
 * 纬度偏移计算
 * @param {number} x - 相对中心点的经度偏移
 * @param {number} y - 相对中心点的纬度偏移
 * @returns {number} 纬度偏移量
 */
const transformLat = (x, y) => {
  const pi = 3.1415926535897932384626
  let ret = -100.0 + 2.0 * x + 3.0 * y + 0.2 * y * y + 0.1 * x * y + 0.2 * Math.sqrt(Math.abs(x))
  ret += (20.0 * Math.sin(6.0 * x * pi) + 20.0 * Math.sin(2.0 * x * pi)) * 2.0 / 3.0
  ret += (20.0 * Math.sin(y * pi) + 40.0 * Math.sin(y / 3.0 * pi)) * 2.0 / 3.0
  ret += (160.0 * Math.sin(y / 12.0 * pi) + 320 * Math.sin(y * pi / 30.0)) * 2.0 / 3.0
  return ret
}

/**
 * 经度偏移计算
 * @param {number} x - 相对中心点的经度偏移
 * @param {number} y - 相对中心点的纬度偏移
 * @returns {number} 经度偏移量
 */
const transformLng = (x, y) => {
  const pi = 3.1415926535897932384626
  let ret = 300.0 + x + 2.0 * y + 0.1 * x * x + 0.1 * x * y + 0.1 * Math.sqrt(Math.abs(x))
  ret += (20.0 * Math.sin(6.0 * x * pi) + 20.0 * Math.sin(2.0 * x * pi)) * 2.0 / 3.0
  ret += (20.0 * Math.sin(x * pi) + 40.0 * Math.sin(x / 3.0 * pi)) * 2.0 / 3.0
  ret += (150.0 * Math.sin(x / 12.0 * pi) + 300.0 * Math.sin(x * pi / 30.0)) * 2.0 / 3.0
  return ret
}

/**
 * 多次定位取平均值算法 - 提高定位精度
 * 连续定位3次，计算经纬度和精度的平均值，减少定位误差
 * @param {function} callback - 定位成功回调
 * @param {function} errorCallback - 定位失败回调
 */
const getAccurateLocation = (callback, errorCallback) => {
  const locations = []      // 存储多次定位结果
  const maxAttempts = 3     // 最多尝试3次
  let attempts = 0          // 当前尝试次数
  
  const attemptLocation = () => {
    // 调用浏览器原生定位API
    navigator.geolocation.getCurrentPosition(
      (position) => {
        attempts++
        locations.push(position)
        
        // 达到最大尝试次数，计算平均值
        if (attempts >= maxAttempts) {
          // 计算经纬度平均值
          const avgLat = locations.reduce((sum, loc) => sum + loc.coords.latitude, 0) / locations.length
          const avgLng = locations.reduce((sum, loc) => sum + loc.coords.longitude, 0) / locations.length
          const avgAccuracy = locations.reduce((sum, loc) => sum + loc.coords.accuracy, 0) / locations.length
          
          // 转换为GCJ02坐标系（适配高德地图）
          const gcjCoords = wgs84togcj02(avgLng, avgLat)
          
          const result = {
            coords: {
              latitude: gcjCoords.lat,
              longitude: gcjCoords.lng,
              accuracy: avgAccuracy
            }
          }
          
          // 调用成功回调
          callback(result)
        } else {
          // 继续下一次定位尝试（间隔1秒）
          setTimeout(attemptLocation, 1000)
        }
      },
      (error) => {
        // 定位失败处理
        if (attempts >= maxAttempts) {
          errorCallback(error)
        } else {
          attempts++
          setTimeout(attemptLocation, 1000)
        }
      },
      {
        enableHighAccuracy: true,  // 启用高精度模式
        timeout: 15000,            // 超时时间15秒
        maximumAge: 0              // 不使用缓存位置
      }
    )
  }
  
  // 开始第一次定位
  attemptLocation()
}

/**
 * 响应式数据对象
 * 存储地图实例、位置数据、图层组等状态信息
 */
const data = reactive({
  map: null,                    // Leaflet地图实例
  mapType: 'all',               // 地图显示模式：all-全部显示，stations-仅管理处，mylocation-仅我的位置
  stations: [],                 // 管理处位置列表
  stationLayerGroup: null,      // 管理处图层组（用于批量管理标记）
  myLocation: {                 // 用户当前位置信息
    lat: null,                  // 纬度
    lng: null,                  // 经度
    accuracy: null,             // 定位精度（米）
    time: null                  // 定位时间
  },
  myLocationLayerGroup: null,   // 我的位置图层组
  locating: false,              // 是否正在定位中
  autoUpdate: false,            // 是否开启实时更新
  watchId: null,                // 实时定位的watch ID
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),  // 当前登录用户信息
  lastLocationHash: ''          // 缓存上次位置哈希（用于快速比较位置是否变化）
})

/**
 * 初始化地图
 * 创建Leaflet地图实例，配置高德地图瓦片服务，创建图层组
 */
const initMap = () => {
  // 创建地图实例，初始中心点为合肥市中心
  data.map = L.map('map-container').setView([31.820586, 117.227239], 12)
  
  // 配置高德地图瓦片服务
  L.tileLayer('https://webrd01.is.autonavi.com/appmaptile?x={x}&y={y}&z={z}&lang=zh_cn&size=1&scale=1&style=8', {
    attribution: '高德地图',
    subdomains: ['webrd01', 'webrd02', 'webrd03', 'webrd04']
  }).addTo(data.map)
  
  // 创建图层组（用于批量管理和控制显示/隐藏）
  data.stationLayerGroup = L.layerGroup().addTo(data.map)
  data.myLocationLayerGroup = L.layerGroup().addTo(data.map)
  
  // 加载管理处位置数据
  loadStations()
}

/**
 * 保存用户位置到后端
 * 将用户定位信息发送到服务器存储
 * @param {number} lat - 纬度
 * @param {number} lng - 经度
 * @param {number} accuracy - 定位精度
 */
const saveUserLocation = async (lat, lng, accuracy) => {
  if (!data.user.id) return  // 用户未登录则不保存
  
  try {
    await request.post('/userLocation/save', {
      userId: data.user.id,
      userName: data.user.name,
      lat: lat,
      lng: lng,
      accuracy: accuracy,
      time: new Date().toLocaleString()
    })
  } catch (error) {
    console.error('保存位置失败:', error)
  }
}

/**
 * 获取用户当前位置
 * 调用浏览器地理定位API，使用多次定位取平均算法提高精度
 */
const getMyLocation = () => {
  // 检查浏览器是否支持地理定位
  if (!navigator.geolocation) {
    ElMessage.error('您的浏览器不支持地理定位功能')
    return
  }
  
  data.locating = true  // 设置定位中状态
  
  // 使用高精度定位算法
  getAccurateLocation(
    async (position) => {
      data.locating = false
      const { latitude, longitude, accuracy } = position.coords
      
      // 更新位置数据
      data.myLocation = {
        lat: latitude,
        lng: longitude,
        accuracy: accuracy,
        time: new Date().toLocaleString()
      }
      
      // 更新地图标记
      updateMyLocationMarker(latitude, longitude, accuracy)
      
      // 保存位置到后端
      await saveUserLocation(latitude, longitude, accuracy)
      
      // 显示成功提示
      ElMessage.success(`定位成功！精度：${accuracy.toFixed(2)}米`)
      
      // 地图视角移动到用户位置
      data.map.setView([latitude, longitude], 15)
    },
    (error) => {
      data.locating = false
      let errorMsg = '定位失败'
      // 根据错误码处理不同的定位失败情况
      switch (error.code) {
        case error.PERMISSION_DENIED:
          errorMsg = '用户拒绝了地理定位请求'
          break
        case error.POSITION_UNAVAILABLE:
          errorMsg = '位置信息不可用'
          break
        case error.TIMEOUT:
          errorMsg = '定位请求超时'
          break
        default:
          errorMsg = '未知错误'
      }
      ElMessage.error(errorMsg)
    }
  )
}

/**
 * 计算位置哈希值用于快速比较
 * 通过比较哈希值判断位置是否发生变化，避免不必要的DOM更新
 * @param {number} lat - 纬度
 * @param {number} lng - 经度
 * @returns {string} 位置哈希字符串
 */
const getLocationHash = (lat, lng) => {
  return `${lat?.toFixed(5)}:${lng?.toFixed(5)}`
}

/**
 * 更新用户位置标记
 * 在地图上显示用户位置标记和精度范围圆
 * @param {number} lat - 纬度
 * @param {number} lng - 经度
 * @param {number} accuracy - 定位精度
 */
const updateMyLocationMarker = (lat, lng, accuracy) => {
  // 快速比较，位置未变化则跳过更新（优化性能）
  const newHash = getLocationHash(lat, lng)
  if (newHash === data.lastLocationHash) {
    return
  }
  data.lastLocationHash = newHash
  
  // 清空旧的位置标记
  data.myLocationLayerGroup.clearLayers()
  
  // 创建自定义用户位置图标
  const myIcon = L.divIcon({
    className: 'custom-marker',
    html: '<div style="background-color: #67C23A; width: 36px; height: 36px; border-radius: 50%; border: 4px solid white; box-shadow: 0 2px 8px rgba(0,0,0,0.4); display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; font-size: 14px; animation: pulse 2s infinite;">我</div>',
    iconSize: [36, 36],
    iconAnchor: [18, 18]
  })
  
  // 创建位置标记
  const marker = L.marker([lat, lng], { icon: myIcon })
  
  // 创建精度范围圆（表示定位误差范围）
  const circle = L.circle([lat, lng], {
    radius: accuracy,
    color: '#67C23A',
    fillColor: '#67C23A',
    fillOpacity: 0.15,
    weight: 2
  })
  
  // 绑定弹窗显示位置详情
  marker.bindPopup(`
    <div style="padding: 10px; min-width: 200px;">
      <h4 style="margin: 0 0 10px 0; color: #67C23A; font-size: 16px;">我的位置</h4>
      <p style="margin: 5px 0;"><strong>纬度：</strong>${lat.toFixed(6)}</p>
      <p style="margin: 5px 0;"><strong>经度：</strong>${lng.toFixed(6)}</p>
      <p style="margin: 5px 0;"><strong>精度：</strong>${accuracy.toFixed(2)}米</p>
      <p style="margin: 5px 0;"><strong>时间：</strong>${new Date().toLocaleString()}</p>
    </div>
  `)
  
  // 添加到图层组
  data.myLocationLayerGroup.addLayer(marker)
  data.myLocationLayerGroup.addLayer(circle)
}

/**
 * 切换实时位置更新功能
 * 开启：持续监听位置变化，自动更新地图标记和后端数据
 * 关闭：停止位置监听
 */
const toggleAutoUpdate = () => {
  if (data.autoUpdate) {
    // 开启实时更新
    if (!navigator.geolocation) {
      ElMessage.error('您的浏览器不支持地理定位功能')
      data.autoUpdate = false
      return
    }
    
    // 使用watchPosition持续监听位置变化
    data.watchId = navigator.geolocation.watchPosition(
      async (position) => {
        // 转换坐标到GCJ02（适配高德地图）
        const gcjCoords = wgs84togcj02(position.coords.longitude, position.coords.latitude)
        const { latitude, longitude, accuracy } = {
          latitude: gcjCoords.lat,
          longitude: gcjCoords.lng,
          accuracy: position.coords.accuracy
        }
        
        // 更新位置数据
        data.myLocation = {
          lat: latitude,
          lng: longitude,
          accuracy: accuracy,
          time: new Date().toLocaleString()
        }
        
        // 更新地图标记
        updateMyLocationMarker(latitude, longitude, accuracy)
        
        // 保存位置到后端
        await saveUserLocation(latitude, longitude, accuracy)
      },
      (error) => {
        console.error('实时定位错误:', error)
      },
      {
        enableHighAccuracy: true,
        timeout: 10000,
        maximumAge: 0
      }
    )
    
    ElMessage.success('已开启实时位置更新')
  } else {
    // 关闭实时更新
    if (data.watchId !== null) {
      navigator.geolocation.clearWatch(data.watchId)
      data.watchId = null
    }
    ElMessage.info('已停止实时位置更新')
  }
}

/**
 * 删除用户定位信息
 * 删除后管理员将无法在地图上看到该用户位置，用户重新定位后可恢复显示
 */
const deleteMyLocation = async () => {
  if (!data.user.id) {
    ElMessage.error('用户未登录')
    return
  }
  
  try {
    // 确认删除操作
    await ElMessageBox.confirm('确定要删除您的定位信息吗？删除后管理员将无法在地图上看到您的位置', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    })
    
    // 停止实时更新（如果正在开启）
    if (data.autoUpdate) {
      data.autoUpdate = false
      if (data.watchId !== null) {
        navigator.geolocation.clearWatch(data.watchId)
        data.watchId = null
      }
    }
    
    // 调用后端删除接口
    await request({
      method: 'delete',
      url: `/userLocation/delete/${data.user.id}`
    })
    
    // 清空本地位置数据
    data.myLocation = {
      lat: null,
      lng: null,
      accuracy: null,
      time: null
    }
    data.lastLocationHash = ''
    
    // 清空地图上的标记
    data.myLocationLayerGroup.clearLayers()
    
    ElMessage.success('定位信息已删除')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('删除定位失败:', error)
      ElMessage.error('删除定位失败')
    }
  }
}

/**
 * 加载管理处位置数据
 * 初始化合肥市各区域车辆管理处的位置标记
 */
const loadStations = () => {
  // 合肥市车辆管理处位置数据（模拟数据）
  data.stations = [
    { id: 1, name: '蜀山区车辆管理处', address: '合肥市蜀山区长江西路', lng: 117.260, lat: 31.851, phone: '0551-65123456' },
    { id: 2, name: '包河区车辆管理处', address: '合肥市包河区芜湖路', lng: 117.295, lat: 31.798, phone: '0551-63456789' },
    { id: 3, name: '庐阳区车辆管理处', address: '合肥市庐阳区阜阳北路', lng: 117.285, lat: 31.878, phone: '0551-65678901' },
    { id: 4, name: '瑶海区车辆管理处', address: '合肥市瑶海区长江东路', lng: 117.330, lat: 31.868, phone: '0551-62345678' },
    { id: 5, name: '经开区车辆管理处', address: '合肥市经济技术开发区繁华大道', lng: 117.205, lat: 31.745, phone: '0551-63890123' }
  ]
  
  // 清空图层组（避免重复添加）
  data.stationLayerGroup.clearLayers()
  
  // 创建管理处标记图标（红色圆形）
  const redIcon = L.divIcon({
    className: 'custom-marker',
    html: '<div style="background-color: #f56c6c; width: 30px; height: 30px; border-radius: 50%; border: 3px solid white; box-shadow: 0 2px 5px rgba(0,0,0,0.3); display: flex; align-items: center; justify-content: center; color: white; font-weight: bold;">处</div>',
    iconSize: [30, 30],
    iconAnchor: [15, 15]
  })
  
  // 批量收集标记（优化性能，减少DOM操作）
  const markers = []
  
  data.stations.forEach(station => {
    const marker = L.marker([station.lat, station.lng], { icon: redIcon })
    
    // 绑定弹窗显示管理处详情
    marker.bindPopup(`
      <div style="padding: 10px; min-width: 200px;">
        <h4 style="margin: 0 0 10px 0; color: #409EFF; font-size: 16px;">${station.name}</h4>
        <p style="margin: 5px 0;"><strong>地址：</strong>${station.address}</p>
        <p style="margin: 5px 0;"><strong>电话：</strong>${station.phone}</p>
      </div>
    `)
    
    markers.push(marker)
  })
  
  // 批量添加到图层组（优化性能）
  markers.forEach(marker => data.stationLayerGroup.addLayer(marker))
  
  // 根据当前显示模式控制图层组可见性
  updateLayerVisibility()
}

/**
 * 更新图层可见性
 * 根据当前显示模式控制各图层组的显示/隐藏
 */
const updateLayerVisibility = () => {
  if (!data.map) return
  
  // 控制管理处图层组的显示
  if (data.mapType === 'all' || data.mapType === 'stations') {
    if (!data.map.hasLayer(data.stationLayerGroup)) {
      data.map.addLayer(data.stationLayerGroup)
    }
  } else {
    if (data.map.hasLayer(data.stationLayerGroup)) {
      data.map.removeLayer(data.stationLayerGroup)
    }
  }
  
  // 控制我的位置图层组的显示
  if (data.mapType === 'all' || data.mapType === 'mylocation') {
    if (!data.map.hasLayer(data.myLocationLayerGroup)) {
      data.map.addLayer(data.myLocationLayerGroup)
    }
  } else {
    if (data.map.hasLayer(data.myLocationLayerGroup)) {
      data.map.removeLayer(data.myLocationLayerGroup)
    }
  }
}

/**
 * 切换地图显示模式
 * @param {string} type - 显示模式：all/stations/mylocation
 */
const switchMapType = () => {
  updateLayerVisibility()
}

/**
 * 刷新数据
 * 重新加载管理处位置数据
 */
const refreshData = () => {
  loadStations()
  ElMessage.success('数据已刷新')
}

/**
 * 组件挂载时初始化地图
 */
onMounted(() => {
  initMap()
})

/**
 * 组件卸载时清理资源
 * 停止位置监听，销毁地图实例
 */
onBeforeUnmount(() => {
  // 停止实时位置监听
  if (data.watchId !== null) {
    navigator.geolocation.clearWatch(data.watchId)
  }
  // 销毁地图实例，释放资源
  if (data.map) {
    data.map.remove()
  }
})
</script>

<style scoped>
.car-location-container {
  padding: 20px;
  max-width: 1400px;
  margin: 0 auto;
}

.card {
  padding: 20px;
  background: #fff;
  border-radius: 4px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
}

#map-container {
  border-radius: 4px;
  z-index: 1;
}

:deep(.leaflet-popup-content-wrapper) {
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.15);
}

:deep(.leaflet-popup-content) {
  margin: 10px 15px;
}

@keyframes pulse {
  0% {
    box-shadow: 0 0 0 0 rgba(103, 194, 58, 0.7);
  }
  70% {
    box-shadow: 0 0 0 15px rgba(103, 194, 58, 0);
  }
  100% {
    box-shadow: 0 0 0 0 rgba(103, 194, 58, 0);
  }
}
</style>
