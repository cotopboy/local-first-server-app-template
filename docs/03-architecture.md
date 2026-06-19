# 架构蓝图

## 总体架构

```mermaid
flowchart TD
    Browser["Browser / Electron Renderer"] --> Static["FastAPI StaticFiles"]
    Browser --> Pages["HTML Page Routes"]
    Browser --> API["FastAPI /api Routes"]
    API --> ORM["SQLAlchemy ORM"]
    ORM --> SQLite[("SQLite Local DB")]
    API --> Files["Local File System"]
    Electron["Electron Main Process"] --> Backend["Bundled FastAPI Backend"]
    Backend --> API
```

核心思想：

- 后端提供 HTML 页面和 JSON API。
- 前端是静态 HTML/CSS/JS。
- SQLite 是唯一默认数据库。
- Electron 只负责启动后端、显示窗口、提供少量系统能力。
- 浏览器模式和桌面模式尽量复用同一套后端和前端。

## 启动流程

开发模式：

```text
start.ps1
  -> 创建/激活 .venv
  -> pip install -r requirements.txt
  -> uvicorn app.main:app --host 0.0.0.0 --port 8000
  -> 浏览器打开 http://localhost:8000
```

桌面模式：

```text
Electron main.js
  -> 显示 splash window
  -> 选择可用端口
  -> 启动 bundled backend exe
  -> 轮询 /api/health
  -> 打开 BrowserWindow 指向 http://127.0.0.1:<port>/
  -> 主窗口关闭时停止后端
```

## 数据库启动流程

```text
FastAPI lifespan
  -> Base.metadata.create_all()
  -> run_startup_migrations()
  -> seed_defaults()
```

原则：

- 不依赖手动执行 SQL。
- 新安装自动建表。
- 老版本数据库启动时自动补字段。
- 迁移必须幂等，先检查表/字段是否存在。
- 禁止默认执行破坏性迁移。

## API 设计建议

基础路由：

| 路由 | 用途 |
| --- | --- |
| `GET /api/health` | 后端健康检查 |
| `GET /api/bootstrap` | 一次性加载页面初始数据 |
| `GET/PUT /api/settings/{key}` | 通用设置 |
| `GET /api/settings/branding` | 品牌资源状态 |
| `POST /api/settings/branding/{asset}` | 上传 Logo、背景等 |
| `GET /api/license/status` | License 状态 |
| `POST /api/license/activate` | 激活 |
| `POST /api/database/import` | 数据库导入 |
| `GET /api/database/export` | 数据库导出 |

业务路由建议：

```text
GET    /api/members
POST   /api/members
GET    /api/members/{member_id}
PUT    /api/members/{member_id}
DELETE /api/members/{member_id}
```

列表接口建议支持：

- `q`：关键词
- `page`
- `page_size`
- `sort`
- `order`
- 常用业务过滤字段

## 前端组织

页面结构：

- `index.html`：主列表/仪表盘。
- `edit.html`：创建/编辑主业务对象。
- `manage.html`：设置、基础数据、备份、License。
- `wizard.html`：首次使用向导。
- 其他业务页按需添加。

脚本加载顺序：

```html
<script src="/static/js/core/i18n.js"></script>
<script src="/static/js/core/state.js"></script>
<script src="/static/js/core/utils.js"></script>
<script src="/static/js/ui/..."></script>
<script src="/static/js/app.js"></script>
```

约束：

- DOM id/class 改名必须 grep 全部 JS 和 CSS。
- 用户可见文本必须走 i18n。
- JSON API 调用统一使用 `api()` 包装。
- 文件上传/下载可以直接使用 `fetch()`。

## 本地文件系统

推荐把用户数据放到可配置 data directory：

| 模式 | 数据目录 |
| --- | --- |
| 开发模式 | 当前项目目录或 `APP_DATA_DIR` |
| 桌面打包模式 | `%APPDATA%/<ProductName>/` |
| 测试模式 | 临时目录或内存 SQLite |

目录示例：

```text
<data_dir>/
├── app.db
├── branding/
│   ├── logo.png
│   ├── splash.png
│   └── bg.png
├── uploads/
├── exports/
└── logs/
```

不要把用户数据库、上传文件、日志提交到 Git。
