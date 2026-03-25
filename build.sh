#!/bin/sh
# Tidarr LPK 构建脚本

set -e

echo "📦 开始构建 Tidarr LPK 应用..."

# 创建必要的目录
mkdir -p dist

echo "✅ 构建准备完成"
echo "📝 提示：使用 lzc-cli project build -o tidarr.lpk 进行打包"
