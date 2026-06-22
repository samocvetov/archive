const { contextBridge, ipcRenderer } = require('electron');

// Expose protected methods that allow the renderer process to use
// the ipcRenderer without exposing the entire object
contextBridge.exposeInMainWorld('electronAPI', {
  // Methods for directory selection
  selectDirectory: () => ipcRenderer.invoke('select-directory'),
  
  // Methods for app data path
  getAppDataPath: () => ipcRenderer.invoke('get-app-data-path'),
  
  // Platform info
  platform: process.platform,
  
  // Check if running in Electron
  isElectron: true,
  
  // Version info
  versions: {
    node: process.versions.node,
    chrome: process.versions.chrome,
    electron: process.versions.electron,
  },
});
