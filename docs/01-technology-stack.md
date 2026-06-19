# 技术栈建议

## 推荐基线

| 层级 | 推荐技术 | 说明 |
| --- | --- | --- |
| 后端框架 | FastAPI | API 清晰，自动 OpenAPI 文档，适合 Agent 修改 |
| ASGI 服务器 | Uvicorn | 本地开发和桌面端内置服务都适用 |
| ORM | SQLAlchemy 2.x | 同步 Session 足够简单，适合 SQLite |
| 数据校验 | Pydantic 2.x | 请求/响应 schema 明确，方便 Agent 跟踪 |
| 数据库 | SQLite | 本地优先，备份迁移简单，无需安装数据库服务 |
| 前端 | HTML + CSS + 原生 JavaScript | 无构建步骤，安装包更稳定，Agent 容易定位 |
| 桌面端 | Electron | 用系统窗口包装本地 Web 应用 |
| 后端冻结 | PyInstaller | 把 Python 后端打成可执行文件 |
| 安装包 | electron-builder + NSIS | 生成 Windows 安装程序 |
| License | cryptography + Ed25519 | 离线签名验证，私钥不进仓库 |
| 后端测试 | pytest + FastAPI TestClient | 覆盖 API 和数据库行为 |
| 前端/桌面单测 | Vitest | 测试 Electron 工具函数和前端纯函数 |
| E2E | Playwright | 验证桌面端和关键页面流程 |

## 为什么这个组合适合 Agent

- 路由、schema、model、JS 调用链清楚。
- SQLite 没有外部服务依赖，测试可用内存库。
- 原生 JS 没有框架生命周期和打包工具干扰。
- Electron 只负责窗口、进程、系统对话框，不承担业务逻辑。
- OpenAPI 可以让 Agent 快速理解接口。

## 什么时候保持原生 JS

适合：

- 页面数量少于 10 到 15 个。
- 表单、列表、筛选、详情页为主。
- 交互不需要复杂组件状态。
- 希望最终安装包简单、离线可运行。

## 什么时候考虑前端框架

可以考虑 React/Vue/Svelte：

- 页面和组件非常多。
- 状态共享复杂。
- 有大量可复用组件。
- 需要成熟 UI 组件库。
- 团队已有对应技术栈。

如果引入前端框架，建议把前端独立放入 `frontend/`，构建产物输出到后端可服务的静态目录，并更新打包脚本。

## 什么时候继续用 SQLite

适合：

- 单人或小团队本地使用。
- 数据量中小。
- 主要通过一个本地应用写入。
- 需要简单备份成一个文件。

## 什么时候考虑 PostgreSQL

需要重新设计为服务端部署：

- 多人同时写入。
- 远程登录和权限。
- 云端同步。
- 数据审计和高可靠要求。
- 多租户 SaaS。

## 依赖管理原则

- 后端生产依赖尽量少。
- 前端运行时依赖尽量本地 vendored，不依赖 CDN。
- 桌面端不要运行时访问外部网络下载资源。
- License 私钥、环境变量、用户数据库、日志文件不进仓库。

## Python 虚拟环境

Python 开发必须使用项目内虚拟环境，默认目录：

```text
.venv/
```

Windows 初始化命令：

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt
```

项目脚本和 Agent 应优先调用：

```text
.venv\Scripts\python.exe
```

不要默认使用全局 Python 运行项目、测试或打包。这样可以避免不同项目之间依赖版本互相污染，也方便 Agent 稳定复现开发环境。
