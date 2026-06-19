# 推荐项目结构

下面是适合本地优先管理系统的通用目录结构。

```text
.
├── app/
│   ├── main.py                  # FastAPI app、静态文件挂载、router 注册、启动生命周期
│   ├── run_backend.py           # 后端启动入口，供开发脚本和 Electron 调用
│   ├── config.py                # 环境变量、常量、运行配置
│   ├── paths.py                 # 数据目录、静态资源目录、打包资源目录解析
│   ├── database.py              # SQLAlchemy engine、SessionLocal、Base、get_db
│   ├── models.py                # SQLAlchemy ORM 表定义
│   ├── schemas.py               # Pydantic 请求/响应模型
│   ├── builders.py              # ORM 到 API DTO 的转换函数
│   ├── startup_tasks.py         # create_all、幂等迁移、默认数据 seed
│   ├── license.py               # 试用期、机器码、注册码验证
│   ├── branding.py              # Logo、背景、Splash 等品牌资源解析
│   ├── db_backup.py             # SQLite 备份、恢复、校验
│   ├── restart.py               # 安全重启逻辑
│   ├── routers/
│   │   ├── pages.py             # HTML 页面路由和健康检查
│   │   ├── admin.py             # bootstrap、备份恢复、重启
│   │   ├── settings.py          # 设置和品牌资源接口
│   │   ├── license.py           # License 状态、激活、取消激活
│   │   └── domain_*.py          # 业务模块 router，例如 members.py、payments.py
│   └── static/
│       ├── index.html
│       ├── manage.html
│       ├── css/
│       │   ├── core/
│       │   ├── layouts/
│       │   ├── components/
│       │   ├── utilities.css
│       │   └── responsive.css
│       ├── js/
│       │   ├── core/
│       │   │   ├── i18n.js
│       │   │   ├── state.js
│       │   │   └── utils.js
│       │   ├── ui/
│       │   └── app.js
│       ├── images/
│       ├── flags/
│       └── vendor/
├── desktop/
│   ├── main.js                  # Electron 主进程
│   ├── preload.js               # 安全 bridge
│   └── app_icon.ico
├── packaging/
│   ├── backend.spec             # PyInstaller spec
│   ├── build-backend.ps1
│   ├── build-desktop.ps1
│   └── brands/
│       └── default/
│           ├── logo.png
│           ├── splash.png
│           ├── bg.png
│           └── copy-right.html
├── scripts/
│   └── generate_license.py
├── tests/
│   ├── conftest.py
│   └── test_api_*.py
├── e2e/
│   └── *.spec.mjs
├── docs/
├── AGENTS.md
├── README.md
├── CHANGELOG.md
├── requirements.txt
├── requirements-test.txt
├── package.json
├── start.ps1
├── start-desktop.ps1
└── run-tests.ps1
```

## 四层耦合规则

对这种项目，Agent 修改功能时必须同时检查四层：

1. `app/models.py`：数据库表和字段。
2. `app/schemas.py`：请求/响应结构。
3. `app/routers/*.py`：API 行为。
4. `app/static/js/` 和 HTML：前端调用和 DOM 绑定。

如果改了数据库字段，还要检查：

- `app/startup_tasks.py` 是否需要幂等迁移。
- `app/builders.py` 是否需要更新响应 DTO。
- 测试 fixture 是否需要补字段。

## 命名约定

| 类型 | 建议 |
| --- | --- |
| Python 文件/函数 | `snake_case` |
| 数据库字段 | `snake_case` |
| JS 函数/变量 | `camelCase` |
| HTML id/class | `kebab-case` |
| API 路径 | `/api/resource-name` |
| 设置 key | `snake_case` |
| CSS 变量 | `--color-*`、`--space-*` |

## 业务模块示例：俱乐部会员管理

可以把业务拆为：

- `members.py`：会员档案、联系方式、状态。
- `classes.py`：课程、班级、教练。
- `attendance.py`：签到、请假、补课。
- `payments.py`：缴费、欠费、账单。
- `documents.py`：合同、附件、本地文件路径。
- `reports.py`：统计、导出。

每个模块优先保持一个 router，一个主要模型或一组高度相关模型。
