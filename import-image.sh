#!/bin/bash
# Tidarr 镜像导入到微服设备脚本

set -e

IMAGE_FILE="tidarr-image.tar.gz"
REMOTE_USER="box"
REMOTE_PORT="22222"
REMOTE_PATH="/tmp"

echo "🐳 Tidarr 镜像导入到微服设备"
echo "================================"
echo ""

# 检查文件是否存在
if [ ! -f "$IMAGE_FILE" ]; then
    echo "❌ 错误：找不到文件 $IMAGE_FILE"
    echo "请先运行下载脚本或手动下载镜像"
    exit 1
fi

echo "✅ 找到镜像文件: $IMAGE_FILE"
FILE_SIZE=$(ls -lh "$IMAGE_FILE" | awk '{print $5}')
echo "   文件大小: $FILE_SIZE"
echo ""

# 获取微服设备 IP
if [ -z "$1" ]; then
    echo "📝 请输入微服设备的 IP 地址："
    read -r DEVICE_IP
else
    DEVICE_IP=$1
fi

if [ -z "$DEVICE_IP" ]; then
    echo "❌ 错误：IP 地址不能为空"
    exit 1
fi

echo ""
echo "📤 正在传输镜像到微服设备..."
echo "   目标: $REMOTE_USER@$DEVICE_IP:$REMOTE_PATH"
echo "   这可能需要几分钟（文件大小: $FILE_SIZE）"
echo ""

# 传输文件
scp -P "$REMOTE_PORT" "$IMAGE_FILE" "$REMOTE_USER@$DEVICE_IP:$REMOTE_PATH/"

if [ $? -ne 0 ]; then
    echo "❌ 传输失败"
    echo "请检查："
    echo "  1. 微服设备 IP 地址是否正确"
    echo "  2. 微服设备是否开机"
    echo "  3. 网络连接是否正常"
    exit 1
fi

echo ""
echo "✅ 传输成功"
echo ""

# 在远程设备上导入镜像
echo "📥 正在导入镜像到微服设备..."
echo ""

ssh -p "$REMOTE_PORT" "$REMOTE_USER@$DEVICE_IP" << 'ENDSSH'
set -e

echo "解压镜像文件..."
gunzip /tmp/tidarr-image.tar.gz

echo "导入镜像..."
docker load -i /tmp/tidarr-image.tar

echo ""
echo "验证镜像..."
docker images | grep tidarr

echo ""
echo "清理临时文件..."
rm /tmp/tidarr-image.tar

echo "✅ 镜像导入成功！"
ENDSSH

if [ $? -ne 0 ]; then
    echo "❌ 导入失败"
    exit 1
fi

echo ""
echo "🎉 镜像导入完成！"
echo ""
echo "下一步："
echo "  lzc-cli app install tidarr.lpk"
echo ""
