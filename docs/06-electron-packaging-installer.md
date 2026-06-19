# Electron 桌面端和安装程序

## 目标架构

```text
Electron
  -> 启动 bundled backend exe
  -> 等待 /api/health
  -> BrowserWindow 打开本地 URL
```

Electron 不直接实现业务逻辑，只负责：

- 窗口生命周期。
- Splash window。
- 启动/停止后端进程。
- 选择可用端口。
- 原生文件/文件夹选择对话框。
- 全屏等桌面能力。
- 安装包集成。

## 推荐文件

```text
desktop/
├── main.js
├── preload.js
├── utils.js
└── app_icon.ico

packaging/
├── backend.spec
├── build-backend.ps1
├── build-desktop.ps1
├── build-desktop-customize.ps1
└── brands/
    └── default/
```

## PyInstaller 后端

后端构建目标：

```text
dist/backend/<product-backend>.exe
```

PyInstaller spec 需要包含：

- `app/`
- `app/static/`
- Python 依赖
- 默认图片和静态资源

不要包含：

- `.venv`
- 用户数据库
- 日志
- 上传文件
- 私钥

## electron-builder 配置

`package.json` 示例：

```json
{
  "main": "desktop/main.js",
  "scripts": {
    "desktop:dev": "electron .",
    "build:backend": "powershell -NoProfile -ExecutionPolicy Bypass -File .\\packaging\\build-backend.ps1",
    "build:installer": "electron-builder --win nsis",
    "dist": "npm run build:backend && npm run build:installer"
  },
  "build": {
    "appId": "com.example.local-manager",
    "asar": true,
    "directories": {
      "output": "release"
    },
    "files": [
      "desktop/**/*",
      "package.json"
    ],
    "extraResources": [
      {
        "from": "dist/backend",
        "to": "backend",
        "filter": ["**/*"]
      },
      {
        "from": "app/static/images/splash.png",
        "to": "splash.png"
      }
    ],
    "win": {
      "icon": "desktop/app_icon.ico",
      "target": ["nsis"],
      "artifactName": "LocalManager-Setup-${version}.${ext}"
    },
    "nsis": {
      "oneClick": false,
      "perMachine": false,
      "allowToChangeInstallationDirectory": true,
      "createDesktopShortcut": true,
      "createStartMenuShortcut": true,
      "shortcutName": "Local Manager"
    }
  }
}
```

## preload 安全原则

只暴露明确的能力：

```js
contextBridge.exposeInMainWorld("desktopBridge", {
  pickFolder: () => ipcRenderer.invoke("pick-folder"),
  getLanInfo: () => ipcRenderer.invoke("get-lan-info"),
  setFullscreen: (enabled) => ipcRenderer.invoke("set-fullscreen", enabled)
});
```

不要暴露：

- 任意 Node API。
- 任意 shell 执行。
- 任意文件读写。

## 安装包定制

每个品牌可以有：

```text
packaging/brands/<brand>/
├── logo.png
├── splash.png
├── bg.png
├── app_icon.ico
├── copy-right.html
└── brand.json
```

`brand.json` 示例：

```json
{
  "productName": "Club Member Manager",
  "appId": "com.example.club-member-manager",
  "shortcutName": "Club Manager",
  "artifactName": "ClubManager-Setup-${version}.${ext}"
}
```

构建脚本负责复制品牌资源并临时修改打包配置。

## 发布产物

建议输出：

```text
release/
├── ProductName-Setup-1.0.0.exe
├── latest.yml
└── checksums.txt
```

如果不做自动更新，可以不发布 `latest.yml`。

## 常见风险

- Electron 开发模式能跑，不代表打包后资源路径正确。
- 后端 exe 的工作目录和开发时不同。
- `%APPDATA%` 数据目录必须稳定。
- Splash 图片要同时支持开发路径和打包路径。
- Windows 杀毒软件可能延迟后端 exe 启动，健康检查要有超时和错误提示。
