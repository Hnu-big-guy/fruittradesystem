import request from '@/utils/request'

export interface UploadResult {
  success: boolean
  url?: string
  urls?: string[]
  message?: string
}

/**
 * 单张图片上传
 */
export const uploadImage = async (file: File): Promise<UploadResult> => {
  try {
    // 验证文件类型
    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/webp']
    if (!validTypes.includes(file.type)) {
      return {
        success: false,
        message: '请选择 JPG、PNG、GIF 或 WebP 格式的图片'
      }
    }

    // 验证文件大小 (5MB)
    if (file.size > 5 * 1024 * 1024) {
      return {
        success: false,
        message: '图片大小不能超过 5MB'
      }
    }

    // 创建 FormData
    const formData = new FormData()
    formData.append('image', file)

    // 上传图片
    const response = await request.post('/upload', formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })

    if (response) {
      return {
        success: true,
        url: response.data
      }
    } else {
      return {
        success: false,
        message: '上传失败'
      }
    }
  } catch (error) {
    console.error('上传图片失败:', error)
    return {
      success: false,
      message: '上传失败，请重试'
    }
  }
}

/**
 * 多张图片上传
 */
export const uploadMultipleImages = async (files: File[]): Promise<UploadResult> => {
  try {
    const urls: string[] = []
    
    for (const file of files) {
      // 验证文件类型
      const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/webp']
      if (!validTypes.includes(file.type)) {
        return {
          success: false,
          message: `文件 ${file.name} 格式不正确，请选择 JPG、PNG、GIF 或 WebP 格式的图片`
        }
      }

      // 验证文件大小 (5MB)
      if (file.size > 5 * 1024 * 1024) {
        return {
          success: false,
          message: `文件 ${file.name} 大小不能超过 5MB`
        }
      }
    }

    // 上传所有图片
    const uploadPromises = files.map(async (file) => {
      const formData = new FormData()
      formData.append('image', file)
      
      const response = await request.post('/upload', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      })
      
      if (response) {
        return response.data
      } else {
        throw new Error('上传失败')
      }
    })

    const uploadedUrls = await Promise.all(uploadPromises)
    
    return {
      success: true,
      urls: uploadedUrls
    }
  } catch (error: any) {
    console.error('批量上传图片失败:', error)
    return {
      success: false,
      message: error.message || '上传失败，请重试'
    }
  }
}

/**
 * 将图片文件转换为Base64（用于预览）
 */
export const fileToBase64 = (file: File): Promise<string> => {
  return new Promise((resolve, reject) => {
    const reader = new FileReader()
    reader.readAsDataURL(file)
    reader.onload = () => resolve(reader.result as string)
    reader.onerror = (error) => reject(error)
  })
}

/**
 * 验证图片文件
 */
export const validateImageFile = (file: File): { isValid: boolean; message?: string } => {
  // 验证文件类型
  const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/webp']
  if (!validTypes.includes(file.type)) {
    return {
      isValid: false,
      message: '请选择 JPG、PNG、GIF 或 WebP 格式的图片'
    }
  }

  // 验证文件大小 (5MB)
  if (file.size > 5 * 1024 * 1024) {
    return {
      isValid: false,
      message: '图片大小不能超过 5MB'
    }
  }

  return { isValid: true }
}

/**
 * 压缩图片
 */
export const compressImage = (file: File, maxWidth = 1920, maxHeight = 1080, quality = 0.8): Promise<File> => {
  return new Promise((resolve, reject) => {
    const reader = new FileReader()
    reader.readAsDataURL(file)
    
    reader.onload = (e) => {
      const img = new Image()
      img.src = e.target?.result as string
      
      img.onload = () => {
        const canvas = document.createElement('canvas')
        let width = img.width
        let height = img.height
        
        // 计算缩放比例
        if (width > height) {
          if (width > maxWidth) {
            height = Math.round((height * maxWidth) / width)
            width = maxWidth
          }
        } else {
          if (height > maxHeight) {
            width = Math.round((width * maxHeight) / height)
            height = maxHeight
          }
        }
        
        canvas.width = width
        canvas.height = height
        
        const ctx = canvas.getContext('2d')
        if (!ctx) {
          reject(new Error('无法创建画布上下文'))
          return
        }
        
        ctx.drawImage(img, 0, 0, width, height)
        
        canvas.toBlob((blob) => {
          if (!blob) {
            reject(new Error('图片压缩失败'))
            return
          }
          
          const compressedFile = new File([blob], file.name, {
            type: 'image/jpeg',
            lastModified: Date.now()
          })
          
          resolve(compressedFile)
        }, 'image/jpeg', quality)
      }
      
      img.onerror = () => {
        reject(new Error('图片加载失败'))
      }
    }
    
    reader.onerror = () => {
      reject(new Error('文件读取失败'))
    }
  })
}

/**
 * 获取文件扩展名
 */
export const getFileExtension = (filename: string): string => {
  return filename.slice((filename.lastIndexOf('.') - 1 >>> 0) + 2)
}

/**
 * 生成唯一文件名
 */
export const generateUniqueFileName = (originalName: string): string => {
  const ext = getFileExtension(originalName)
  const timestamp = Date.now()
  const random = Math.random().toString(36).substring(2, 10)
  return `${timestamp}_${random}.${ext}`
}