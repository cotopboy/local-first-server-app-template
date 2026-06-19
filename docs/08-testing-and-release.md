# 测试和发布检查

## 测试层级

| 层级 | 工具 | 覆盖内容 |
| --- | --- | --- |
| Python 语法 | `python -m compileall app` | 快速发现语法错误 |
| 后端 API | pytest + TestClient | 路由、schema、数据库行为 |
| 桌面单测 | Vitest | Electron 工具函数、preload、安全 bridge |
| E2E | Playwright | 桌面启动、页面流程、关键交互 |
| 手动测试 | 浏览器/Electron | 视觉细节、真实文件、局域网手机 |

## 推荐命令

```powershell
python -m compileall app
python -m pytest tests -q
npm run test:unit
npm run test:e2e
.\run-tests.ps1
```

## 新功能最小测试要求

API 功能：

- 成功创建/更新/删除。
- 输入校验失败。
- 不存在 ID 返回 404。
- 数据库字段正确落库。

数据库迁移：

- 新库启动成功。
- 老库补字段成功。
- 重复启动不会报错。
- 不删除用户数据。

前端功能：

- 页面加载无 console error。
- 表单提交成功。
- API 错误能显示。
- i18n key 三种语言都有值。

Electron：

- 开发模式能启动。
- 打包后能启动。
- 后端 exe 能被正确找到。
- 关闭窗口会停止后端。
- Splash 正常关闭。

局域网：

- 默认 loopback。
- 开启 LAN 后手机能访问。
- QR Code 指向正确 IP 和端口。
- 危险接口不对普通 LAN 客户端开放。

## 发布前检查清单

- [ ] `CHANGELOG.md` 已更新。
- [ ] 版本号已更新。
- [ ] `requirements.txt` 和 `package-lock.json` 已固定。
- [ ] 没有提交 `.env`、数据库、日志、私钥。
- [ ] License 公钥正确，私钥不在仓库。
- [ ] 默认品牌资源正确。
- [ ] 安装包名称、图标、快捷方式正确。
- [ ] 新安装机器可正常启动。
- [ ] 已有数据库升级正常。
- [ ] 数据库导出/导入正常。
- [ ] Windows Defender 或杀毒软件延迟启动时有合理错误提示。

## CHANGELOG 格式

建议：

```md
## [Unreleased]

### Added
- Add member import/export workflow.

### Changed
- Improve desktop startup health-check timeout.

### Fixed
- Fix missing i18n key on the payment form.

### Security
- Restrict restart endpoint to loopback clients.
```

## 版本策略

建议使用语义化版本：

- `1.0.0`：第一个可发布版本。
- `1.1.0`：新增功能。
- `1.1.1`：修 bug。
- `2.0.0`：破坏性数据结构或授权变化。

桌面安装包文件名应带版本号。
