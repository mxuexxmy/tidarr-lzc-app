#!/bin/bash
# 推送镜像到懒猫微服私有仓库

set -e

REGISTRY="dev.mxuexxmy.heiyu.space"

echo "📤 推送镜像到懒猫微服私有仓库"
echo "================================="
echo ""

echo "🔑 登录镜像仓库..."
echo "请输入登录凭证"
echo ""

docker login $REGISTRY

if [ $? -ne 0 ]; then
    echo "❌ 登录失败"
    exit 1
fi

echo ""
echo "✅ 登录成功"
echo ""

# 菜单选择
echo "请选择要推送的镜像："
echo "1) hello-world (约 5KB) - 测试用"
echo "2) alpine (约 7MB) - 小型 Linux"
echo "3) tidarr (约 220MB) - 完整应用"
echo ""
read -p "请输入选项 (1-3): " choice

case $choice in
    1)
        SOURCE_IMAGE="hello-world:latest"
        TARGET_NAME="tidarr-test"
        ;;
    2)
        SOURCE_IMAGE="alpine:latest"
        TARGET_NAME="tidarr-alpine"
        ;;
    3)
        SOURCE_IMAGE="cstaelen/tidarr:latest"
        TARGET_NAME="tidarr"
        ;;
    *)
        echo "❌ 无效选项"
        exit 1
        ;;
esac

TARGET_IMAGE="$REGISTRY/${TARGET_NAME}:latest"

echo ""
echo "📋 推送信息："
echo "  源镜像: $SOURCE_IMAGE"
echo "  目标镜像: $TARGET_IMAGE"
echo ""

# 拉取镜像（如果不存在）
if ! docker images | grep -q "$SOURCE_IMAGE"; then
    echo "📥 拉取源镜像..."
    docker pull "$SOURCE_IMAGE"
fi

# 重新标记镜像
echo "🏷️  重新标记镜像..."
docker tag "$SOURCE_IMAGE" "$TARGET_IMAGE"

# 推送镜像
echo "📤 推送镜像..."
docker push "$TARGET_IMAGE"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 推送成功！"
    echo ""
    echo "镜像地址: $TARGET_IMAGE"
    echo ""
    echo "下一步："
    echo "1. 修改 lzc-manifest.yml 中的镜像地址为："
    echo "   image: $TARGET_IMAGE"
    echo ""
    echo "2. 重新构建 LPK："
    echo "   lzc-cli project build -o tidarr.lpk"
    echo ""
    echo "3. 安装应用："
    echo "   lzc-cli app install tidarr.lpk"
else
    echo "❌ 推送失败"
    exit 1
fi
