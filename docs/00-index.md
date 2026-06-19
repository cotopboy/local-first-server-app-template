# 文档导航

这套模板面向“本地优先、小团队可维护、可打包为桌面软件”的管理系统。

## 推荐阅读顺序

1. `01-technology-stack.md`：先确认技术选型。
2. `02-project-structure.md`：确定项目目录。
3. `03-architecture.md`：理解运行架构和数据流。
4. `10-frontend-backend-separation.md`：明确前后端分离采用轻量模式还是完全分离模式。
5. `04-i18n-branding-theme.md`：需要多语言、换 Logo、换背景时阅读。
6. `05-lan-mobile-access.md`：需要手机在局域网内访问时阅读。
7. `06-electron-packaging-installer.md`：需要桌面端和安装包时阅读。
8. `07-license-copyright.md`：需要试用期、注册码、版权声明时阅读。
9. `08-testing-and-release.md`：发布前检查。
10. `09-club-member-example.md`：如果要做俱乐部会员管理系统，直接从这里开始建模。
11. `11-windows-helper-scripts.md`：需要 Windows 开发、测试、发布脚本时阅读。
12. `../agent/AGENTS.template.md`：复制到新项目根目录，作为 Agent 工作规范。

## 适合的项目类型

- 单机或局域网使用的软件
- 数据以本地 SQLite 文件为主
- 用户希望能备份、迁移、导入导出
- 需要 Windows 安装包或桌面快捷方式
- 需要轻量多语言和品牌定制
- 不需要复杂多人账号、云同步、实时协作

## 不适合直接套用的情况

- 强多人并发写入
- 必须云端同步
- 必须复杂权限系统
- 需要大型前端工程化体系
- 需要原生移动 App
- 需要跨公司、多租户 SaaS

这些情况仍可借鉴目录、License、桌面端打包等部分，但数据库、认证和部署架构应重新设计。
