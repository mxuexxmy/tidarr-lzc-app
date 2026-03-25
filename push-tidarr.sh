#!/bin/bash
# 快速推送 Tidarr 镜像到私有仓库

set -e

REGISTRY="dev.mxuexxmy.heiyu.space"
IMAGE_NAME="tidarr"
SOURCE_IMAGE="cstaelen/tidarr:latest"
TARGET_IMAGE="${REGISTRY}/${IMAGE_NAME}:latest"

echo "📤 推送 Tidarr 镜像到私有仓库"
echo "================================="
echo ""

echo "目标仓库: $REGISTRY"
echo "镜像名称: $IMAGE_NAME"
echo "源镜像: $SOURCE_IMAGE"
echo "目标镜像: $TARGET_IMAGE"
echo ""

# 检查源镜像是否存在
if ! docker images | grep -q "cstaelen/tidarr"; then
    echo "❌ 源镜像不存在，正在拉取..."
    docker pull "$SOURCE_IMAGE"
fi

echo "✅ 源镜像已准备"
echo ""

echo "🔑 第一步：登录私有仓库"
echo "----------------------"
echo "请输入您的用户名和密码"
echo ""

docker login "$REGISTRY"

if [ $? -ne 0 ]; then
    echo "❌ 登录失败，请检查凭证"
    exit 1
fi

echo ""
echo "✅ 登录成功"
echo ""

echo "🏷️  第二步：标记镜像"
echo "--------------------"
docker tag "$SOURCE_IMAGE" "$TARGET_IMAGE"
echo "✅ 镜像已标记: $TARGET_IMAGE"
echo ""

echo "📤 第三步：推送镜像"
echo "--------------------"
echo "正在推送，这可能需要几分钟..."
echo ""

docker push "$TARGET_IMAGE"

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 推送成功！"
    echo ""
    echo "镜像地址："
    echo "  $TARGET_IMAGE"
    echo ""
    echo "现在需要在 lzc-manifest.yml 中更新镜像地址："
    echo ""
    echo "修改前："
    echo "  image: cstaelen/tidarr:latest"
    echo ""
    echo "修改后："
    echo "  image: $TARGET_IMAGE"
    echo ""
    echo "然后重新构建和安装："
    echo "  lzc-cli project build -o tidarr.lpk"
    echo "  lzc-cli app install tidarr.lpk"
    echo ""
else
    echo "❌ 推送失败"
    exit 1
fi
