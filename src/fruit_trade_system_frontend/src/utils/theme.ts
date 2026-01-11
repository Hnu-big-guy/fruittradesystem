export const ThemeManager = {
  // 获取当前主题
  getTheme() {
    return localStorage.getItem('theme') || 'light'
  },
  
  // 设置主题
  setTheme(theme:any) {
    localStorage.setItem('theme', theme)
    document.documentElement.setAttribute('data-theme', theme)
  },
  
  // 切换主题
  toggleTheme() {
    const currentTheme = this.getTheme()
    const newTheme = currentTheme === 'light' ? 'dark' : 'light'
    this.setTheme(newTheme)
    return newTheme
  },
  
  // 初始化主题
  initTheme() {
    const savedTheme = this.getTheme()
    this.setTheme(savedTheme)
  }
}