# Windows Helper 脚本

本模板建议为 Windows 开发和发布准备一组 PowerShell Helper 脚本。目标是让用户和 Agent 都能用稳定命令完成常见任务，而不是每次手动拼命令。

脚本模板放在：

```text
scripts/
```

复制到新项目时，可以按项目实际入口、产品名、数据库名修改。

## 推荐脚本清单

| 脚本 | 用途 |
| --- | --- |
| `setup-dev.ps1` | 创建 Python venv，安装 Python 和 npm 依赖 |
| `start-dev.ps1` | 启动 FastAPI 开发版本 |
| `start-desktop-dev.ps1` | 启动 Electron 桌面开发版本 |
| `run-tests.ps1` | 一键运行 backend/unit/e2e 测试 |
| `build-backend.ps1` | 使用 PyInstaller 构建后端 exe |
| `build-installer.ps1` | 构建完整 Windows 安装包 |
| `release-version.ps1` | 一键更新版本、测试、构建发布包 |
| `generate-activation-code.ps1` | 根据邮箱和机器码生成激活码 |
| `backup-dev-db.ps1` | 备份开发数据库 |
| `clean-build.ps1` | 清理 build/dist/release 临时产物 |
| `open-app-data.ps1` | 打开本地数据目录，方便排查 |

## 使用说明

首次开发：

```powershell
.\scripts\setup-dev.ps1
.\scripts\start-dev.ps1
```

`setup-dev.ps1` 会创建项目内 Python 虚拟环境：

```text
.venv/
```

后续开发、测试、构建脚本都应使用：

```text
.venv\Scripts\python.exe
```

不要依赖全局 Python 环境。

启动桌面开发版：

```powershell
.\scripts\start-desktop-dev.ps1
```

运行测试：

```powershell
.\scripts\run-tests.ps1
.\scripts\run-tests.ps1 -Suite backend
.\scripts\run-tests.ps1 -Suite unit
.\scripts\run-tests.ps1 -Suite e2e
```

构建安装包：

```powershell
.\scripts\build-installer.ps1
```

发布新版本：

```powershell
.\scripts\release-version.ps1 -Version 1.2.0
```

生成激活码：

```powershell
.\scripts\generate-activation-code.ps1 -Email customer@example.com -MachineId APP-MID-...
```

## 脚本设计原则

- 每个脚本都应该能从项目根目录运行。
- 每个脚本都应该先定位项目根目录，避免工作目录错误。
- 长命令放进脚本，文档只写脚本入口。
- 不要在脚本中写死真实私钥、token、客户数据。
- 发布脚本应先运行测试，再构建。
- 清理脚本不能删除用户数据库、上传文件、日志和私钥。

## Agent 使用建议

让 Agent 开发新项目时，可以这样要求：

```text
请基于 project-template/scripts 里的 PowerShell 模板创建本项目 helper scripts。
要求包括：setup-dev、start-dev、run-tests、build-installer、release-version、generate-activation-code。
脚本必须适配当前项目的 package.json、requirements.txt 和 License 生成脚本。
```

如果脚本修改了启动、测试、构建或发布流程，必须同步更新 README 和开发文档。
