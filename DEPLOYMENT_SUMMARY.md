# 构建和部署总结

## 项目结构

```
tidarr-lzc-app/
├── lzc-manifest.yml      # 应用清单文件
├── lzc-icon.png          # 应用图标 (512x512)
├── lzc-build.yml         # 构建配置
├── build.sh              # 构建脚本
├── README.md             # 项目说明
├── CHANGELOG.md          # 更新日志
├── PUBLISH_GUIDE.md      # 发布指南
└── dist/                 # 构建输出目录（自动创建）
```

## 快速开始

### 构建 LPK

```bash
# 方式 1：使用懒猫微服 CLI
lzc-cli project build -o tidarr.lpk

# 方式 2：使用构建脚本
sh build.sh
lzc-cli project build -o tidarr.lpk
```

### 本地测试

```bash
# 安装 LPK
lzc-cli app install tidarr.lpk

# 启动应用
lzc-cli app start tidarr

# 查看日志
lzc-cli app logs tidarr
```

## 应用配置

### 环境变量

| 变量名 | 默认值 | 说明 |
|--------|--------|------|
| PUID | 1000 | 运行用户 ID |
| PGID | 1000 | 运行组 ID |
| UMASK | 0022 | 文件权限掩码 |

### 数据卷

| 路径 | 说明 |
|------|------|
| /lzcapp/var/config | 配置文件目录 |
| /lzcapp/var/music | 音乐库目录 |

### 端口

| 端口 | 说明 |
|------|------|
| 8484 | Web 界面 |

## 集成配置

### Lidarr 集成

Tidarr 可以作为 Lidarr 的索引器和下载客户端：

1. **共享下载目录**：
   ```yaml
   # Tidarr
   binds:
     - /lzcapp/var/lidarr/downloads:/shared/nzb_downloads

   # Lidarr
   binds:
     - /lzcapp/var/lidarr/downloads:/downloads
   ```

2. **在 Lidarr 中添加**：
   - 设置 → 索引器 → 添加 Newznab 索引器
   - 设置 → 下载客户端 → 添加 SABnzbd 客户端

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

## 常见问题

### 1. Tidal 认证失败

- 确保使用官方 Tidal 账号
- 检查网络连接
- 尝试重新认证

### 2. 下载速度慢

- 检查网络带宽
- 调整下载并发数
- 选择不同的音质

### 3. 存储空间不足

- 清理不需要的音乐文件
- 挂载更大的存储卷
- 定期清理临时文件

## 许可证

MIT License - 详见 https://github.com/cstaelen/tidarr

## 免责声明

⚠️ **重要提示**：
- 需要官方 Tidal 账号
- 仅供教育目的和个人使用
- 请支持本地艺术家
