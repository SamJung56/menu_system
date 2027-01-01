const { app, BrowserWindow } = require('electron');

function createWindow() {
  const win = new BrowserWindow({
    width: 1100,
    height: 760,
    title: '성수동 석갈비 - 데스크톱 예약 관리',
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
    },
  });

  // 로컬 서버(127.0.0.1)에서 제공하는 웹 클라이언트 로드
  win.loadURL('http://127.0.0.1:3000');
}

app.whenReady().then(() => {
  createWindow();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createWindow();
  });
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});