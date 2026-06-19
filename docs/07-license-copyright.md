# License、试用期和版权

## 目标

为本地优先桌面软件提供离线授权能力：

- 首次启动自动进入试用期。
- 试用期结束后限制关键功能。
- 用户把机器码发给管理员。
- 管理员签发注册码。
- 客户端本地验证签名，不需要联网。

## 推荐 License 模型

字段：

| 字段 | 说明 |
| --- | --- |
| `machine_id` | 本机派生的机器码 |
| `email` | 客户邮箱或客户标识 |
| `tier` | 授权等级，例如 `standard`、`pro` |
| `issued_at` | 签发时间 |
| `expires_at` | 可选，到期时间 |
| `features` | 可选，功能开关 |

签名算法：

- Ed25519
- 私钥只在管理员电脑保存
- 公钥内置到应用或通过环境变量提供

## 数据库存储

可存于 `settings` 表：

```text
trial_started_at
trial_integrity
license_key
license_email
license_tier
```

`trial_integrity` 用 HMAC 保护试用开始时间，降低用户手改数据库延长试用的可能。

## API 建议

```text
GET  /api/license/status
POST /api/license/activate
POST /api/license/deactivate
```

`GET /api/license/status` 返回：

```json
{
  "state": "trial",
  "days_left": 12,
  "email": null,
  "tier": null,
  "trial_started_at": "2026-06-19T10:00:00Z",
  "machine_id": "APP-MID-..."
}
```

状态建议：

- `trial`
- `licensed`
- `expired`
- `invalid`

## 前端限制策略

当 `state === "expired"`：

- 禁止创建/编辑核心业务数据。
- 允许查看已有数据。
- 允许导出/备份数据库。
- 显示激活入口。

不要阻止用户备份自己的数据。

## 管理员签发流程

```text
1. 客户打开 License 页面。
2. 客户复制 machine_id 和 email。
3. 管理员运行 generate_license.py。
4. 管理员把注册码发给客户。
5. 客户粘贴注册码。
6. 客户端用公钥验证签名。
```

命令示例：

```powershell
python scripts/generate_license.py keypair --out-dir keys
python scripts/generate_license.py issue --private-key keys/license_private.pem --email customer@example.com --machine-id APP-MID-...
python scripts/generate_license.py public-key --private-key keys/license_private.pem
```

## 私钥安全

禁止提交：

- `keys/`
- `*private*.pem`
- `.env`
- 真实注册码列表
- 客户个人数据

`.gitignore` 必须包含这些规则。

## 版权声明

建议提供：

- `app/static/copy-right.html`：运行时弹窗内容。
- `docs/THIRD_PARTY_NOTICES.md`：第三方依赖说明。
- vendored 前端库自己的 license 文件。
- 安装包内的 license notice。

版权页面应包含：

- 产品名称。
- 版权所有方。
- 使用限制。
- 第三方开源组件声明。
- 联系方式。

## 法律提示

这份模板只提供技术实现建议，不构成法律意见。正式商业发布前，应让专业人士确认 EULA、隐私政策、开源 license 合规和当地消费者保护要求。
