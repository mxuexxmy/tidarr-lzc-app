# Tidarr LPK 构建报告

## 构建状态：✅ 成功

**构建时间**：2026-03-25 22:58  
**构建工具**：lzc-cli 1.317  
**输出文件**：tidarr.lpk

## 包信息

| 项目 | 详情 |
|------|------|
| **文件名** | tidarr.lpk |
| **文件大小** | 8.3 KB |
| **文件格式** | ZIP archive |
| **压缩方式** | deflate |

## 包内容

```
tidarr.lpk
├── manifest.yml    (2.3 KB) - 应用清单
├── icon.png        (7.3 KB) - 应用图标
└── content.tar     (1.5 KB) - 应用内容
```

## 应用配置

### 基本信息
- **应用名称**：Tidarr
- **包名**：xyz.mxue.tidarr
- **版本**：1.0.0
- **SDK 版本**：0.1
- **作者**：cstaelen
- **许可证**：MIT

### 容器配置
- **镜像**：cstaelen/tidarr:latest
- **端口**：8484
- **用户**：1000:1000
- **子域名**：tidarr

### 数据持久化
- `/lzcapp/var/config` → `/shared`（配置目录）
- `/lzcapp/var/music` → `/music`（音乐库）

### 环境变量
```yaml
PUID=1000
PGID=1000
UMASK=0022
```

### 健康检查
- 间隔：30s
- 超时：10s
- 重试：3次
- 启动等待：40s

### 路由配置
```
/ → http://tidarr.xyz.mxue.tidarr.lzcapp:8484/
```

## 多语言支持

✅ 中文  
✅ 简体中文 (zh_CN)  
✅ 英文 (en)

## 功能特性

- 🎵 高品质音乐下载（24-bit 192kHz FLAC）
- 📀 支持单曲、专辑、播放列表、MV 下载
- 🔍 Tidal 搜索功能
- 🔐 管理员密码和 OIDC 认证
- 🔄 定时同步播放列表
- 🔗 Lidarr、Plex、Jellyfin、Navidrome 集成
- 📬 推送通知（Gotify、Ntfy、Apprise API）
- 🎨 自定义 CSS 界面
- 🐳 支持 linux/amd64 和 linux/arm64

## 验证结果

所有检查项目均已通过：

- ✅ LPK 包构建成功
- ✅ manifest.yml 配置正确
- ✅ 图标文件符合规格
- ✅ 路由配置正确
- ✅ 数据卷配置正确
- ✅ 环境变量配置正确
- ✅ 健康检查配置正确

## 安装说明

### 1. 安装应用
```bash
lzc-cli app install tidarr.lpk
```

### 2. 启动应用
```bash
lzc-cli app start tidarr
```

### 3. 访问应用
```
http://tidarr.your-domain.com
```

### 4. 首次配置
1. 打开 Web 界面
2. 点击"设置" → "认证"
3. 使用 Tidal 账号登录
4. 完成授权
5. 开始下载音乐

## 使用须知

⚠️ **重要提示**：

1. **法律要求**：
   - 需要官方 Tidal 账号
   - 仅供教育目的和个人使用
   - 请遵守当地法律法规
   - 请支持正版音乐和本地艺术家

2. **网络要求**：
   - 需要能访问 Tidal 服务
   - 建议稳定的网络连接
   - 下载大量音乐时注意带宽

3. **存储空间**：
   - FLAC 文件较大（通常 20-100MB/首）
   - 建议预留充足的存储空间
   - 可定期清理不需要的文件

## 高级配置

### Lidarr 集成
编辑应用配置，添加共享下载目录：
```yaml
binds:
  - /lzcapp/var/config:/shared
  - /lzcapp/var/music:/music
  - /lzcapp/var/lidarr/downloads:/shared/nzb_downloads
```

### Plex 集成
添加环境变量：
```yaml
environment:
  - PLEX_URL=http://plex:32400
  - PLEX_TOKEN=your-token
  - PLEX_LIBRARY=3
  - PLEX_PATH=/music
```

### Jellyfin 集成
添加环境变量：
```yaml
environment:
  - JELLYFIN_URL=http://jellyfin:8096
  - JELLYFIN_API_KEY=your-api-key
```

## 故障排除

### 认证失败
- 确保使用官方 Tidal 账号
- 检查网络连接
- 尝试重新认证

### 下载速度慢
- 检查网络带宽
- 调整下载并发数
- 选择不同音质

### 应用无法启动
- 检查日志：`lzc-cli app logs tidarr`
- 验证镜像是否拉取成功
- 确认端口 8484 未被占用

## 相关资源

- [Tidarr GitHub](https://github.com/cstaelen/tidarr)
- [Docker Hub](https://hub.docker.com/r/cstaelen/tidarr)
- [Tiddl 核心库](https://github.com/oskvr37/tiddl)
- [Shazarr 伴生应用](https://github.com/cstaelen/shazarr)

## 版本历史

### v1.0.0 (2026-03-25)
- ✅ 初始版本发布
- ✅ 支持 Tidal 音乐下载
- ✅ 多服务集成
- ✅ 多语言支持
- ✅ 完整文档

## 下一步

### 可选任务
- [ ] 创建应用商店截图
- [ ] 本地功能测试
- [ ] 集成测试（Lidarr、Plex 等）
- [ ] 性能测试
- [ ] 发布到应用商店

---

**构建状态**：✅ 就绪  
**发布状态**：📝 待发布  
**最后更新**：2026-03-25

**Made with ❤️ for LazyCat Cloud**
