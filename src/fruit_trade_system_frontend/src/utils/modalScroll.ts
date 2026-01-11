// 模态框滚动条管理工具
let activeModals = 0

export const lockBodyScroll = () => {
  activeModals++
  if (activeModals === 1) {
    document.body.style.overflow = 'hidden'
    document.body.style.paddingRight = getScrollbarWidth() + 'px'
  }
}

export const unlockBodyScroll = () => {
  activeModals = Math.max(0, activeModals - 1)
  if (activeModals === 0) {
    document.body.style.overflow = ''
    document.body.style.paddingRight = ''
  }
}

export const getScrollbarWidth = () => {
  // 创建一个临时div来测量滚动条宽度
  const div = document.createElement('div')
  div.style.cssText = `
    position: absolute;
    top: -9999px;
    width: 100px;
    height: 100px;
    overflow: scroll;
    visibility: hidden;
  `
  document.body.appendChild(div)
  const scrollbarWidth = div.offsetWidth - div.clientWidth
  document.body.removeChild(div)
  return scrollbarWidth
}