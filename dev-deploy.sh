#!/bin/bash
# Tidarr 开发模式快速启动脚本

set -e

echo "🔧 Tidarr 开发模式部署"
echo "======================"
echo ""

# 检查镜像文件
if [ ! -f "tidarr-image.tar.gz" ]; then
    echo "❌ 找不到镜像文件: tidarr-image.tar.gz"
    echo "请先运行: ./download-image.sh"
    exit 1
fi

# 检查 LPK 包
if [ ! -f "tidarr.lpk" ]; then
    echo "❌ 找不到 LPK 包: tidarr.lpk"
    echo "正在构建..."
    lzc-cli project build -o tidarr.lpk
fi

echo "✅ 所需文件已准备"
echo ""

# 获取微服设备 IP
echo "📝 请输入微服设备的 IP 地址："
read -r DEVICE_IP

if [ -z "$DEVICE_IP" ]; then
    echo "❌ IP 地址不能为空"
    exit 1
fi

echo ""
echo "📤 第一步：传输镜像到微服设备..."
echo "目标: $DEVICE_IP"
echo ""

scp -P 22222 tidarr-image.tar.gz box@$DEVICE_IP:/tmp/

if [ $? -ne 0 ]; then
    echo "❌ 传输失败"
    echo "请检查："
    echo "  1. 微服设备 IP 地址是否正确"
    echo "  2. 微服设备是否开机"
    echo "  3. 网络连接是否正常"
    exit 1
fi

echo "✅ 传输成功"
echo ""

echo "🔧 第二步：进入开发环境并导入镜像..."
echo ""
echo "请在新打开的 devshell 中执行以下命令："
echo ""
cat << 'DEVCOMMANDS'
# 解压镜像
gunzip /tmp/tidarr-image.tar.gz

# 导入镜像
docker load -i /tmp/tidarr-image.tar

# 验证镜像
docker images | grep tidarr

# 清理临时文件
rm /tmp/tidarr-image.tar

# 退出开发环境
exit
DEVCOMMANDS

echo ""
echo "按回车键继续..."
read

echo ""
echo "🚀 第三步：启动开发环境..."
echo ""

lzc-cli project devshell

echo ""
echo "✅ 开发环境已退出"
echo ""

echo "📦 第四步：安装应用..."
echo ""

lzc-cli app install tidarr.lpk

echo ""
echo "🎉 部署完成！"
echo ""
echo "访问地址：https://tidarr.mxuexxmy.heiyu.space"
echo ""
echo "查看状态："
echo "  lzc-cli app status xyz.mxue.tidarr"
echo ""
echo "查看日志："
echo "  lzc-cli app log xyz.mxue.tidarr"
echo ""
