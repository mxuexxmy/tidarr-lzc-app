# Tidarr 镜像拉取问题解决方案

## 问题描述

应用安装时出现镜像拉取失败错误：
```
pull image failed:can't pull image, [lpk] pull image: cstaelen/tidarr:latest
[cstaelen/tidarr:latest] Error response from daemon: Get "https://registry-1.docker.io/v2/": EOF
```

**原因**：懒猫微服设备无法访问 Docker Hub (registry-1.docker.io)

## 解决方案

### 方案一：配置 Docker 镜像加速器（推荐）

#### 1. SSH 登录到微服设备

```bash
ssh -p 22222 box@<微服设备IP>
```

#### 2. 配置 Docker 镜像加速器

编辑 Docker 配置文件：

```bash
sudo mkdir -p /etc/docker
sudo vi /etc/docker/daemon.json
```

添加以下内容（使用阿里云镜像加速）：

```json
{
  "registry-mirrors": [
    "https://docker.mirrors.ustc.edu.cn",
    "https://hub-mirror.c.163.com",
    "https://mirror.ccs.tencentyun.com"
  ]
}
```

#### 3. 重启 Docker 服务

```bash
sudo systemctl daemon-reload
sudo systemctl restart docker
```

#### 4. 验证配置

```bash
docker info | grep -A 10 "Registry Mirrors"
```

#### 5. 重新安装应用

```bash
# 退出 SSH
exit

# 在本地重新安装
lzc-cli app uninstall xyz.mxue.tidarr
lzc-cli app install tidarr.lpk
```

---

### 方案二：手动导入镜像

#### 步骤 1：在有 Docker 环境的机器上下载镜像

在能访问 Docker Hub 的机器上执行：

```bash
# 拉取镜像
docker pull cstaelen/tidarr:latest

# 保存为 tar 文件
docker save cstaelen/tidarr:latest -o tidarr-image.tar

# 压缩（可选）
gzip tidarr-image.tar
```

#### 步骤 2：传输到微服设备

```bash
# 使用 scp 传输
scp -P 22222 tidarr-image.tar.gz box@<微服设备IP>:/tmp/

# 或使用 USB 设备拷贝
```

#### 步骤 3：在微服设备上导入镜像

SSH 登录到微服设备：

```bash
ssh -p 22222 box@<微服设备IP>

# 解压（如果压缩了）
gunzip /tmp/tidarr-image.tar.gz

# 导入镜像
docker load -i /tmp/tidarr-image.tar

# 验证镜像
docker images | grep tidarr

# 清理临时文件
rm /tmp/tidarr-image.tar
```

#### 步骤 4：重新安装应用

```bash
# 退出 SSH
exit

# 在本地重新安装
lzc-cli app uninstall xyz.mxue.tidarr
lzc-cli app install tidarr.lpk
```

---

### 方案三：配置 HTTP 代理

如果微服设备可以通过代理访问互联网：

#### 1. SSH 登录到微服设备

```bash
ssh -p 22222 box@<微服设备IP>
```

#### 2. 配置 Docker 代理

创建 systemd 目录：

```bash
sudo mkdir -p /etc/systemd/system/docker.service.d
```

创建代理配置文件：

```bash
sudo vi /etc/systemd/system/docker.service.d/http-proxy.conf
```

添加以下内容：

```ini
[Service]
Environment="HTTP_PROXY=http://proxy.example.com:8080"
Environment="HTTPS_PROXY=http://proxy.example.com:8080"
Environment="NO_PROXY=localhost,127.0.0.1"
```

#### 3. 重启 Docker

```bash
sudo systemctl daemon-reload
sudo systemctl restart docker
```

#### 4. 验证代理配置

```bash
systemctl show --property=Environment docker
```

#### 5. 重新安装应用

```bash
exit
lzc-cli app uninstall xyz.mxue.tidarr
lzc-cli app install tidarr.lpk
```

---

### 方案四：使用懒猫微服私有镜像仓库（如果有）

如果有可用的私有镜像仓库：

#### 1. 拉取并重新标记镜像

```bash
# 在有 Docker 的机器上
docker pull cstaelen/tidarr:latest
docker tag cstaelen/tidarr:latest <私有仓库地址>/tidarr:latest
docker push <私有仓库地址>/tidarr:latest
```

#### 2. 修改 manifest.yml

编辑 `lzc-manifest.yml`，将镜像地址改为私有仓库：

```yaml
services:
  tidarr:
    image: <私有仓库地址>/tidarr:latest
```

#### 3. 重新构建和安装

```bash
lzc-cli project build -o tidarr.lpk
lzc-cli app install tidarr.lpk
```

---

## 推荐方案

**对于中国大陆用户**，推荐使用**方案一（配置镜像加速器）**，原因：
- ✅ 配置简单，一次配置永久有效
- ✅ 速度快，使用国内镜像源
- ✅ 对所有应用都有效

**对于有网络隔离的环境**，推荐使用**方案二（手动导入镜像）**，原因：
- ✅ 不依赖外部网络
- ✅ 更加稳定可控
- ✅ 适合离线环境

---

## 验证安装

安装完成后，验证应用状态：

```bash
# 查看应用状态
lzc-cli app status xyz.mxue.tidarr

# 查看应用日志
lzc-cli app log xyz.mxue.tidarr
```

访问应用：
```
https://tidarr.mxuexxmy.heiyu.space
```

---

## 常见问题

### Q: 镜像加速器配置后还是拉取失败？

A: 尝试更换其他镜像源，或者组合使用多个镜像源。

### Q: 手动导入镜像后应用还是无法启动？

A: 检查镜像名称是否匹配，确保 manifest.yml 中的镜像名称与导入的镜像名称完全一致。

### Q: 如何查看 Docker 是否正确配置了镜像源？

A: 使用 `docker info | grep -A 10 "Registry Mirrors"` 命令查看。

### Q: 镜像很大，传输很慢怎么办？

A: 可以使用 `split` 命令分割文件，分批传输，然后在目标机上合并：

```bash
# 分割
split -b 100M tidarr-image.tar tidarr-image.tar.part

# 合并
cat tidarr-image.tar.part* > tidarr-image.tar
```

---

## 相关资源

- [Docker 镜像加速器](https://docs.docker.com/registry/recipes/mirror/)
- [阿里云容器镜像服务](https://cr.console.aliyun.com/)
- [中科大 Docker 镜像源](https://mirrors.ustc.edu.cn/help/dockerhub.html)

---

**最后更新**: 2026-03-25
