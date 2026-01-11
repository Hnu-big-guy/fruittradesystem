// ES Module 格式
import { createServer } from 'http'
import { parse } from 'url'

console.log('🚀 开发环境重定向服务器 (ES Module)')
console.log('========================================')
console.log('用户端访问: http://localhost:3000')
console.log('管理端访问: http://localhost:3001')
console.log('========================================')

const server = createServer((req, res) => {
  const parsedUrl = parse(req.url, true)
  const path = parsedUrl.pathname
  
  console.log(`[${new Date().toLocaleTimeString()}] ${req.method} ${path}`)
  
  // 如果访问/admin路径，重定向到管理员端口
  if (path?.startsWith('/admin') || 
      path === '/admin-login' ||
      path?.includes('/admin-') ||
      parsedUrl.query?.admin === 'true') {
    
    const query = parsedUrl.search || ''
    const targetUrl = `http://localhost:3001${path}${query}`
    
    console.log(`  ↳ 重定向到管理端: ${targetUrl}`)
    
    res.writeHead(302, {
      'Location': targetUrl,
      'X-Redirect-By': 'Dev-Redirect-Server'
    })
    res.end()
    return
  }
  
  // 其他请求重定向到用户端口
  const query = parsedUrl.search || ''
  const targetUrl = `http://localhost:3000${path}${query}`
  
  res.writeHead(302, {
    'Location': targetUrl
  })
  res.end()
})

server.on('error', (err) => {
  if (err.code === 'EADDRINUSE') {
    console.error('❌ 端口 3000 已被占用')
    console.log('解决方案:')
    console.log('1. 直接运行: npm run dev:all')
    console.log('2. 分别访问:')
    console.log('   - http://localhost:3000 (用户端)')
    console.log('   - http://localhost:3001 (管理端)')
  } else {
    console.error('服务器错误:', err)
  }
  process.exit(1)
})

const PORT = process.env.PORT || 3000
server.listen(PORT, () => {
  console.log(`✅ 重定向服务器运行在 http://localhost:${PORT}`)
})