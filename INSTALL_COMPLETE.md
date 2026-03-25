# Tidarr 应用安装完成

## ✅ 安装状态

Tidarr 应用已成功安装到懒猫微服设备！

**包名**：xyz.mxue.tidarr
**状态**：Installed（正在启动中）

## 🌐 访问地址

```
https://tidarr.mxuexxmy.heiyu.space
```

使用您的微服用户名和密码登录。

## ⏱️ 启动过程

应用首次启动需要：
1. **拉取 Docker 镜像**：cstaelen/tidarr:latest（约 200-300MB，首次需要几分钟）
2. **初始化容器**：设置数据卷和环境变量
3. **启动服务**：启动 Web 服务（端口 8484）

预计启动时间：**3-5 分钟**（取决于网络速度）

## 🔍 检查应用状态

使用以下命令检查应用状态：

```bash
# 查看应用状态
lzc-cli app status xyz.mxue.tidarr

# 查看应用日志
lzc-cli app log xyz.mxue.tidarr
```

## 🎵 首次使用

### 1. Tidal 账号认证

首次访问需要 Tidal 账号认证：

1. 打开 Web 界面
2. 点击 **设置** → **认证**
3. 使用 Tidal 账号登录
4. 完成授权

### 2. 开始下载音乐

认证完成后即可：
- 🔍 搜索音乐
- 📀 下载单曲、专辑、播放列表
- 🎵 选择音质（最高 24-bit 192kHz FLAC）

## 📂 数据存储

应用数据存储在：
- **配置目录**：/lzcapp/var/config
- **音乐库**：/lzcapp/var/music

下载的音乐文件将保存在音乐库目录中。

## 🔧 高级配置

如需配置 Lidarr、Plex 等集成，需要编辑应用配置文件或添加环境变量。

详细配置说明请参考：
- **DEPLOYMENT_SUMMARY.md** - 部署配置说明
- **README.md** - 完整使用说明

## ❓ 常见问题

### 应用无法访问

1. **检查启动状态**：
   ```bash
   lzc-cli app status xyz.mxue.tidarr
   ```

2. **查看日志**：
   ```bash
   lzc-cli app log xyz.mxue.tidarr
   ```

3. **等待镜像拉取**：
   首次启动需要拉取 Docker 镜像，请耐心等待 3-5 分钟

### 认证失败

- 确保使用官方 Tidal 账号
- 检查网络连接
- 尝试重新认证

### 下载速度慢

- 检查网络带宽
- 调整下载设置
- 选择不同音质

## 📚 相关文档

- **BUILD_REPORT.md** - 构建报告
- **README.md** - 完整使用说明
- **DEPLOYMENT_SUMMARY.md** - 部署配置说明
- **PUBLISH_GUIDE.md** - 发布指南

## ⚠️ 重要提示

1. **法律要求**：
   - 需要官方 Tidal 账号
   - 仅供教育目的和个人使用
   - 请遵守当地法律法规
   - 请支持正版音乐和本地艺术家

2. **存储空间**：
   - FLAC 文件较大（20-100MB/首）
   - 确保有足够的存储空间
   - 可定期清理不需要的文件

3. **网络要求**：
   - 需要能访问 Tidal 服务
   - 建议稳定网络连接

## 🎉 开始使用

访问 **https://tidarr.mxuexxmy.heiyu.space** 开始使用 Tidarr！

---

**安装时间**：2026-03-25
**应用版本**：1.0.0
**构建状态**：✅ 就绪

**Made with ❤️ for LazyCat Cloud**
