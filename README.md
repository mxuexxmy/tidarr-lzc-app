# Tidarr 懒猫微服 LPK 应用

![Tidarr](lzc-icon.png)

> 自托管的 Tidal 音乐下载器，支持高品质音乐下载

## 项目简介

Tidarr 是一个自托管的 Tidal 音乐下载器，通过 Docker 容器运行，提供 Web 界面从 Tidal 下载高品质音乐（最高 24-bit 192kHz FLAC）。

本项目是 Tidarr 的懒猫微服（LazyCat）LPK 应用打包，可以一键部署到支持懒猫微服的系统中。

## 功能特性

- 🎵 **高品质音乐**：支持最高 24-bit 192kHz FLAC 格式
- 📀 **多种内容**：单曲、专辑、播放列表、混音、MV
- 🔍 **搜索功能**：关键词搜索、URL 搜索
- 🔐 **认证保护**：管理员密码、OIDC 认证
- 🔄 **定时同步**：播放列表和混音自动同步
- 🔗 **服务集成**：Lidarr、Plex、Jellyfin、Navidrome
- 📬 **推送通知**：Gotify、Ntfy、Apprise API
- 🎨 **界面定制**：自定义 CSS
- 🐳 **多平台**：支持 linux/amd64 和 linux/arm64

## 快速开始

### 前置要求

- 懒猫微服系统
- lzc-cli 命令行工具
- Tidal 账号

### 构建 LPK

```bash
# 克隆或下载本项目
cd tidarr-lzc-app

# 执行构建脚本
./build-lpk.sh

# 或手动构建
lzc-cli project build -o tidarr.lpk
```

### 安装应用

```bash
# 安装 LPK
lzc-cli app install tidarr.lpk

# 启动应用
lzc-cli app start tidarr

# 查看状态
lzc-cli app status tidarr
```

### 访问应用

应用启动后，通过浏览器访问：
```
http://tidarr.your-domain.com
```

首次使用需要 Tidal 账号认证：
1. 点击设置 → 认证
2. 使用 Tidal 账号登录
3. 完成授权

## 配置说明

### 环境变量

| 变量 | 默认值 | 说明 |
|------|--------|------|
| PUID | 1000 | 运行用户 ID |
| PGID | 1000 | 运行组 ID |
| UMASK | 0022 | 文件权限掩码 |
| ADMIN_PASSWORD | - | 管理员密码（可选） |
| LOCK_QUALITY | false | 锁定质量选择器 |
| ENABLE_HISTORY | false | 启用下载历史 |
| ENABLE_BEETS | false | 启用 Beets 标签 |
| REPLAY_GAIN | false | 启用回放增益 |

### 数据持久化

| 路径 | 说明 |
|------|------|
| /lzcapp/var/config | 配置文件 |
| /lzcapp/var/music | 音乐库 |

### 端口

| 端口 | 说明 |
|------|------|
| 8484 | Web 界面 |

## 服务集成

### Lidarr 集成

Tidarr 可作为 Lidarr 的索引器和下载客户端：

```yaml
# 共享下载目录
services:
  tidarr:
    binds:
      - /lzcapp/var/lidarr/downloads:/shared/nzb_downloads

  lidarr:
    binds:
      - /lzcapp/var/lidarr/downloads:/downloads
```

在 Lidarr 中：
1. 添加 Newznab 索引器
2. 添加 SABnzbd 下载客户端

### Plex 集成

```yaml
environment:
  - PLEX_URL=http://plex:32400
  - PLEX_TOKEN=your-token
  - PLEX_LIBRARY=3
  - PLEX_PATH=/music
```

### Jellyfin 集成

```yaml
environment:
  - JELLYFIN_URL=http://jellyfin:8096
  - JELLYFIN_API_KEY=your-api-key
```

## 文件结构

```
tidarr-lzc-app/
├── lzc-manifest.yml      # 应用清单
├── lzc-icon.png          # 应用图标
├── lzc-build.yml         # 构建配置
├── build.sh              # 构建脚本
├── build-lpk.sh          # 快速构建脚本
├── README.md             # 项目说明
├── CHANGELOG.md          # 更新日志
├── PUBLISH_GUIDE.md      # 发布指南
├── DEPLOYMENT_SUMMARY.md # 部署说明
├── ICON_GUIDE.md         # 图标说明
├── STATUS.md             # 项目状态
└── .gitignore            # Git 忽略
```

## 使用须知

⚠️ **重要提示**：

1. **法律声明**：
   - 需要官方 Tidal 账号
   - 仅供教育目的和个人使用
   - 请支持本地艺术家

2. **网络要求**：
   - 需要能访问 Tidal 服务
   - 下载大量音乐建议稳定网络

3. **存储空间**：
   - FLAC 文件较大，建议充足存储
   - 定期清理不需要的文件

## 常见问题

### 1. 认证失败

- 确保使用官方 Tidal 账号
- 检查网络连接
- 尝试重新认证

### 2. 下载慢

- 检查网络带宽
- 调整下载并发数
- 选择不同音质

### 3. 存储不足

- 清理不需要的文件
- 挂载更大存储卷
- 定期清理临时文件

## 相关资源

- [Tidarr GitHub](https://github.com/cstaelen/tidarr)
- [Docker Hub](https://hub.docker.com/r/cstaelen/tidarr)
- [Tiddl 核心库](https://github.com/oskvr37/tiddl)
- [Shazarr 伴生应用](https://github.com/cstaelen/shazarr)

## 许可证

MIT License

## 免责声明

本项目仅供学习和个人使用。使用本应用下载的音乐内容请遵守当地法律法规和 Tidal 服务条款。请支持您喜欢的艺术家，购买正版音乐、周边商品或参加演出。

## 贡献

欢迎提交 Issue 和 Pull Request！

---

**Made with ❤️ for LazyCat Cloud**
