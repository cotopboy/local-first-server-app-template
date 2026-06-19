# 多语言、品牌和主题

## 多语言目标

推荐至少支持：

- `zh-CN`
- `en`
- 可选：`de` 或目标客户语言

实现方式：

- 所有用户可见文本集中在 `app/static/js/core/i18n.js`。
- HTML 使用 `data-i18n`、`data-i18n-placeholder`、`data-i18n-title`、`data-i18n-aria-label`。
- 当前语言存在 `settings.language` 或 localStorage，后端 bootstrap 返回。
- 页面加载后执行 `applyI18n()`。

示例：

```html
<button data-i18n="actions.save"></button>
<input data-i18n-placeholder="members.searchPlaceholder">
```

```js
const I18N = {
  "zh-CN": {
    "actions.save": "保存",
    "members.searchPlaceholder": "搜索会员"
  },
  en: {
    "actions.save": "Save",
    "members.searchPlaceholder": "Search members"
  }
};
```

## 语言切换规则

- 切换语言后立即保存到 `/api/settings/language`。
- 不刷新页面也应更新当前 DOM。
- 图表、空状态、弹窗等动态内容要在语言切换后重新渲染。
- 缺失翻译 key 时，开发模式可以在 console warning。

## 主题

推荐支持：

- `light`
- `dark`
- 可选：`system`

实现方式：

```js
document.documentElement.dataset.theme = "light";
```

CSS 变量：

```css
:root {
  --color-bg: #f7f8fa;
  --color-surface: #ffffff;
  --color-text: #17202a;
  --color-border: #d8dee8;
  --color-primary: #2563eb;
}

:root[data-theme="dark"] {
  --color-bg: #111827;
  --color-surface: #1f2937;
  --color-text: #f9fafb;
  --color-border: #374151;
  --color-primary: #60a5fa;
}
```

页面顶部应有小脚本在 CSS 完全渲染前设置 theme，避免闪烁。

## 可替换品牌资源

建议支持这些资源：

| asset | 用途 | 默认位置 | 用户覆盖位置 |
| --- | --- | --- | --- |
| `logo` | 页面 Logo、登录/顶部栏 | `app/static/images/logo.png` | `<data_dir>/branding/logo.png` |
| `splash` | Electron 启动图 | `app/static/images/splash.png` | `<data_dir>/branding/splash.png` |
| `bg` | 页面背景 | `app/static/images/bg.png` | `<data_dir>/branding/bg.png` |
| `icon` | Windows 安装包图标 | `desktop/app_icon.ico` | 构建时替换 |
| `copy-right` | 版权声明 HTML | `app/static/copy-right.html` | 构建时或设置页替换 |

API 建议：

```text
GET    /api/settings/branding
GET    /api/settings/branding/{asset}
POST   /api/settings/branding/{asset}
DELETE /api/settings/branding/{asset}
```

## 品牌定制策略

运行时可换：

- Logo
- 页面背景
- Splash 图片
- 应用标题
- 版权弹窗内容

构建时可换：

- 安装包名称
- Windows ico 图标
- App ID
- 安装包文件名
- 默认品牌图片

## Splash Window

Electron 启动时建议：

1. 先显示无边框 splash window。
2. 后台启动 FastAPI 后端。
3. `/api/health` 可访问后打开主窗口。
4. 主窗口 ready-to-show 后关闭 splash。
5. 如果启动失败，在 splash 或错误窗口显示简短错误。

Splash 不应依赖远程图片。
