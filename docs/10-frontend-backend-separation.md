# 前后端分离策略

这个模板默认采用“轻量前后端分离”，不是大型 SPA 式完全分离。

## 默认模式：轻量分离

```text
FastAPI
  ├── /api/*        JSON API
  ├── /             HTML page
  └── /static/*     CSS / JS / images
```

特点：

- 后端和前端共享一个服务端口。
- 前端通过 `fetch()` 调用 `/api/*`。
- 不需要 CORS。
- 不需要 Node 前端开发服务器。
- Electron 打包简单。
- 离线运行稳定。

适合：

- 本地优先桌面软件。
- 表单、列表、详情、设置页为主的管理系统。
- 页面不超过十几个。
- 希望 Agent 容易维护。

## 完全分离模式

```text
backend/
  FastAPI API only

frontend/
  React / Vue / Svelte

desktop/
  Electron starts backend and loads frontend build
```

优点：

- 适合复杂交互和大量组件。
- 可以使用成熟组件库。
- 前端团队可独立开发。

成本：

- 多一个构建系统。
- 需要处理 CORS 或代理。
- Electron 打包要包含 frontend build。
- E2E 调试更复杂。
- Agent 需要同时理解前端框架和后端。

## 推荐判断

保持默认轻量分离，如果：

- 业务是 CRUD、筛选、上传、导出。
- 需要稳定离线桌面端。
- 一个 Agent 或小团队维护。

考虑完全分离，如果：

- 前端状态非常复杂。
- 有大量复用组件。
- 需要拖拽式复杂界面。
- 已有成熟前端团队。

不要因为“现代化”而默认引入大型前端框架。本地优先工具的第一优先级是稳定、易打包、易维护。
