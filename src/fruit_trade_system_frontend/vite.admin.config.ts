import { defineConfig } from 'vite'
import baseConfig from './vite.config'

export default defineConfig(({ mode }) => {
  // 强制设置为管理员模式
  const adminMode = mode === 'production' ? 'production.admin' : 'development.admin'
  
  const config = baseConfig({ mode: adminMode }) as any
  
  // 覆盖一些管理员特有的配置
  return {
    ...config,
    define: {
      ...config.define,
      __IS_ADMIN__: JSON.stringify(true),
      __FORCE_ADMIN_MODE__: JSON.stringify(true)
    },
    build: {
      ...config.build,
      outDir: 'dist-admin',
      rollupOptions: {
        ...config.build.rollupOptions,
        input: {
          main: 'index.html',
          // 如果需要不同的入口文件
        }
      }
    }
  }
})