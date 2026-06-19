# 局域网和手机访问

## 目标

让同一个本地应用既能在电脑上使用，也能在同一 Wi-Fi 下通过手机访问。

典型场景：

- 手机扫码打开上传页面。
- 教练或店员用平板查看当天数据。
- 手机在局域网内访问轻量页面。

## 绑定地址

默认安全模式：

```text
127.0.0.1
```

只允许本机访问，适合桌面端默认启动。

局域网模式：

```text
0.0.0.0
```

允许同一局域网其他设备访问。

开发命令示例：

```powershell
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

## LAN 开关

桌面端建议提供设置项：

- `desktop_lan_access_enabled = false` 默认关闭。
- 用户在设置页开启后，下次启动绑定 `0.0.0.0`。
- 页面显示当前局域网 URL 和 QR Code。

Electron 启动后端前应先读取这个设置，避免先启动 loopback 再重启。

## 获取局域网 IP

Electron 主进程或后端可以枚举本机网卡，选择：

- IPv4
- 非 internal
- 私有地址段

私有地址段：

- `10.0.0.0/8`
- `172.16.0.0/12`
- `192.168.0.0/16`

显示格式：

```text
http://192.168.1.23:8000/upload
```

## QR Code

推荐使用本地前端库或后端生成，不依赖外部服务。

显示位置：

- 设置页 LAN 面板
- 手机上传页
- 首次使用向导的完成页

## 手机友好页面

为手机单独设计轻量页面，例如：

```text
GET /upload
GET /mobile
GET /checkin
```

页面要求：

- 大按钮。
- 少输入。
- 进度条清楚。
- 上传失败可重试。
- 不依赖 hover。
- 不弹出复杂 modal。

## 上传接口建议

小文件：

```text
POST /api/mobile-upload/files
Content-Type: multipart/form-data
```

大文件：

```text
POST /api/mobile-upload/files
Content-Type: application/octet-stream
X-File-Name: original.mp4
```

后端规则：

- 文件名必须清理。
- 扩展名白名单。
- 不允许 `..` 路径。
- 写入 `<data_dir>/uploads/` 或配置的视频/附件根目录。
- 返回保存结果和可访问记录 ID。

## 安全边界

局域网不是强安全边界。

必须限制的接口：

- 重启进程。
- 打开本地文件夹。
- 导入数据库。
- 删除大量数据。
- License 管理。

建议：

- 危险接口只允许 loopback。
- 或要求 `X-Restart-Token` / 管理员 token。
- 不要把 token 写入文档、日志或前端页面。

如果应用需要真正多人访问和权限控制，应加入认证系统，而不是仅依赖局域网。
