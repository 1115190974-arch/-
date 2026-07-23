<template>
  <div class="car-location-container">
    <div class="card" style="margin-bottom: 10px">
      <el-radio-group v-model="data.mapType" @change="switchMapType">
        <el-radio-button label="all">全部显示</el-radio-button>
        <el-radio-button label="stations">仅管理处</el-radio-button>
        <el-radio-button label="users">仅用户位置</el-radio-button>
        <el-radio-button label="mylocation">仅我的位置</el-radio-button>
      </el-radio-group>
      <el-button type="primary" style="margin-left: 20px" @click="refreshData">刷新数据</el-button>
      <el-button type="success" style="margin-left: 10px" @click="getMyLocation" :loading="data.locating">
        <el-icon><Location /></el-icon> 定位我的位置
      </el-button>
      <el-switch
        v-model="data.autoUpdate"
        active-text="实时更新位置"
        inactive-text="停止更新"
        style="margin-left: 20px"
        @change="toggleAutoUpdate"
      />
      <el-tag type="info" style="margin-left: 20px">在线用户: {{ data.userLocations.length }}</el-tag>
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
 * 管理员端定位管理组件脚本
 * 实现管理员查看所有用户位置、管理处位置、实时刷新等功能
 * 使用Leaflet地图库展示位置，高德地图瓦片服务
 */
import { reactive, onMounted, onBeforeUnmount } from 'vue'
import { ElMessage } from 'element-plus'
import { Location } from '@element-plus/icons-vue'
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
 * 响应式数据对象
 * 存储地图实例、位置数据、图层组等状态信息
 */
const data = reactive({
  map: null,                    // Leaflet地图实例
  mapType: 'all',               // 地图显示模式：all-全部，stations-仅管理处，users-仅用户，mylocation-仅我的位置
  stations: [],                 // 管理处位置列表
  stationLayerGroup: null,      // 管理处图层组
  userLayerGroup: null,         // 用户位置图层组
  myLocationLayerGroup: null,   // 管理员位置图层组
  userLocations: [],            // 用户位置列表（从后端获取）
  userMarkersMap: new Map(),    // 用户ID到标记的映射（用于快速查找和更新）
  myLocation: {                 // 管理员当前位置
    lat: null,
    lng: null,
    accuracy: null,
    time: null
  },
  locating: false,              // 是否正在定位中
  autoUpdate: false,            // 是否开启实时更新
  watchId: null,                // 实时定位的watch ID
  refreshTimer: null,           // 定时刷新用户位置的定时器
  lastUserLocationsHash: '',    // 缓存上次用户位置数据哈希（用于快速比较）
  isLoading: false              // 是否正在加载数据（防止并发请求）
})

/**
 * 初始化地图
 * 创建Leaflet地图实例，配置高德地图瓦片服务，创建图层组，启动定时刷新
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
  data.userLayerGroup = L.layerGroup().addTo(data.map)
  data.myLocationLayerGroup = L.layerGroup().addTo(data.map)
  
  // 加载初始数据
  loadStations()
  loadUserLocations()
  
  // 定时刷新用户位置（每3秒刷新一次，实时监控用户位置变化）
  data.refreshTimer = setInterval(() => {
    loadUserLocations()
  }, 3000)
}

/**
 * 计算用户位置数据的哈希值用于快速比较
 * 通过比较哈希值判断数据是否发生变化，避免不必要的DOM更新
 * @param {Array} locations - 用户位置列表
 * @returns {string} 数据哈希字符串
 */
const getLocationsHash = (locations) => {
  if (!locations || locations.length === 0) return ''
  return locations.map(u => `${u.userId}:${u.lat?.toFixed(4)}:${u.lng?.toFixed(4)}`).join('|')
}

/**
 * 加载所有用户位置（带防抖和缓存优化）
 * 通过哈希比较避免不必要的DOM更新，提高性能
 */
const loadUserLocations = async () => {
  // 防止并发请求（防抖处理）
  if (data.isLoading) return
  
  data.isLoading = true
  
  try {
    // 从后端获取所有用户位置
    const res = await request.get('/userLocation/selectAll')
    if (res.code === '200') {
      const newUserLocations = res.data || []
      
      // 快速哈希比较，数据未变化则跳过更新（性能优化）
      const newHash = getLocationsHash(newUserLocations)
      if (newHash === data.lastUserLocationsHash) {
        data.isLoading = false
        return
      }
      
      // 更新缓存哈希和数据
      data.lastUserLocationsHash = newHash
      data.userLocations = newUserLocations
      
      // 使用 requestAnimationFrame 优化渲染（将DOM更新放到下一帧）
      requestAnimationFrame(() => {
        updateUserLocationMarkers(newUserLocations)
      })
    }
  } catch (error) {
    console.error('加载用户位置失败:', error)
  } finally {
    data.isLoading = false
  }
}

/**
 * 计算两点之间的距离（简化版，单位：度）
 * 用于检测用户位置是否重叠
 * @param {number} lat1 - 点1纬度
 * @param {number} lng1 - 点1经度
 * @param {number} lat2 - 点2纬度
 * @param {number} lng2 - 点2经度
 * @returns {number} 两点距离（度）
 */
const calculateDistance = (lat1, lng1, lat2, lng2) => {
  const dLat = lat1 - lat2
  const dLng = lng1 - lng2
  return Math.sqrt(dLat * dLat + dLng * dLng)
}

/**
 * 为重叠的标记计算偏移位置
 * 将重叠的标记均匀分布在圆周上，避免互相遮挡
 * @param {number} baseLat - 基准纬度（中心点）
 * @param {number} baseLng - 基准经度（中心点）
 * @param {number} index - 当前标记在组内的索引
 * @param {number} total - 组内标记总数
 * @returns {object} 偏移后的坐标 {lat, lng}
 */
const calculateOffsetPosition = (baseLat, baseLng, index, total) => {
  if (total <= 1) return { lat: baseLat, lng: baseLng }
  
  // 偏移距离（约50米，转换为度数，1度约等于111公里）
  const offsetDistance = 0.0005
  // 角度（均匀分布在圆周上）
  const angle = (2 * Math.PI * index) / total
  
  // 计算偏移量（基于三角函数）
  const offsetLat = offsetDistance * Math.cos(angle)
  const offsetLng = offsetDistance * Math.sin(angle)
  
  return {
    lat: baseLat + offsetLat,
    lng: baseLng + offsetLng
  }
}

/**
 * 缓存用户图标颜色映射（避免重复计算）
 * 每个用户固定使用一种颜色，便于识别
 */
const userColorMap = new Map()
const colors = ['#409EFF', '#67C23A', '#E6A23C', '#F56C6C', '#909399', '#00CED1', '#FF69B4', '#FFA500']

/**
 * 获取用户标记颜色（带缓存）
 * 相同用户始终使用相同颜色，便于管理员识别
 * @param {number} userId - 用户ID
 * @param {number} index - 用户在列表中的索引
 * @returns {string} 颜色值
 */
const getUserColor = (userId, index) => {
  if (!userColorMap.has(userId)) {
    userColorMap.set(userId, colors[index % colors.length])
  }
  return userColorMap.get(userId)
}

/**
 * 更新用户位置标记（批量更新，减少DOM操作）
 * 算法流程：
 * 1. 批量删除已离线用户的标记
 * 2. 检测重叠位置并分组
 * 3. 为重叠位置计算偏移坐标（避免标记遮挡）
 * 4. 更新已有标记或创建新标记
 * 5. 批量添加到图层组
 * @param {Array} newUserLocations - 最新用户位置列表
 */
const updateUserLocationMarkers = (newUserLocations) => {
  // 获取当前所有标记的用户ID和新数据的用户ID
  const currentUserIds = new Set(data.userMarkersMap.keys())
  const newUserIds = new Set(newUserLocations.map(u => u.userId))
  
  // 批量删除已经离线用户的标记
  const toRemove = []
  currentUserIds.forEach(userId => {
    if (!newUserIds.has(userId)) {
      toRemove.push(userId)
    }
  })
  
  // 批量移除标记（从图层组和映射表中删除）
  toRemove.forEach(userId => {
    const marker = data.userMarkersMap.get(userId)
    if (marker) {
      data.userLayerGroup.removeLayer(marker)
      data.userMarkersMap.delete(userId)
      userColorMap.delete(userId)
    }
  })
  
  // 检测重叠位置并分组（距离小于约100米视为重叠）
  const overlapGroups = []
  const processed = new Set()
  
  newUserLocations.forEach((userLoc, i) => {
    if (!userLoc.lat || !userLoc.lng || processed.has(i)) return
    
    const group = [i]
    processed.add(i)
    
    // 查找与该位置重叠的其他用户
    newUserLocations.forEach((otherLoc, j) => {
      if (i === j || !otherLoc.lat || !otherLoc.lng || processed.has(j)) return
      
      const distance = calculateDistance(userLoc.lat, userLoc.lng, otherLoc.lat, otherLoc.lng)
      // 如果距离小于阈值（约100米），认为是重叠
      if (distance < 0.001) {
        group.push(j)
        processed.add(j)
      }
    })
    
    if (group.length > 0) {
      overlapGroups.push(group)
    }
  })
  
  // 创建偏移位置映射（为重叠标记计算偏移坐标）
  const offsetMap = new Map()
  overlapGroups.forEach(group => {
    if (group.length === 1) {
      // 非重叠标记，使用原始位置
      const userLoc = newUserLocations[group[0]]
      offsetMap.set(userLoc.userId, { lat: userLoc.lat, lng: userLoc.lng })
    } else {
      // 计算重叠组的中心点
      let centerLat = 0, centerLng = 0
      group.forEach(idx => {
        centerLat += newUserLocations[idx].lat
        centerLng += newUserLocations[idx].lng
      })
      centerLat /= group.length
      centerLng /= group.length
      
      // 为组内每个用户计算偏移位置（均匀分布在圆周上）
      group.forEach((idx, i) => {
        const userLoc = newUserLocations[idx]
        const offset = calculateOffsetPosition(centerLat, centerLng, i, group.length)
        offsetMap.set(userLoc.userId, offset)
      })
    }
  })
  
  // 批量收集需要创建和更新的标记
  const markersToAdd = []
  
  // 更新或创建标记
  newUserLocations.forEach((userLoc, index) => {
    if (!userLoc.lat || !userLoc.lng) return
    
    const color = getUserColor(userLoc.userId, index)
    const existingMarker = data.userMarkersMap.get(userLoc.userId)
    
    // 获取偏移后的位置（如果没有偏移则使用原始位置）
    const offsetPos = offsetMap.get(userLoc.userId) || { lat: userLoc.lat, lng: userLoc.lng }
    
    if (existingMarker) {
      // 更新已有标记的位置（使用偏移后的位置）
      existingMarker.setLatLng([offsetPos.lat, offsetPos.lng])
      // 更新popup内容（显示真实位置，非偏移位置）
      existingMarker.setPopupContent(`
        <div style="padding: 10px; min-width: 200px;">
          <h4 style="margin: 0 0 10px 0; color: ${color}; font-size: 16px;">用户: ${userLoc.userName || '未知'}</h4>
          <p style="margin: 5px 0;"><strong>真实纬度：</strong>${userLoc.lat?.toFixed(6)}</p>
          <p style="margin: 5px 0;"><strong>真实经度：</strong>${userLoc.lng?.toFixed(6)}</p>
          <p style="margin: 5px 0;"><strong>精度：</strong>${userLoc.accuracy ? userLoc.accuracy.toFixed(2) + '米' : '未知'}</p>
          <p style="margin: 5px 0;"><strong>时间：</strong>${userLoc.time || '未知'}</p>
        </div>
      `)
    } else {
      // 创建新标记（使用偏移后的位置）
      const userIcon = L.divIcon({
        className: 'custom-marker',
        html: `<div style="background-color: ${color}; width: 32px; height: 32px; border-radius: 50%; border: 3px solid white; box-shadow: 0 2px 6px rgba(0,0,0,0.3); display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; font-size: 12px;">${userLoc.userName ? userLoc.userName.charAt(0) : '用'}</div>`,
        iconSize: [32, 32],
        iconAnchor: [16, 16]
      })
      
      const marker = L.marker([offsetPos.lat, offsetPos.lng], { icon: userIcon })
      
      marker.bindPopup(`
        <div style="padding: 10px; min-width: 200px;">
          <h4 style="margin: 0 0 10px 0; color: ${color}; font-size: 16px;">用户: ${userLoc.userName || '未知'}</h4>
          <p style="margin: 5px 0;"><strong>真实纬度：</strong>${userLoc.lat?.toFixed(6)}</p>
          <p style="margin: 5px 0;"><strong>真实经度：</strong>${userLoc.lng?.toFixed(6)}</p>
          <p style="margin: 5px 0;"><strong>精度：</strong>${userLoc.accuracy ? userLoc.accuracy.toFixed(2) + '米' : '未知'}</p>
          <p style="margin: 5px 0;"><strong>时间：</strong>${userLoc.time || '未知'}</p>
        </div>
      `)
      
      // 收集到批量添加列表
      markersToAdd.push(marker)
      // 保存到映射表（用于后续更新）
      data.userMarkersMap.set(userLoc.userId, marker)
    }
  })
  
  // 批量添加新标记到图层组（减少DOM操作次数）
  if (markersToAdd.length > 0) {
    markersToAdd.forEach(marker => {
      data.userLayerGroup.addLayer(marker)
    })
  }
  
  // 根据当前显示模式控制图层组可见性
  updateLayerVisibility()
}

const getMyLocation = () => {
  if (!navigator.geolocation) {
    ElMessage.error('您的浏览器不支持地理定位功能')
    return
  }
  
  data.locating = true
  
  const getAccurateLocation = (callback, errorCallback) => {
    const locations = []
    const maxAttempts = 3
    let attempts = 0
    
    const attemptLocation = () => {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          attempts++
          locations.push(position)
          
          if (attempts >= maxAttempts) {
            // 计算平均值
            const avgLat = locations.reduce((sum, loc) => sum + loc.coords.latitude, 0) / locations.length
            const avgLng = locations.reduce((sum, loc) => sum + loc.coords.longitude, 0) / locations.length
            const avgAccuracy = locations.reduce((sum, loc) => sum + loc.coords.accuracy, 0) / locations.length
            
            // 转换为GCJ02坐标系
            const gcjCoords = wgs84togcj02(avgLng, avgLat)
            
            const result = {
              coords: {
                latitude: gcjCoords.lat,
                longitude: gcjCoords.lng,
                accuracy: avgAccuracy
              }
            }
            
            callback(result)
          } else {
            // 继续尝试
            setTimeout(attemptLocation, 1000)
          }
        },
        (error) => {
          if (attempts >= maxAttempts) {
            errorCallback(error)
          } else {
            attempts++
            setTimeout(attemptLocation, 1000)
          }
        },
        {
          enableHighAccuracy: true,
          timeout: 15000,
          maximumAge: 0
        }
      )
    }
    
    attemptLocation()
  }
  
  getAccurateLocation(
    (position) => {
      data.locating = false
      const { latitude, longitude, accuracy } = position.coords
      
      data.myLocation = {
        lat: latitude,
        lng: longitude,
        accuracy: accuracy,
        time: new Date().toLocaleString()
      }
      
      updateMyLocationMarker(latitude, longitude, accuracy)
      
      ElMessage.success(`定位成功！精度：${accuracy.toFixed(2)}米`)
      
      data.map.setView([latitude, longitude], 15)
    },
    (error) => {
      data.locating = false
      let errorMsg = '定位失败'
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

const updateMyLocationMarker = (lat, lng, accuracy) => {
  // 清除我的位置图层组
  data.myLocationLayerGroup.clearLayers()
  
  const myIcon = L.divIcon({
    className: 'custom-marker',
    html: '<div style="background-color: #67C23A; width: 36px; height: 36px; border-radius: 50%; border: 4px solid white; box-shadow: 0 2px 8px rgba(0,0,0,0.4); display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; font-size: 14px; animation: pulse 2s infinite;">我</div>',
    iconSize: [36, 36],
    iconAnchor: [18, 18]
  })
  
  const marker = L.marker([lat, lng], { icon: myIcon })
  
  const circle = L.circle([lat, lng], {
    radius: accuracy,
    color: '#67C23A',
    fillColor: '#67C23A',
    fillOpacity: 0.15,
    weight: 2
  })
  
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
  
  // 根据当前显示模式控制图层组可见性
  updateLayerVisibility()
}

const toggleAutoUpdate = () => {
  if (data.autoUpdate) {
    if (!navigator.geolocation) {
      ElMessage.error('您的浏览器不支持地理定位功能')
      data.autoUpdate = false
      return
    }
    
    data.watchId = navigator.geolocation.watchPosition(
      (position) => {
        // 转换坐标到GCJ02
        const gcjCoords = wgs84togcj02(position.coords.longitude, position.coords.latitude)
        const { latitude, longitude, accuracy } = {
          latitude: gcjCoords.lat,
          longitude: gcjCoords.lng,
          accuracy: position.coords.accuracy
        }
        
        data.myLocation = {
          lat: latitude,
          lng: longitude,
          accuracy: accuracy,
          time: new Date().toLocaleString()
        }
        
        updateMyLocationMarker(latitude, longitude, accuracy)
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
    if (data.watchId !== null) {
      navigator.geolocation.clearWatch(data.watchId)
      data.watchId = null
    }
    ElMessage.info('已停止实时位置更新')
  }
}

const loadStations = () => {
  // 合肥市车辆管理处位置
  data.stations = [
    { id: 1, name: '蜀山区车辆管理处', address: '合肥市蜀山区长江西路', lng: 117.260, lat: 31.851, phone: '0551-65123456' },
    { id: 2, name: '包河区车辆管理处', address: '合肥市包河区芜湖路', lng: 117.295, lat: 31.798, phone: '0551-63456789' },
    { id: 3, name: '庐阳区车辆管理处', address: '合肥市庐阳区阜阳北路', lng: 117.285, lat: 31.878, phone: '0551-65678901' },
    { id: 4, name: '瑶海区车辆管理处', address: '合肥市瑶海区长江东路', lng: 117.330, lat: 31.868, phone: '0551-62345678' },
    { id: 5, name: '经开区车辆管理处', address: '合肥市经济技术开发区繁华大道', lng: 117.205, lat: 31.745, phone: '0551-63890123' }
  ]
  
  // 清除管理处图层组
  data.stationLayerGroup.clearLayers()
  
  const redIcon = L.divIcon({
    className: 'custom-marker',
    html: '<div style="background-color: #f56c6c; width: 30px; height: 30px; border-radius: 50%; border: 3px solid white; box-shadow: 0 2px 5px rgba(0,0,0,0.3); display: flex; align-items: center; justify-content: center; color: white; font-weight: bold;">处</div>',
    iconSize: [30, 30],
    iconAnchor: [15, 15]
  })
  
  data.stations.forEach(station => {
    const marker = L.marker([station.lat, station.lng], { icon: redIcon })
    
    marker.bindPopup(`
      <div style="padding: 10px; min-width: 200px;">
        <h4 style="margin: 0 0 10px 0; color: #409EFF; font-size: 16px;">${station.name}</h4>
        <p style="margin: 5px 0;"><strong>地址：</strong>${station.address}</p>
        <p style="margin: 5px 0;"><strong>电话：</strong>${station.phone}</p>
      </div>
    `)
    
    // 添加到图层组
    data.stationLayerGroup.addLayer(marker)
  })
  
  // 根据当前显示模式控制图层组可见性
  updateLayerVisibility()
}

// 更新图层可见性
const updateLayerVisibility = () => {
  if (!data.map) return
  
  // 控制管理处图层组
  if (data.mapType === 'all' || data.mapType === 'stations') {
    if (!data.map.hasLayer(data.stationLayerGroup)) {
      data.map.addLayer(data.stationLayerGroup)
    }
  } else {
    if (data.map.hasLayer(data.stationLayerGroup)) {
      data.map.removeLayer(data.stationLayerGroup)
    }
  }
  
  // 控制用户位置图层组
  if (data.mapType === 'all' || data.mapType === 'users') {
    if (!data.map.hasLayer(data.userLayerGroup)) {
      data.map.addLayer(data.userLayerGroup)
    }
  } else {
    if (data.map.hasLayer(data.userLayerGroup)) {
      data.map.removeLayer(data.userLayerGroup)
    }
  }
  
  // 控制我的位置图层组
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

const switchMapType = () => {
  updateLayerVisibility()
}

const refreshData = () => {
  // 重新加载
  loadStations()
  loadUserLocations()
  
  ElMessage.success('数据已刷新')
}

onMounted(() => {
  initMap()
})

onBeforeUnmount(() => {
  if (data.watchId !== null) {
    navigator.geolocation.clearWatch(data.watchId)
  }
  if (data.refreshTimer) {
    clearInterval(data.refreshTimer)
  }
  if (data.map) {
    data.map.remove()
  }
})
</script>

<style scoped>
.car-location-container {
  padding: 0;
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
