// TutorABC · 浏览器半边
//   - 侧栏加一个「TutorABC」入口，主区域是插件页面（/tutorabc-report/，iframe）
//   - 页面本身是纯静态 HTML/JS，改完刷新即可，不需要构建
window.__ModuleLoader__.load({
  id: 'dsh-tutorabc-lesson',
  factory: (require) => {
    var module = { exports: {} }
    var exports = module.exports
    Object.defineProperty(exports, Symbol.toStringTag, { value: 'Module' })

    const React = require('react')
    const h = React.createElement
    const PANEL = 'tutorabc-report'
    const SRC = '/tutorabc-report/'

    // 侧栏图标：一份打了勾的报告
    function ReportIcon(props) {
      const s = (props && props.size) || 18
      return h('svg', {
        width: s, height: s, viewBox: '0 0 24 24', fill: 'none',
        stroke: 'currentColor', strokeWidth: 1.5, strokeLinejoin: 'round', strokeLinecap: 'round',
      },
        h('path', { d: 'M7 3h7l4 4v14a1 1 0 0 1-1 1H7a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1z' }),
        h('path', { d: 'M14 3v4h4' }),
        h('path', { d: 'M9 12l2 2 3.5-3.5' }),
        h('path', { d: 'M9 17h6' }))
    }

    function apply(ctx) {
      function ReportPanel() {
        return h('iframe', {
          src: SRC,
          title: 'TutorABC',
          allow: 'fullscreen',
          style: { width: '100%', height: '100%', border: 0, display: 'block' },
        })
      }
      ctx.slots.inject('sidebar.panellist', () =>
        ctx.slots.register({ name: 'sidebar.panellist', id: PANEL, order: 7, label: () => 'TutorABC' }, ReportIcon))
      ctx.slots.inject('main', () => ctx.slots.register({ name: 'main', key: PANEL }, ReportPanel))
    }

    exports.isPlugin = true
    exports.inject = ['slots']
    exports.apply = apply
    return module.exports
  },
})
