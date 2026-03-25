#!/bin/bash
# Tidarr LPK 快速构建脚本

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "🎵 Tidarr LPK 构建脚本"
echo "====================="
echo ""

# 检查必要的文件
echo "📋 检查必要文件..."
required_files=(
    "lzc-manifest.yml"
    "lzc-icon.png"
    "lzc-build.yml"
    "build.sh"
)

for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✅ $file"
    else
        echo "  ❌ $file (缺失)"
        exit 1
    fi
done

echo ""
echo "📦 构建 LPK 包..."

# 创建 dist 目录
mkdir -p dist

# 使用懒猫微服 CLI 构建
if command -v lzc-cli &> /dev/null; then
    echo "使用 lzc-cli 构建..."
    lzc-cli project build -o tidarr.lpk
    echo ""
    echo "✅ 构建完成！"
    echo "📄 输出文件：tidarr.lpk"

    # 显示文件信息
    if [ -f "tidarr.lpk" ]; then
        echo "📊 文件大小：$(ls -lh tidarr.lpk | awk '{print $5}')"
        echo ""
        echo "📝 LPK 内容："
        unzip -l tidarr.lpk
    fi
else
    echo "⚠️  未找到 lzc-cli 工具"
    echo "请先安装懒猫微服 CLI 工具"
    exit 1
fi

echo ""
echo "🎉 构建成功！"
echo ""
echo "下一步："
echo "  1. 测试安装：lzc-cli app install tidarr.lpk"
echo "  2. 启动应用：lzc-cli app start tidarr"
echo "  3. 查看日志：lzc-cli app logs tidarr"
