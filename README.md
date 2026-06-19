# 本地优先管理系统项目模板

这组文档从 `Sports Video Manager` 项目提炼而来，用来帮助 Agent 快速创建类似的本地优先应用，例如：

- 俱乐部会员管理系统
- 训练课程管理系统
- 小型门店客户/库存管理系统
- 本地视频、资料、档案管理系统
- 可打包为 Windows 桌面端的软件

推荐基线架构：

- 后端：Python + FastAPI + SQLAlchemy + Pydantic
- 数据库：SQLite，本地文件存储
- 前端：HTML + CSS + 原生 JavaScript，不强制引入 React/Vue
- 桌面端：Electron 外壳 + PyInstaller 冻结后端 + electron-builder 生成安装包
- 测试：pytest + Vitest + Playwright
- 授权：离线 License，Ed25519 签名验证
- 部署目标：浏览器、本机桌面端、局域网手机访问

## 文档目录

| 文件 | 用途 |
| --- | --- |
| [docs/00-index.md](docs/00-index.md) | 文档导航和推荐阅读顺序 |
| [docs/01-technology-stack.md](docs/01-technology-stack.md) | 技术栈、适用场景、替代选择 |
| [docs/02-project-structure.md](docs/02-project-structure.md) | 推荐项目目录结构 |
| [docs/03-architecture.md](docs/03-architecture.md) | 前后端、数据库、桌面端整体架构 |
| [docs/04-i18n-branding-theme.md](docs/04-i18n-branding-theme.md) | 多语言、主题、Logo、背景、Splash 配置 |
| [docs/05-lan-mobile-access.md](docs/05-lan-mobile-access.md) | 局域网访问和手机上传/访问模式 |
| [docs/06-electron-packaging-installer.md](docs/06-electron-packaging-installer.md) | Electron 桌面端、PyInstaller、安装程序 |
| [docs/07-license-copyright.md](docs/07-license-copyright.md) | License、试用期、注册码、版权声明 |
| [docs/08-testing-and-release.md](docs/08-testing-and-release.md) | 测试、构建、发布检查清单 |
| [docs/09-club-member-example.md](docs/09-club-member-example.md) | 俱乐部会员管理系统示例蓝图 |
| [docs/10-frontend-backend-separation.md](docs/10-frontend-backend-separation.md) | 前后端分离策略 |
| [docs/11-windows-helper-scripts.md](docs/11-windows-helper-scripts.md) | Windows 开发、测试、发布 Helper 脚本 |
| [agent/AGENTS.template.md](agent/AGENTS.template.md) | 给未来 Agent 使用的项目指令模板 |
| [scripts/README.md](scripts/README.md) | PowerShell 脚本模板清单 |

## 使用方式

创建新项目时，可以把这些文档复制到新仓库，再让 Agent 按以下方式工作：

```text
请先阅读 AGENTS.md 和 docs/00-index.md。
按这个模板创建一个本地优先的俱乐部会员管理系统。
不要引入云服务；默认使用 FastAPI、SQLite、原生 JS、Electron。
```

如果新项目需要 React、Vue、PostgreSQL、云端登录等能力，应先明确说明，因为这会改变模板的核心假设。
