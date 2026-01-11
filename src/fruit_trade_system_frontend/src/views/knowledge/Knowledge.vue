<template>
  <div class="knowledge-page">
    <!-- 顶部横幅 -->
    <div class="page-banner">
      <div class="banner-content">
        <div class="banner-text">
          <h1 class="banner-title">
            <span class="title-icon">🍎</span>
            每日水果冷知识
          </h1>
          <p class="banner-desc">探索水果世界的奇妙秘密，每天学习一个有趣的冷知识</p>
        </div>
        <div class="banner-stats">
          <div class="stat-item">
            <span class="stat-number">{{ knowledgeList.length }}</span>
            <span class="stat-label">知识条目</span>
          </div>
          <div class="stat-item">
            <span class="stat-number">{{ categoryCount }}</span>
            <span class="stat-label">知识分类</span>
          </div>
          <div class="stat-item">
            <span class="stat-number">{{ totalLikes }}</span>
            <span class="stat-label">总点赞数</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 主内容区 -->
    <div class="main-container">
      <!-- 左侧内容区 -->
      <div class="left-column">
        <!-- 今日主推知识卡片 -->
        <div class="featured-card" :style="{ borderTopColor: safeCurrentColor.main }">
          <div class="card-header">
            <div class="date-display">
              <div class="date-day">{{ currentDay }}</div>
              <div class="date-week">{{ currentWeek }}</div>
              <div class="date-month-year">{{ currentMonthYear }}</div>
            </div>
            <div class="header-info">
              <div class="category-tags">
                <el-tag 
                  :style="{ 
                    background: safeCurrentColor.light, 
                    color: safeCurrentColor.main, 
                    borderColor: safeCurrentColor.main 
                  }"
                >
                  {{ currentKnowledge.category }}
                </el-tag>
                <el-tag v-if="currentKnowledge.season" type="info">
                  📅 {{ getSeasonMonth(currentKnowledge.season) }}
                </el-tag>
              </div>
              <h2 class="knowledge-title">{{ currentKnowledge.title }}</h2>
              <div class="meta-info">
                <span class="meta-item">
                  <el-icon><View /></el-icon>
                  热度: {{ getHeatLevel(currentKnowledge.likes) }}
                </span>
              </div>
            </div>
          </div>

          <div class="card-body">
            <div class="content-section">
              <div class="section-header">
                <el-icon><Reading /></el-icon>
                <span class="section-title">知识要点</span>
              </div>
              <p class="knowledge-content">{{ currentKnowledge.content }}</p>
            </div>

            <!-- 详细信息 -->
            <div class="details-grid">
              <div class="detail-card" v-if="currentKnowledge.nutrition">
                <div class="detail-header" :style="{ background: safeCurrentColor.light }">
                  <span class="detail-icon">🥗</span>
                  <span class="detail-title">营养分析</span>
                </div>
                <div class="detail-content">
                  {{ currentKnowledge.nutrition }}
                </div>
              </div>

              <div class="detail-card" v-if="currentKnowledge.season">
                <div class="detail-header" :style="{ background: safeCurrentColor.light }">
                  <span class="detail-icon">📅</span>
                  <span class="detail-title">时令季节</span>
                </div>
                <div class="detail-content">
                  <div class="season-info">
                    <span class="season-period">{{ currentKnowledge.season }}</span>
                    <el-progress 
                      :percentage="getSeasonProgress(currentKnowledge.season)" 
                      :stroke-width="6"
                      :color="safeCurrentColor.main"
                      :show-text="false"
                    />
                    <span class="season-tip">{{ getSeasonTip(currentKnowledge.season) }}</span>
                  </div>
                </div>
              </div>

              <div class="detail-card" v-if="currentKnowledge.origin">
                <div class="detail-header" :style="{ background: safeCurrentColor.light }">
                  <span class="detail-icon">🌍</span>
                  <span class="detail-title">地理起源</span>
                </div>
                <div class="detail-content">
                  <div class="origin-info">
                    <span class="origin-place">{{ currentKnowledge.origin }}</span>
                    <div class="origin-map" @click="showMapModal = true">🗺️ 查看分布地图</div>
                  </div>
                </div>
              </div>
            </div>

            <!-- 扩展知识 -->
            <div class="expansion-section" v-if="relatedKnowledge.length > 0">
              <div class="section-header">
                <el-icon><Connection /></el-icon>
                <span class="section-title">相关扩展</span>
              </div>
              <div class="expansion-content">
                <div class="expansion-list">
                  <div
                    v-for="(item, index) in relatedKnowledge"
                    :key="item.id"
                    class="expansion-item"
                    @click="selectKnowledge(item)"
                  >
                    <div class="expansion-category" :style="{ background: getCategoryColor(item.category).main }">
                      {{ item.category }}
                    </div>
                    <h4>{{ item.title }}</h4>
                    <p>{{ item.content.substring(0, 60) }}...</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <div class="card-footer">
            <div class="footer-left">
              <span class="source-info">
                <el-icon><Document /></el-icon>
                来源: {{ currentKnowledge.source }}
              </span>
              <span class="publish-date">
                <el-icon><Calendar /></el-icon>
                最后更新: {{ lastUpdated }}
              </span>
            </div>
            <div class="footer-right">
              <div class="action-buttons">
                <el-button 
                  :type="isLiked ? 'danger' : 'default'" 
                  :plain="!isLiked"
                  @click="handleLike"
                  class="action-btn"
                >
                  <el-icon><Star /></el-icon>
                  {{ isLiked ? '已赞' : '点赞' }}
                  <span class="like-count">{{ currentKnowledge.likes }}</span>
                </el-button>
                <el-button @click="handleShare" class="action-btn">
                  <el-icon><Share /></el-icon>
                  分享
                </el-button>
              </div>
            </div>
          </div>
        </div>

      </div>

      <!-- 右侧边栏 -->
      <div class="right-column">
        <!-- 分类筛选 -->
        <div class="category-filter">
          <h3 class="sidebar-title">
            <el-icon><Filter /></el-icon>
            知识分类
          </h3>
          <div class="filter-tags">
            <el-tag
              v-for="(color, category) in categoryColors"
              :key="category"
              :style="{ 
                background: activeCategory === category ? color.main : color.light,
                color: activeCategory === category ? '#fff' : color.main,
                borderColor: color.main,
                cursor: 'pointer'
              }"
              @click="toggleCategory(category)"
              class="category-tag"
            >
              {{ category }}
              <span class="tag-count">({{ getCategoryCount(category) }})</span>
            </el-tag>
          </div>
        </div>

        <!-- 热门知识 -->
        <div class="popular-section">
          <h3 class="sidebar-title">
            <el-icon><Fire /></el-icon>
            热门知识
          </h3>
          <div class="popular-list">
            <div
              v-for="(item, index) in popularKnowledge"
              :key="item.id"
              class="popular-item"
              :class="{ 'top-item': index < 3 }"
              @click="selectKnowledge(item)"
            >
              <div class="rank-badge" :style="{ background: getCategoryColor(item.category).main }">
                {{ index + 1 }}
              </div>
              <div class="item-content">
                <div class="item-header">
                  <el-tag size="small" :style="{ 
                    background: getCategoryColor(item.category).light,
                    color: getCategoryColor(item.category).main,
                    borderColor: getCategoryColor(item.category).main
                  }">
                    {{ item.category }}
                  </el-tag>
                  <span class="item-likes">
                    <el-icon><Star /></el-icon>
                    {{ item.likes }}
                  </span>
                </div>
                <h4 class="item-title">{{ item.title }}</h4>
                <p class="item-excerpt">{{ item.content.substring(0, 45) }}...</p>
              </div>
            </div>
          </div>
        </div>

        <!-- 快速导航 -->
        <div class="quick-nav">
          <h3 class="sidebar-title">
            <el-icon><Menu /></el-icon>
            快速操作
          </h3>
          <div class="nav-buttons">
            <el-button 
              type="primary" 
              @click="refreshKnowledge" 
              :loading="refreshing"
              class="nav-btn"
            >
              <el-icon><Refresh /></el-icon>
              随机冷知识
            </el-button>
            <el-button @click="scrollToTop" class="nav-btn" style="margin-left: 0;">
              <el-icon><Top /></el-icon>
              回到顶部
            </el-button>
            <el-button @click="exportKnowledge" class="nav-btn" style="margin-left: 0;">
              <el-icon><Download /></el-icon>
              导出为笔记
            </el-button>
          </div>
        </div>

      </div>
    </div>

    <!-- 地图模态框 -->
    <el-dialog 
      v-model="showMapModal" 
      title="水果知识起源分布地图" 
      width="90%"
      top="5vh"
      class="map-dialog"
    >
      <div class="fullscreen-map" ref="fullMapContainer" style="width: 100%; height: 60vh;"></div>
      <template #footer>
        <div class="dialog-footer">
          <el-button @click="showMapModal = false">关闭</el-button>
          <el-button type="primary" @click="exportFullMap">
            导出地图
          </el-button>
        </div>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
  import { ref, computed, onMounted, onUnmounted, nextTick, watch } from 'vue'
  import * as echarts from 'echarts'
  import { ElMessage } from 'element-plus'
  import type { Knowledge, ColorScheme } from '@/types/fruit-knowledge'
  import { 
    Refresh, Star, Share, Timer, View, Reading, Connection, Document, 
    Calendar, Filter, Menu, Top, Download
  } from '@element-plus/icons-vue'
  
  // 导入数据和颜色配置
  import { categoryColors, knowledgeList as knowledgeData } from '@/types/fruit-knowledge'
  
  // 响应式数据
  const knowledgeList = ref<Knowledge[]>(knowledgeData)
  const currentKnowledge = ref<Knowledge>(knowledgeData[0]!)
  const isLiked = ref(false)
  const refreshing = ref(false)
  const activeCategory = ref<string>('')
  const showMapModal = ref(false)
  
  // 地图相关
  const fullMapContainer = ref<HTMLElement | null>(null)
  let fullChartInstance: echarts.ECharts | null = null
  
  // 默认颜色方案
  const defaultColorScheme: ColorScheme = {
    main: '#52b788',
    light: '#e9f5ef'
  }
  
  // 安全的颜色获取函数
  const getCategoryColor = (category: string): ColorScheme => {
    return categoryColors[category] || defaultColorScheme
  }
  
  // 安全的当前颜色计算属性
  const safeCurrentColor = computed(() => {
    return getCategoryColor(currentKnowledge.value.category)
  })
  
  // 计算属性
  const totalLikes = computed(() => 
    knowledgeList.value.reduce((sum, item) => sum + item.likes, 0)
  )
  
  const categoryCount = computed(() => {
    const categories = new Set(knowledgeList.value.map(k => k.category))
    return categories.size
  })
  
  const currentDay = computed(() => new Date().getDate())
  
  const currentWeek = computed(() => {
    const weeks = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
    return weeks[new Date().getDay()]
  })
  
  const currentMonthYear = computed(() => {
    const date = new Date()
    return `${date.getMonth() + 1}月 ${date.getFullYear()}年`
  })
  
  const lastUpdated = computed(() => {
    const date = new Date()
    return `${date.getMonth() + 1}月${date.getDate()}日 ${date.getHours()}:${date.getMinutes().toString().padStart(2, '0')}`
  })
  
  const readingTime = computed(() => 
    Math.max(1, Math.floor(currentKnowledge.value.content.length / 200))
  )
  
  const popularKnowledge = computed(() => 
    [...knowledgeList.value]
      .sort((a, b) => b.likes - a.likes)
      .slice(0, 3)
  )
  
  const relatedKnowledge = computed(() => 
    knowledgeList.value
      .filter(k => 
        k.category === currentKnowledge.value.category && 
        k.id !== currentKnowledge.value.id
      )
      .slice(0, 3)
  )
  
  // 国家/地区名称映射 - 使用联合类型
  interface CountryMapping {
    [key: string]: string | string[]
  }
  
  const countryMapping: CountryMapping = {
    // 单个国家
    '中国': 'China',
    '中国南方': 'China',
    '中国西南': 'China',
    '岭南': 'China',
    '马来西亚': 'Malaysia',
    '印度': 'India',
    '伊朗': 'Iran',
    '日本': 'Japan',
    '日本北海道': 'Japan',
    '印尼': 'Indonesia',
    '墨西哥': 'Mexico',
    '美国': 'United States',
    '加拿大': 'Canada',
    '巴西': 'Brazil',
    '澳大利亚': 'Australia',
    '土耳其': 'Turkey',
    
    // 地区映射到多个国家
    '欧洲': [
      'United Kingdom', 'Germany', 'France', 'Italy', 'Spain', 
      'Netherlands', 'Belgium', 'Switzerland', 'Austria', 'Sweden',
      'Norway', 'Denmark', 'Finland', 'Portugal', 'Greece'
    ],
    
    '东南亚': [
      'Thailand', 'Vietnam', 'Malaysia', 'Singapore', 'Philippines',
      'Indonesia', 'Myanmar', 'Cambodia', 'Laos'
    ],
    
    '南美洲': [
      'Brazil', 'Argentina', 'Chile', 'Peru', 'Colombia','Suriname',
      'Venezuela', 'Ecuador', 'Bolivia', 'Paraguay', 'Uruguay','Guyana'
    ],
    
    '非洲': [
      'South Africa', 'Nigeria', 'Egypt', 'Kenya', 'Ethiopia',
      'Ghana', 'Tanzania', 'Morocco', 'Algeria'
    ],
    
    '地中海地区': [
      'Italy', 'Spain', 'Greece', 'Turkey', 'France',
      'Israel', 'Egypt', 'Cyprus', 'Malta'
    ],
    
    '太平洋岛屿': [
      'Australia', 'New Zealand', 'Fiji', 'Papua New Guinea',
      'Solomon Islands', 'Vanuatu', 'Samoa'
    ],
    
    '北美洲': ['United States', 'Canada', 'Mexico'],
    '中东': ['Saudi Arabia', 'Iran', 'Iraq', 'Turkey', 'Israel'],
    '东亚': ['China', 'Japan', 'South Korea', 'North Korea'],
    '中亚地区': ['Kazakhstan', 'Uzbekistan', 'Turkmenistan'],
    '欧洲和西亚': ['Turkey', 'Greece', 'Bulgaria', 'Romania'],
    '北半球温带地区': ['United States', 'Canada', 'China', 'Japan', 'Germany'],
    '南美安第斯山脉': ['Chile', 'Argentina', 'Peru', 'Bolivia'],
    '马来半岛': ['Malaysia', 'Singapore', 'Thailand'],
    '中美洲': ['Mexico', 'Guatemala', 'Honduras', 'Costa Rica']
  }
  
  // 辅助函数：获取地区对应的国家列表
  const getCountriesForOrigin = (origin: string): string[] => {
    const mapping = countryMapping[origin]
    if (!mapping) return [origin]
    
    if (Array.isArray(mapping)) {
      return mapping
    }
    return [mapping]
  }
  
  // 当前知识起源的地图数据
  const currentOriginMapData = computed(() => {
    const currentOrigin = currentKnowledge.value.origin
    if (!currentOrigin) return {}
    
    const stats: Record<string, { 
      count: number, 
      knowledge: Knowledge[],
      categories: Set<string>,
      isCurrent: boolean
    }> = {}
    
    // 获取当前起源对应的所有国家
    const currentOriginCountries = getCountriesForOrigin(currentOrigin)
    
    // 找出所有与这些国家相关的知识
    knowledgeList.value.forEach(knowledge => {
      if (!knowledge.origin) return
      
      const kOrigin = knowledge.origin.trim()
      const kCountries = getCountriesForOrigin(kOrigin)
      
      // 找到交集
      const intersectingCountries = currentOriginCountries.filter(country => 
        kCountries.includes(country)
      )
      
      // 统计每个国家
      intersectingCountries.forEach(country => {
        if (!stats[country]) {
          stats[country] = {
            count: 0,
            knowledge: [],
            categories: new Set(),
            isCurrent: true
          }
        }
        
        stats[country].count++
        stats[country].knowledge.push(knowledge)
        stats[country].categories.add(knowledge.category)
      })
    })
    
    return stats
  })
  
  // 根据起源获取地图中心坐标
  const getMapCenter = (origin: string, isFullScreen: boolean): [number, number] => {
    const centerMap: Record<string, [number, number]> = {
      '欧洲': [10, 50],
      '东南亚': [100, 15],
      '南美洲': [-60, -15],
      '非洲': [20, 0],
      '地中海地区': [15, 35],
      '太平洋岛屿': [160, -20],
      '北美洲': [-100, 40],
      '中东': [45, 25],
      '东亚': [110, 35],
      '中国': [105, 35],
      '中国南方': [110, 25],
      '中国西南': [100, 30],
      '日本': [135, 35],
      '印度': [80, 20],
      '澳大利亚': [135, -25],
      '美国': [-100, 40],
      '加拿大': [-100, 60],
      '巴西': [-55, -15],
    }
    
    return centerMap[origin] || (isFullScreen ? [20, 0] : [100, 30])
  }
  
  // 创建空地图选项
  const createEmptyMapOption = (isFullScreen = false) => {
    return {
      backgroundColor: '#f8fafc',
      title: {
        text: '当前知识无起源信息',
        subtext: '请选择有起源信息的知识',
        left: 'center',
        top: 10,
        textStyle: {
          fontSize: 16,
          color: '#999'
        }
      },
      geo: {
        map: 'world',
        roam: true,
        zoom: isFullScreen ? 1.5 : 1.2,
        center: isFullScreen ? [20, 0] : [100, 30],
        itemStyle: {
          areaColor: '#f5f5f5',
          borderColor: '#ddd',
          borderWidth: 0.5
        }
      },
      series: [
        {
          type: 'map',
          map: 'world',
          geoIndex: 0,
          data: [],
          itemStyle: {
            areaColor: '#f5f5f5'
          }
        }
      ]
    }
  }
  
  // 创建地图选项
  // 创建地图选项
const createMapOption = (isFullScreen = false) => {
  const currentOrigin = currentKnowledge.value.origin
  
  if (!currentOrigin) {
    return createEmptyMapOption(isFullScreen)
  }
  
  // 获取当前起源对应的所有国家
  const currentOriginCountries = getCountriesForOrigin(currentOrigin)
  
  // 准备所有国家的数据
  const allCountries: Record<string, { 
    value: number, 
    isCurrent: boolean,
    originName: string,
    knowledgeList: Knowledge[]
  }> = {}
  
  // 初始化所有国家（灰色）
  currentOriginCountries.forEach(country => {
    allCountries[country] = {
      value: 0,
      isCurrent: true, // 标记为当前起源国家
      originName: currentOrigin,
      knowledgeList: []
    }
  })
  
  // 填充有相关知识的国家数据
  const stats = currentOriginMapData.value
  Object.keys(stats).forEach(country => {
    if (allCountries[country]) {
      allCountries[country] = {
        value: stats[country]!.count,
        isCurrent: true,
        originName: currentOrigin,
        knowledgeList: stats[country]!.knowledge
      }
    }
  })
  
  // 转换为地图数据格式
  const mapData = Object.entries(allCountries).map(([country, data]) => ({
    name: country,
    value: data.value,
    isCurrent: data.isCurrent,
    originName: data.originName,
    knowledgeList: data.knowledgeList
  }))
  
  // 获取最大最小值（用于颜色渐变）
  const values = mapData.map(item => item.value)
  const maxValue = values.length > 0 ? Math.max(...values) : 1
  const minValue = 0
  
  return {
    backgroundColor: '#f8fafc',
    title: {
      text: `当前知识：${currentKnowledge.value.title}`,
      subtext: `起源地区：${currentOrigin}`,
      left: 'center',
      top: 10,
      textStyle: {
        fontSize: 16,
        color: '#333'
      },
      subtextStyle: {
        fontSize: 12,
        color: '#666'
      }
    },
    tooltip: {
      trigger: 'item',
      formatter: function(params: any) {
        if (params.data) {
          const countryName = params.name
          const origin = params.data.originName
          const knowledgeList = params.data.knowledgeList || []
          const isCurrent = params.data.isCurrent
          
          let knowledgeTitles = ''
          if (knowledgeList.length > 0) {
            const titles = knowledgeList
              .slice(0, 5)
              .map((k: any) => {
                const isCurrentKnowledge = k.id === currentKnowledge.value.id
                return `• ${k.title} ${isCurrentKnowledge ? '⭐️' : ''}`
              })
              .join('<br>')
            
            knowledgeTitles = titles
            
            if (knowledgeList.length > 5) {
              knowledgeTitles += `<br>... 等 ${knowledgeList.length} 条知识`
            }
          } else {
            knowledgeTitles = '该地区暂无相关水果知识'
          }
          
          return `
            <div style="font-weight: bold; margin-bottom: 5px; color: #333;">
              ${countryName}
            </div>
            <div style="color: #666; margin-bottom: 5px;">
              所属地区: <b>${origin}</b>
            </div>
            ${isCurrent ? '<div style="color: #ff6b6b; margin-bottom: 5px;">📍 <b>当前知识起源地区</b></div>' : ''}
            <div style="color: #666; margin-bottom: 8px;">
              相关水果知识: <b style="color: #52b788;">${params.data.value || 0}</b> 条
            </div>
            <div style="max-height: 150px; overflow-y: auto; font-size: 12px; color: #555; margin-top: 8px;">
              ${knowledgeTitles}
            </div>
          `
        }
        return params.name || '未知地区'
      }
    },
    visualMap: {
      min: minValue,
      max: maxValue,
      left: isFullScreen ? '5%' : '3%',
      top: isFullScreen ? '15%' : '20%',
      text: ['多', '少'],
      textStyle: {
        color: '#666'
      },
      calculable: true,
      inRange: {
        color: ['#e8f5e9', '#66bb6a', '#2e7d32'] // 绿色渐变
      },
      // 添加类别，区分当前知识地区和其他地区
      pieces: [
        { min: 0.1, max: 100, color: '#52b788' }, // 当前知识地区有数据的
        { value: 0, color: '#e9ecef' } // 当前知识地区无数据的（浅灰色）
      ]
    },
    geo: {
      map: 'world',
      roam: true,
      zoom: isFullScreen ? 1.5 : 1.2,
      center: getMapCenter(currentOrigin, isFullScreen),
      label: {
        show: false
      },
      emphasis: {
        label: {
          show: true,
          color: '#333'
        },
        itemStyle: {
          areaColor: '#ffeb3b' // 悬停高亮颜色
        }
      },
      itemStyle: {
        areaColor: '#f5f5f5', // 默认灰色
        borderColor: '#ddd',
        borderWidth: 0.5
      }
    },
    series: [
      {
        name: '当前知识起源',
        type: 'map',
        map: 'world',
        geoIndex: 0,
        data: mapData,
        emphasis: {
          itemStyle: {
            areaColor: '#ffeb3b' // 悬停高亮
          }
        },
        itemStyle: {
          // 根据数据决定颜色
          areaColor: (params: any) => {
            if (!params.data) return '#f5f5f5' // 无数据：灰色
            
            const isCurrent = params.data.isCurrent
            const hasData = params.data.value > 0
            
            if (isCurrent && hasData) {
              // 当前知识地区且有数据：绿色
              return '#52b788'
            } else if (isCurrent && !hasData) {
              // 当前知识地区但无数据：浅绿色
              return '#e9f5ef'
            } else {
              // 非当前知识地区：浅灰色
              return '#f5f5f5'
            }
          }
        }
      } as any
    ]
  }
}
  
  // 初始化世界地图
  const initWorldMap = async (container: HTMLElement, isFullScreen = false) => {
    if (!container) return null
    
    await loadWorldMapData()
    
    const instance = echarts.init(container)
    const option = createMapOption(isFullScreen)
    instance.setOption(option)
    
    // 点击事件
    instance.on('click', (params: any) => {
      if (params.data) {
        const countryName = params.name
        const knowledgeList = params.data.knowledgeList || []
        
        if (knowledgeList.length > 0) {
          // 如果有当前知识在该国家，选择另一个
          const currentKnowledgeInCountry = knowledgeList.find(
            (k: any) => k.id === currentKnowledge.value.id
          )
          
          if (currentKnowledgeInCountry && knowledgeList.length > 1) {
            const otherKnowledge = knowledgeList.find(
              (k: any) => k.id !== currentKnowledge.value.id
            )
            if (otherKnowledge) {
              selectKnowledge(otherKnowledge)
              ElMessage.info(`选择了来自 ${countryName} 的其他知识`)
            }
          } else {
            // 否则选择第一个
            selectKnowledge(knowledgeList[0])
            ElMessage.info(`选择了来自 ${countryName} 的知识`)
          }
        }
      }
    })
    
    return instance
  }
  
  // 加载世界地图数据
  const loadWorldMapData = async () => {
    try {
      const worldJson = await import('@/assets/data/world.json')
      echarts.registerMap('world', worldJson as any)
      return true
    } catch (error) {
      console.error('加载世界地图数据失败:', error)
      return false
    }
  }
  
  // 方法
  const getCategoryCount = (category: string) => 
    knowledgeList.value.filter(k => k.category === category).length
  
  const getHeatLevel = (likes: number): string => {
    if (likes > 200) return '🔥 火爆'
    if (likes > 100) return '⭐️ 热门'
    return '📖 一般'
  }
  
  const getSeasonMonth = (season: string): string => {
    if (!season) return ''
    const startMonth = season.split('-')[0]
    return `${startMonth}月当季`
  }
  
  const getSeasonProgress = (season: string): number => {
    if (!season) return 0
    const [startStr, endStr] = season.split('-')
    const start = parseInt(startStr!)
    const end = parseInt(endStr!)
    const currentMonth = new Date().getMonth() + 1
    
    if (currentMonth >= start && currentMonth <= end) return 100
    if (currentMonth < start) {
      const monthsUntil = start - currentMonth
      return Math.max(10, 100 - (monthsUntil * 30))
    }
    // 当前季节已过
    return Math.max(10, 100 - ((currentMonth - end) * 30))
  }
  
  const getSeasonTip = (season: string): string => {
    if (!season) return ''
    const [startStr] = season.split('-')
    const start = parseInt(startStr!)
    const currentMonth = new Date().getMonth() + 1
    
    if (currentMonth < start) {
      const monthsUntil = start - currentMonth
      return `距离${start}月上市还有${monthsUntil}个月`
    }
    if (currentMonth > parseInt(season.split('-')[1] || start.toString())) {
      return '当前季节已过，期待明年'
    }
    return '正是最佳品尝季节'
  }
  
  const refreshKnowledge = () => {
    refreshing.value = true
    setTimeout(() => {
      const randomIndex = Math.floor(Math.random() * knowledgeList.value.length)
      currentKnowledge.value = knowledgeList.value[randomIndex]!
      isLiked.value = false
      refreshing.value = false
    }, 500)
  }
  
  const selectKnowledge = (knowledge: Knowledge) => {
    currentKnowledge.value = knowledge
    isLiked.value = false
    window.scrollTo({ top: 0, behavior: 'smooth' })
  }
  
  const toggleCategory = (category: string) => {
    activeCategory.value = activeCategory.value === category ? '' : category
    if (activeCategory.value) {
      const filtered = knowledgeList.value.filter(k => k.category === category)
      if (filtered.length > 0) {
        currentKnowledge.value = filtered[0]!
      }
    }
  }
  
  const handleLike = () => {
    if (!isLiked.value) {
      const updatedKnowledge = {
        ...currentKnowledge.value,
        likes: currentKnowledge.value.likes + 1
      }
      currentKnowledge.value = updatedKnowledge
      
      const index = knowledgeList.value.findIndex(k => k.id === currentKnowledge.value.id)
      if (index !== -1) {
        knowledgeList.value[index] = updatedKnowledge
      }
      
      isLiked.value = true
      ElMessage.success('感谢你的喜欢！')
    }
  }
  
  const handleShare = () => {
    const text = `【${currentKnowledge.value.title}】\n${currentKnowledge.value.content}\n\n——来自水果冷知识`
    navigator.clipboard.writeText(text).then(() => {
      ElMessage.success('已复制到剪贴板！')
    }).catch(() => {
      ElMessage.warning('复制失败')
    })
  }
  
  const exportKnowledge = () => {
    const content = `# ${currentKnowledge.value.title}\n\n${currentKnowledge.value.content}\n\n## 详细信息\n- 分类: ${currentKnowledge.value.category}\n- 营养: ${currentKnowledge.value.nutrition || '无'}\n- 季节: ${currentKnowledge.value.season || '无'}\n- 产地: ${currentKnowledge.value.origin || '无'}\n- 来源: ${currentKnowledge.value.source}\n\n---\n导出时间: ${new Date().toLocaleString()}`
    const blob = new Blob([content], { type: 'text/markdown' })
    const url = URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = url
    a.download = `水果知识-${currentKnowledge.value.title}.md`
    a.click()
    URL.revokeObjectURL(url)
  }
  
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' })
  }
  
  const exportFullMap = () => {
    if (fullChartInstance) {
      const imgData = fullChartInstance.getDataURL({
        type: 'png',
        pixelRatio: 2,
        backgroundColor: '#fff'
      })
      
      const link = document.createElement('a')
      link.href = imgData
      link.download = `水果知识分布地图_全屏_${new Date().toISOString().slice(0, 10)}.png`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      
      ElMessage.success('全屏地图已导出为图片')
    }
  }
  
  const handleResize = () => {
    if (fullChartInstance) {
      fullChartInstance.resize()
    }
  }
  
  // 生命周期
  onMounted(() => {
    const today = new Date().getDate()
    const index = today % knowledgeList.value.length
    currentKnowledge.value = knowledgeList.value[index]!
    
    // 监听窗口大小变化
    window.addEventListener('resize', handleResize)
  })
  
  onUnmounted(() => {
    if (fullChartInstance) {
      fullChartInstance.dispose()
      fullChartInstance = null
    }
    window.removeEventListener('resize', handleResize)
  })
  
  // 监听模态框显示
  watch(showMapModal, (newVal) => {
    if (newVal) {
      nextTick(() => {
        if (fullMapContainer.value) {
          // 销毁旧的地图实例
          if (fullChartInstance) {
            fullChartInstance.dispose()
            fullChartInstance = null
          }
          
          // 创建新的地图实例
          initWorldMap(fullMapContainer.value, true).then(instance => {
            fullChartInstance = instance
          })
        }
      })
    } else {
      if (fullChartInstance) {
        fullChartInstance.dispose()
        fullChartInstance = null
      }
    }
  })
  
  // 监听当前知识变化，更新地图
  watch(currentKnowledge, () => {
    if (showMapModal.value && fullChartInstance && fullMapContainer.value) {
      fullChartInstance.dispose()
      initWorldMap(fullMapContainer.value, true).then(instance => {
        fullChartInstance = instance
      })
    }
  }, { deep: true })
  </script>

  <style scoped>
    /* 样式保留，但移除了未使用的部分 */
    .knowledge-page {
      min-height: 100vh;
      background: var(--bg-main);
    }
    
    .page-banner {
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(10px);
      position: sticky;
      top: 0;
      z-index: 1000;
      box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
    }
    
    .banner-content {
      max-width: 1300px;
      margin: 0 auto;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 30px;
    }
    
    .banner-text {
      flex: 1;
      min-width: 300px;
    }
    
    .banner-title {
      font-size: 36px;
      font-weight: 700;
      background: linear-gradient( #34AD54, #337eff);
      background-clip: text;
      -webkit-background-clip: text;
      color: transparent;
      -webkit-text-fill-color: transparent;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    
    .title-icon {
      font-size: 44px;
    }
    
    .banner-desc {
      font-size: 16px;
      color: #666;
      margin: 0;
      line-height: 1.6;
    }
    
    .banner-stats {
      display: flex;
      gap: 30px;
    }
    
    .stat-item {
      text-align: center;
      min-width: 100px;
    }
    
    .stat-number {
      display: block;
      font-size: 32px;
      font-weight: 700;
      color: rgb(255, 179, 0);
      line-height: 1;
      margin-bottom: 4px;
    }
    
    .stat-label {
      font-size: 14px;
      color: #333;
    }
    
    /* 主容器 */
    .main-container {
      display: flex;
      gap: 30px;
      padding: 30px;
      max-width: 1300px;
      margin: 0 auto;
    }
    
    .left-column {
      flex: 1;
      min-width: 0;
    }
    
    .right-column {
      width: 350px;
      flex-shrink: 0;
    }
    
    /* 特色卡片 */
    .featured-card {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
      overflow: hidden;
      border-top: 6px solid;
      margin-bottom: 24px;
    }
    
    .card-header {
      display: flex;
      padding: 30px;
      border-bottom: 1px solid #eef0f2;
      background: linear-gradient(to right, #f8fafc, #ffffff);
    }
    
    .date-display {
      min-width: 100px;
      text-align: center;
      margin-right: 30px;
    }
    
    .date-day {
      font-size: 48px;
      font-weight: 800;
      color: #2d3748;
      line-height: 1;
    }
    
    .date-week {
      font-size: 14px;
      color: #718096;
      margin: 4px 0;
    }
    
    .date-month-year {
      font-size: 14px;
      color: #a0aec0;
    }
    
    .header-info {
      flex: 1;
    }
    
    .category-tags {
      display: flex;
      gap: 10px;
      margin-bottom: 15px;
    }
    
    .knowledge-title {
      font-size: 28px;
      font-weight: 700;
      color: #2d3748;
      margin: 0 0 15px 0;
      line-height: 1.4;
    }
    
    .meta-info {
      display: flex;
      gap: 20px;
      font-size: 14px;
      color: #718096;
    }
    
    .meta-item {
      display: flex;
      align-items: center;
      gap: 5px;
    }
    
    /* 卡片主体 */
    .card-body {
      padding: 30px;
    }
    
    .content-section {
      margin-bottom: 30px;
    }
    
    .section-header {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 15px;
    }
    
    .section-title {
      font-size: 18px;
      font-weight: 600;
      color: #2d3748;
    }
    
    .knowledge-content {
      font-size: 16px;
      line-height: 1.8;
      color: #4a5568;
      margin: 0;
    }
    
    /* 详细信息网格 */
    .details-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
      margin: 30px 0;
    }
    
    .detail-card {
      background: #f8fafc;
      border-radius: 12px;
      overflow: hidden;
      border: 1px solid #e2e8f0;
    }
    
    .detail-header {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 15px 20px;
    }
    
    .detail-icon {
      font-size: 20px;
    }
    
    .detail-title {
      font-size: 15px;
      font-weight: 600;
    }
    
    .detail-content {
      padding: 20px;
    }
    
    .season-info, .origin-info {
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    
    .season-period {
      font-size: 14px;
      color: #4a5568;
    }
    
    .season-tip {
      font-size: 12px;
      color: #a0aec0;
      margin-top: 5px;
    }
    
    .origin-place {
      font-size: 14px;
      color: #4a5568;
    }
    
    .origin-map {
      font-size: 12px;
      color: #5e9ed6;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: 5px;
      transition: color 0.3s;
    }
    
    .origin-map:hover {
      color: #2c5282;
      text-decoration: underline;
    }
    
    /* 扩展区域 */
    .expansion-section {
      margin-top: 40px;
      padding-top: 30px;
      border-top: 1px solid #eef0f2;
    }
    
    .expansion-content {
      margin-top: 20px;
    }
    
    .expansion-list {
      display: flex;
      flex-direction: column;
      gap: 16px;
    }
    
    .expansion-item {
      background: #f8fafc;
      border-radius: 10px;
      padding: 16px;
      cursor: pointer;
      transition: all 0.3s ease;
      border-left: 4px solid transparent;
    }
    
    .expansion-item:hover {
      transform: translateX(4px);
      background: #edf2f7;
    }
    
    .expansion-category {
      display: inline-block;
      padding: 4px 12px;
      border-radius: 4px;
      color: white;
      font-size: 12px;
      font-weight: 600;
      margin-bottom: 10px;
    }
    
    .expansion-item h4 {
      margin: 0 0 8px 0;
      font-size: 15px;
      color: #2d3748;
    }
    
    .expansion-item p {
      font-size: 14px;
      color: #718096;
      margin: 0;
      line-height: 1.5;
    }
    
    /* 卡片页脚 */
    .card-footer {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 30px;
      background: #f8fafc;
      border-top: 1px solid #eef0f2;
    }
    
    .footer-left {
      display: flex;
      flex-direction: column;
      gap: 8px;
    }
    
    .source-info, .publish-date {
      display: flex;
      align-items: center;
      gap: 5px;
      font-size: 13px;
      color: #718096;
    }
    
    .action-buttons {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
    }
    
    .action-btn {
      height: 40px;
    }
    
    .like-count {
      margin-left: 5px;
      font-weight: 600;
    }
    
    /* 右侧边栏 */
    .sidebar-title {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 16px;
      font-weight: 600;
      color: #2d3748;
      margin: 0 0 16px 0;
    }
    
    /* 分类筛选 */
    .category-filter {
      background: #fff;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 24px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }
    
    .filter-tags {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }
    
    .category-tag {
      transition: all 0.3s ease;
      cursor: pointer;
    }
    
    .tag-count {
      font-size: 12px;
      margin-left: 4px;
      opacity: 0.8;
    }
    
    /* 热门知识 */
    .popular-section {
      background: #fff;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 24px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }
    
    .popular-list {
      display: flex;
      flex-direction: column;
      gap: 12px;
    }
    
    .popular-item {
      display: flex;
      gap: 12px;
      padding: 15px;
      background: #f8fafc;
      border-radius: 10px;
      cursor: pointer;
      transition: all 0.3s ease;
      border-left: 3px solid transparent;
    }
    
    .popular-item:hover {
      transform: translateX(4px);
      background: #edf2f7;
    }
    
    .rank-badge {
      width: 24px;
      height: 24px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 12px;
      font-weight: 600;
      flex-shrink: 0;
    }
    
    .item-content {
      flex: 1;
    }
    
    .item-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 6px;
    }
    
    .item-likes {
      display: flex;
      align-items: center;
      gap: 4px;
      font-size: 12px;
      color: #718096;
    }
    
    .item-title {
      font-size: 14px;
      font-weight: 600;
      color: #2d3748;
      margin: 0 0 6px 0;
    }
    
    .item-excerpt {
      font-size: 12px;
      color: #718096;
      margin: 0;
      line-height: 1.5;
    }
    
    /* 世界地图区域 */
    .map-section {
      background: #fff;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 24px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }
    
    .map-container {
      width: 100%;
      height: 300px;
      margin-bottom: 16px;
      border-radius: 8px;
      overflow: hidden;
      border: 1px solid #eef0f2;
    }
    
    .map-controls {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
      justify-content: center;
    }
    
    /* 快速导航 */
    .quick-nav {
      background: #fff;
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 24px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }
    
    .nav-buttons {
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    
    .nav-btn {
      width: 100%;
      height: 40px;
    }
    
    /* 地图模态框 */
    .map-dialog :deep(.el-dialog__body) {
      padding: 0 20px;
    }
    
    .fullscreen-map {
      border-radius: 8px;
      overflow: hidden;
      border: 1px solid #eef0f2;
    }
    
    .dialog-footer {
      display: flex;
      justify-content: flex-end;
      gap: 10px;
      padding-top: 20px;
      border-top: 1px solid #eef0f2;
    }
    
    /* 响应式设计 */
    @media (max-width: 1200px) {
      .main-container {
        flex-direction: column;
      }
      
      .right-column {
        width: 100%;
      }
      
      .details-grid {
        grid-template-columns: 1fr;
      }
    }
    
    @media (max-width: 768px) {
      .page-banner {
        padding: 30px 15px;
      }
      
      .banner-title {
        font-size: 28px;
      }
      
      .banner-content {
        flex-direction: column;
        text-align: center;
      }
      
      .main-container {
        padding: 20px 15px;
      }
      
      .card-header {
        flex-direction: column;
        align-items: flex-start;
        gap: 20px;
      }
      
      .date-display {
        display: flex;
        align-items: center;
        gap: 20px;
      }
      
      .date-day {
        font-size: 36px;
      }
      
      .knowledge-title {
        font-size: 24px;
      }
      
      .card-footer {
        flex-direction: column;
        gap: 20px;
        align-items: stretch;
      }
      
      .footer-left {
        text-align: center;
      }
      
      .action-buttons {
        justify-content: center;
      }
      
      .map-container {
        height: 250px;
      }
    }
    </style>