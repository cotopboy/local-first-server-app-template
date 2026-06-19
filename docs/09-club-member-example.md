# 俱乐部会员管理系统示例蓝图

这个示例说明如何把本模板落地成“俱乐部会员管理系统”。

## 核心功能

第一版建议只做这些：

- 会员档案：姓名、联系方式、生日、状态、备注。
- 家长/联系人：一个会员可有多个联系人。
- 班级/课程：课程名称、教练、时间、价格。
- 报名记录：会员报名某课程。
- 签到记录：上课日期、出勤、请假、缺席、补课。
- 缴费记录：金额、周期、支付方式、到期日。
- 设置：俱乐部名称、Logo、语言、主题、备份恢复。
- License：试用期和注册码。

第二版再考虑：

- 批量导入会员。
- 会员卡或会员等级。
- 续费提醒。
- 数据统计图表。
- 合同或附件管理。
- 局域网手机签到页面。

## 推荐页面

| 页面 | 路由 | 说明 |
| --- | --- | --- |
| 仪表盘 | `/` | 今日课程、待续费、会员统计 |
| 会员列表 | `/members` | 搜索、筛选、分页 |
| 会员编辑 | `/members/edit` | 创建/编辑会员 |
| 课程管理 | `/classes` | 课程、教练、时间 |
| 签到 | `/attendance` | 今日班级签到 |
| 缴费 | `/payments` | 缴费记录、欠费筛选 |
| 管理 | `/manage` | 设置、基础数据、备份、License |
| 首次向导 | `/wizard` | 俱乐部名称、管理员偏好、默认课程 |
| 手机签到 | `/mobile/checkin` | 局域网手机/平板使用 |

如果想减少页面数量，可以把课程、签到、缴费都放在 `/manage` 的 tabs 里，后续再拆。

## 推荐数据库表

```text
members
contacts
coaches
classes
class_sessions
enrollments
attendance_records
payments
tags
member_tags
settings
```

### `members`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `name` | string | 姓名 |
| `gender` | string nullable | 性别 |
| `birth_date` | date nullable | 生日 |
| `phone` | string nullable | 本人电话 |
| `email` | string nullable | 邮箱 |
| `status` | string | `active`、`paused`、`inactive` |
| `note` | text nullable | 备注 |
| `created_at` | datetime | 创建时间 |
| `updated_at` | datetime | 更新时间 |

### `contacts`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `member_id` | FK | 会员 |
| `name` | string | 联系人姓名 |
| `relationship` | string nullable | 父亲、母亲、本人等 |
| `phone` | string nullable | 电话 |
| `email` | string nullable | 邮箱 |
| `is_primary` | boolean | 是否主要联系人 |

### `classes`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `name` | string | 课程/班级名 |
| `coach_id` | FK nullable | 教练 |
| `weekday` | integer nullable | 周几 |
| `start_time` | string nullable | 开始时间 |
| `end_time` | string nullable | 结束时间 |
| `price` | numeric nullable | 价格 |
| `is_active` | boolean | 是否启用 |

### `enrollments`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `member_id` | FK | 会员 |
| `class_id` | FK | 课程 |
| `start_date` | date | 开始日期 |
| `end_date` | date nullable | 结束日期 |
| `status` | string | `active`、`paused`、`ended` |

### `attendance_records`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `member_id` | FK | 会员 |
| `class_id` | FK | 课程 |
| `session_date` | date | 上课日期 |
| `status` | string | `present`、`leave`、`absent`、`makeup` |
| `note` | text nullable | 备注 |

### `payments`

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| `id` | integer PK | 主键 |
| `member_id` | FK | 会员 |
| `amount` | numeric | 金额 |
| `paid_at` | date | 支付日期 |
| `period_start` | date nullable | 覆盖周期开始 |
| `period_end` | date nullable | 覆盖周期结束 |
| `method` | string nullable | 现金、转账、刷卡等 |
| `note` | text nullable | 备注 |

## 推荐 API

```text
GET    /api/bootstrap

GET    /api/members
POST   /api/members
GET    /api/members/{member_id}
PUT    /api/members/{member_id}
DELETE /api/members/{member_id}

GET    /api/classes
POST   /api/classes
PUT    /api/classes/{class_id}
DELETE /api/classes/{class_id}

GET    /api/attendance?date=YYYY-MM-DD&class_id=...
POST   /api/attendance
PUT    /api/attendance/{record_id}

GET    /api/payments?member_id=...
POST   /api/payments
PUT    /api/payments/{payment_id}
DELETE /api/payments/{payment_id}

GET/PUT /api/settings/{key}
GET    /api/license/status
POST   /api/license/activate
GET    /api/database/export
POST   /api/database/import
```

## 前端模块建议

```text
app/static/js/ui/
├── members.js
├── member-form.js
├── classes.js
├── attendance.js
├── payments.js
├── dashboard.js
├── manage-events.js
└── mobile-checkin.js
```

保持规则：

- 表格渲染和表单提交分开。
- API URL 常量集中放在模块顶部。
- 所有弹窗走统一 `customAlert`、`customConfirm`、`customPrompt`。
- 所有用户可见文本走 i18n key。

## 首次使用向导

向导建议收集：

- 俱乐部名称。
- 默认语言。
- 默认主题。
- 第一个教练。
- 第一个课程。

完成条件：

```text
至少有 club_name setting
至少有一个 class 或允许跳过
```

如果系统必须先有基础数据才能使用，页面 router 可以在缺少数据时重定向到 `/wizard`。

## 局域网手机签到

手机页面只做一件事：签到。

流程：

```text
电脑设置页开启 LAN
显示 http://LAN-IP:PORT/mobile/checkin 的 QR Code
手机扫码
选择课程
点击会员状态：到课 / 请假 / 缺席 / 补课
```

不要在手机页暴露：

- 数据库导入。
- License 管理。
- 删除会员。
- 重启后端。

## MVP 开发顺序

1. 建 `members`、`classes`、`enrollments`、`attendance_records`、`payments` 表。
2. 写 Pydantic schemas。
3. 写 `members.py`、`classes.py`、`attendance.py`、`payments.py` routers。
4. 写 bootstrap 接口。
5. 做会员列表和会员编辑。
6. 做课程和签到。
7. 做缴费记录。
8. 加多语言和主题。
9. 加备份恢复。
10. 加 Electron 桌面端和安装包。
11. 加 License。
