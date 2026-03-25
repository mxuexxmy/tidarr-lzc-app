# Tidarr LPK 发布指南

## 发布前检查清单

- [x] Manifest 配置完整
- [x] 应用图标已创建（lzc-icon.png）
- [x] 构建脚本已配置（build.sh）
- [x] 构建配置已设置（lzc-build.yml）
- [x] README.md 文档完整
- [x] CHANGELOG.md 更新日志
- [x] 多语言支持（中文、英文）

## 构建 LPK 包

### 使用懒猫微服 CLI

```bash
# 在项目目录执行
lzc-cli project build -o tidarr.lpk
```

### 验证 LPK 包

```bash
# 查看包内容
unzip -l tidarr.lpk

# 解压检查
unzip -q tidarr.lpk -d test_dist
ls -la test_dist/
```

## 发布到应用商店

1. 准备应用商店截图（appstore-images/）
   - 建议尺寸：1920x1080
   - 展示主要功能界面
   - 至少 3 张截图

2. 准备应用描述
   - 中文描述
   - 英文描述
   - 功能特性列表

3. 提交审核
   - 上传 LPK 文件
   - 上传应用图标
   - 上传应用截图
   - 填写应用信息

## 应用信息

- **应用名称**：Tidarr 音乐下载器
- **包名**：xyz.mxue.tidarr
- **版本**：1.0.0
- **作者**：cstaelen
- **许可证**：MIT
- **主页**：https://github.com/cstaelen/tidarr

## 注意事项

⚠️ **重要提示**：

1. **法律声明**：
   - 需要官方 Tidal 账号
   - 仅供教育目的和个人使用
   - 应用描述中必须包含免责声明

2. **配置要求**：
   - 首次使用需要 Tidal 账号认证
   - 建议配置足够的存储空间用于音乐文件
   - 可选集成 Lidarr、Plex 等服务

3. **网络要求**：
   - 需要能够访问 Tidal 服务
   - 下载大量音乐时建议稳定网络

## 测试清单

- [ ] LPK 包能正常构建
- [ ] 应用能正常安装
- [ ] Web 界面能正常访问
- [ ] Tidal 账号认证功能正常
- [ ] 音乐下载功能正常
- [ ] 数据持久化正常
- [ ] 多实例部署正常

## 相关链接

- [Tidarr GitHub](https://github.com/cstaelen/tidarr)
- [Docker Hub](https://hub.docker.com/r/cstaelen/tidarr)
- [懒猫微服文档](https://docs.lazycat.cloud)
