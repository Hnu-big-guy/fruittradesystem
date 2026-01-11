import { regionData, codeToText } from 'element-china-area-data'

export { regionData, codeToText }

// 将选择的地区代码数组转换为字符串
export const formatRegionFromCodes = (codes: string[]): string => {
  if (!codes || codes.length === 0) return ''
  
  const labels = codes.map(code => codeToText[code] || '')
  return labels.join(' ')
}

// 将地区字符串解析为代码数组（用于编辑时回显）
export const parseRegionToCodes = (region: string): string[] => {
  if (!region) return []
  
  const parts = region.split(' ')
  const result: string[] = []
  
  if (parts.length >= 1) {
    // 在 regionData 中查找匹配的代码
    for (const province of regionData) {
      if (province.label === parts[0]) {
        result.push(province.value)
        
        if (parts.length >= 2 && province.children) {
          for (const city of province.children) {
            if (city.label === parts[1]) {
              result.push(city.value)
              
              if (parts.length >= 3 && city.children) {
                for (const district of city.children) {
                  if (district.label === parts[2]) {
                    result.push(district.value)
                    break
                  }
                }
              }
              break
            }
          }
        }
        break
      }
    }
  }
  
  return result
}

// 根据地区名称查找对应的地区代码数组
export const findRegionByNames = (provinceName: string, cityName: string, districtName: string): string[] => {
  try {
    // 查找省份
    const province = regionData.find(item => item.label === provinceName)
    if (!province) {
      console.warn(`未找到省份: ${provinceName}`)
      return []
    }
    
    // 查找城市
    const city = province.children?.find(item => item.label === cityName)
    if (!city) {
      console.warn(`未找到城市: ${cityName} 在省份 ${provinceName}`)
      return [province.value]
    }
    
    // 查找区县
    const district = city.children?.find(item => item.label === districtName)
    if (!district) {
      console.warn(`未找到区县: ${districtName} 在城市 ${cityName}`)
      return [province.value, city.value]
    }
    
    return [province.value, city.value, district.value]
  } catch (error) {
    console.error('查找地区代码失败:', error)
    return []
  }
}