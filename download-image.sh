#!/bin/bash
# Tidarr 镜像下载脚本

set -e

IMAGE_NAME="cstaelen/tidarr:latest"
OUTPUT_FILE="tidarr-image.tar"

echo "🐳 Tidarr 镜像下载脚本"
echo "====================="
echo ""

# 检查 Docker 是否可用
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装或未运行"
    echo "请先安装并启动 Docker"
    exit 1
fi

echo "✅ Docker 已安装"
echo ""

# 拉取镜像
echo "📥 正在拉取镜像: $IMAGE_NAME"
echo "这可能需要几分钟时间（镜像大小约 200-300MB）"
echo ""

docker pull "$IMAGE_NAME"

if [ $? -eq 0 ]; then
    echo "✅ 镜像拉取成功"
else
    echo "❌ 镜像拉取失败"
    exit 1
fi

echo ""

# 保存镜像
echo "💾 正在保存镜像到: $OUTPUT_FILE"
docker save "$IMAGE_NAME" -o "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    echo "✅ 镜像保存成功"
else
    echo "❌ 镜像保存失败"
    exit 1
fi

echo ""

# 显示文件信息
FILE_SIZE=$(ls -lh "$OUTPUT_FILE" | awk '{print $5}')
echo "📊 文件信息："
echo "  文件名: $OUTPUT_FILE"
echo "  文件大小: $FILE_SIZE"
echo ""

# 询问是否压缩
read -p "是否压缩文件？可以减小约 50-70% 的大小 (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗜️  正在压缩文件..."
    gzip "$OUTPUT_FILE"
    if [ $? -eq 0 ]; then
        COMPRESSED_FILE="${OUTPUT_FILE}.gz"
        COMPRESSED_SIZE=$(ls -lh "$COMPRESSED_FILE" | awk '{print $5}')
        echo "✅ 压缩完成"
        echo "  压缩文件: $COMPRESSED_FILE"
        echo "  压缩后大小: $COMPRESSED_SIZE"
    else
        echo "❌ 压缩失败"
    fi
fi

echo ""
echo "🎉 镜像准备完成！"
echo ""
echo "下一步："
echo "  1. 将镜像文件传输到微服设备："
echo "     scp -P 22222 $OUTPUT_FILE*.gz* box@<微服IP>:/tmp/"
echo ""
echo "  2. SSH 登录微服设备并导入镜像："
echo "     ssh -p 22222 box@<微服IP>"
echo "     gunzip /tmp/$OUTPUT_FILE.gz  # 如果压缩了"
echo "     docker load -i /tmp/$OUTPUT_FILE"
echo ""
echo "  3. 重新安装应用："
echo "     lzc-cli app install tidarr.lpk"
