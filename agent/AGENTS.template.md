# Agent Instructions

本仓库是一个本地优先管理系统，推荐技术栈为 FastAPI + SQLite + 原生 JavaScript + Electron。

Agent 在修改代码前必须先读：

1. `docs/00-index.md`
2. `docs/01-technology-stack.md`
3. `docs/02-project-structure.md`
4. `docs/03-architecture.md`

如果任务涉及对应领域，还要读：

- 多语言、Logo、背景、Splash：`docs/04-i18n-branding-theme.md`
- 手机局域网访问：`docs/05-lan-mobile-access.md`
- 桌面端、安装包：`docs/06-electron-packaging-installer.md`
- License、版权：`docs/07-license-copyright.md`
- 测试和发布：`docs/08-testing-and-release.md`
- Windows Helper 脚本：`docs/11-windows-helper-scripts.md`

## 项目原则

- 本地优先，不默认依赖云服务。
- SQLite 是默认数据库。
- 前端默认使用 HTML/CSS/原生 JS。
- Electron 只做桌面壳、窗口、进程和系统能力。
- Python 开发必须使用项目内 `.venv` 虚拟环境，不默认使用全局 Python。
- 用户数据库、上传文件、日志、私钥永远不进 Git。
- 修改功能时保持最小安全改动。

## 修改前

- 检查四层耦合：
  - `app/models.py`
  - `app/schemas.py`
  - `app/routers/*.py`
  - `app/static/js/` 和 HTML
- 如果改数据库，必须检查 `app/startup_tasks.py`。
- 如果改 HTML id/class，必须 grep JS 和 CSS。
- 如果新增用户可见文本，必须更新全部语言。
- 如果改 route，必须更新前端所有 hardcoded URL。

## 修改后

- 运行相关测试。
- 手动验证受影响页面和接口。
- 更新 `CHANGELOG.md`。
- 如果架构、命令、路由、数据库或打包流程变化，更新 docs。
- 如果新增或修改开发、测试、发布命令，更新 `scripts/*.ps1` 和脚本文档。

## 禁止事项

- 不要提交 `.env`、真实数据库、日志、私钥、注册码。
- 不要删除用户数据库或上传目录。
- 不要随意引入 React/Vue/Vite/Webpack 等新前端工程体系。
- 不要把 vendored 前端库改成 CDN。
- 不要把 loopback-only 的危险接口开放给公网或普通 LAN 客户端。
- 不要写破坏性 SQLite 迁移，除非用户明确要求并确认备份。

## 推荐检查命令

```powershell
python -m compileall app
python -m pytest tests -q
npm run test:unit
npm run test:e2e
```

如果项目已经包含 Helper scripts，优先使用：

```powershell
.\scripts\setup-dev.ps1
.\scripts\start-dev.ps1
.\scripts\run-tests.ps1
.\scripts\build-installer.ps1
```

直接调用 Python 时，优先使用：

```powershell
.\.venv\Scripts\python.exe
```

## 给 Agent 的高效提示模板

```text
请先读 AGENTS.md 和 docs/00-index.md。
我要添加一个会员缴费模块。
只读 models.py、schemas.py、相关 router 和前端提交表单相关代码。
不要重构无关文件。
完成后更新 CHANGELOG.md，并告诉我运行了哪些测试。
```

## Windows 脚本要求

新项目建议至少包含：

- `scripts/setup-dev.ps1`
- `scripts/start-dev.ps1`
- `scripts/run-tests.ps1`
- `scripts/build-installer.ps1`
- `scripts/release-version.ps1`
- `scripts/generate-activation-code.ps1`

脚本必须避免删除用户数据库、上传目录、日志和私钥。
