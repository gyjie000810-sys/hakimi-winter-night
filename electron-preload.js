const { contextBridge, ipcRenderer } = require('electron');

/**
 * 向顶栏外壳页面暴露安全的双模式切换与导航控制 API
 */
contextBridge.exposeInMainWorld('hakimiShell', {
  switchTab: (tab) => ipcRenderer.invoke('shell:switch-tab', tab),
  navAction: (action) => ipcRenderer.invoke('shell:nav-action', action),
  onTabChanged: (cb) => {
    ipcRenderer.on('shell:tab-changed', (_evt, tab) => cb(tab));
  },
  onGeminiLoading: (cb) => {
    ipcRenderer.on('shell:gemini-loading', (_evt, loading) => cb(loading));
  }
});
