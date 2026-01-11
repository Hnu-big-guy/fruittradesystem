import { fileURLToPath, URL } from 'node:url'
import { defineConfig, loadEnv, UserConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import vueDevTools from 'vite-plugin-vue-devtools'

// 修正后的配置文件
export default defineConfig(({ mode }): UserConfig => {
  // 加载环境变量
  const env = loadEnv(mode, process.cwd(), '')
  
  // 判断是否为管理员模式
  const isAdminMode = mode.includes('admin') || env.VITE_APP_TYPE === 'admin'
  
  // 创建插件数组
  const plugins = [vue()]
  
  // 只在开发环境使用 vueDevTools
  if (mode === 'development' || mode === 'development.admin') {
    // 使用类型断言来解决类型问题
    plugins.push(vueDevTools() as any)
  }
  
  // 根据模式配置不同端口
  const port = isAdminMode ? 3001 : 3000
  const appTitle = isAdminMode ? '智能水果交易系统(管理版)' : '智能水果交易系统'
  
  return {
    plugins,
    resolve: {
      alias: {
        '@': fileURLToPath(new URL('./src', import.meta.url))
      },
    },
    
    // 构建配置
    base: './',
    
    build: {
      outDir: isAdminMode ? 'dist-admin' : 'dist',
      assetsDir: 'assets',
      sourcemap: false,
      minify: 'terser',
      terserOptions: {
        compress: {
          drop_console: mode === 'production',
          drop_debugger: mode === 'production',
        }
      },
      rollupOptions: {
        output: {
          chunkFileNames: 'assets/js/[name]-[hash].js',
          entryFileNames: 'assets/js/[name]-[hash].js',
          assetFileNames: 'assets/[ext]/[name]-[hash].[ext]',
        }
      },
      chunkSizeWarningLimit: 1000
    },
    
    // 开发服务器配置
    server: {
      port,
      host: true,
      open: true,
      proxy: {
        '/api': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/auth': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/user': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/upload': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/addresses': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/cart': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/ai': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/rag': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/fruit': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/order': {
          target: 'http://localhost:8081',
          changeOrigin: true,
        },
        '/payment': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/follow': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/categories': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/favorite': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/admin': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/comments': {
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
        '/after-sale':{
          target: 'http://localhost:8081', 
          changeOrigin: true,
        },
      }
    },
    
    // 预览配置
    preview: {
      port: isAdminMode ? 4174 : 4173,
      host: true,
    },
    
    // 环境变量定义
    define: {
      __APP_MODE__: JSON.stringify(mode),
      __IS_ADMIN__: JSON.stringify(isAdminMode),
      __APP_TITLE__: JSON.stringify(appTitle)
    }
  }
})