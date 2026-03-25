#!/bin/bash
# 使用开发模式导入 Tidarr 镜像

set -e

echo "🔧 使用开发模式导入 Tidarr 镜像"
echo "================================="
echo ""

IMAGE_FILE="tidarr-image.tar.gz"

if [ ! -f "$IMAGE_FILE" ]; then
    echo "❌ 找不到镜像文件: $IMAGE_FILE"
    exit 1
fi

echo "✅ 找到镜像文件: $IMAGE_FILE"
echo ""

echo "📝 开发模式导入步骤："
echo ""
echo "1. 进入开发环境（执行以下命令）："
echo "   lzc-cli project devshell"
echo ""
echo "2. 在另一个终端中，传输镜像文件："
echo "   scp -P 22222 $IMAGE_FILE box@<微服IP>:/tmp/"
echo ""
echo "3. 在开发环境中执行以下命令导入镜像："
cat << 'DEVSHELL_COMMANDS'

# 进入开发环境后会自动执行以下命令

# 解压镜像
echo "解压镜像文件..."
gunzip /tmp/tidarr-image.tar.gz

# 导入镜像
echo "导入镜像..."
docker load -i /tmp/tidarr-image.tar

# 验证镜像
echo "验证镜像..."
docker images | grep tidarr

# 清理临时文件
echo "清理临时文件..."
rm /tmp/tidarr-image.tar

echo "✅ 镜像导入完成！"
DEVSHELL_COMMANDS

echo ""
echo "4. 退出开发环境："
echo "   exit"
echo ""
echo "5. 重新安装应用："
echo "   lzc-cli app install tidarr.lpk"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "现在可以执行: lzc-cli project devshell"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
