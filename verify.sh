#!/bin/bash
# Tidarr LPK 项目验证脚本

echo "🎵 Tidarr LPK 项目验证"
echo "======================"
echo ""

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查项目文件
echo "📋 检查项目文件..."
echo ""

check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✅${NC} $1"
        return 0
    else
        echo -e "${RED}❌${NC} $1 (缺失)"
        return 1
    fi
}

# 必需文件
required_files=(
    "lzc-manifest.yml"
    "lzc-icon.png"
    "lzc-build.yml"
    "build.sh"
    "build-lpk.sh"
    "README.md"
    "CHANGELOG.md"
    "PUBLISH_GUIDE.md"
    "DEPLOYMENT_SUMMARY.md"
    ".gitignore"
)

all_good=true
for file in "${required_files[@]}"; do
    if ! check_file "$file"; then
        all_good=false
    fi
done

echo ""

# 检查图标规格
echo "🎨 检查图标规格..."
if [ -f "lzc-icon.png" ]; then
    size=$(file lzc-icon.png | grep -oP '\d+ x \d+' || echo "未知")
    filesize=$(ls -lh lzc-icon.png | awk '{print $5}')
    echo -e "  尺寸: ${GREEN}$size${NC}"
    echo -e "  大小: ${GREEN}$filesize${NC}"

    if [ $(stat -f%z lzc-icon.png 2>/dev/null || stat -c%s lzc-icon.png) -lt 204800 ]; then
        echo -e "  状态: ${GREEN}✅ 符合 < 200KB 要求${NC}"
    else
        echo -e "  状态: ${RED}❌ 超过 200KB${NC}"
        all_good=false
    fi
fi

echo ""

# 验证 manifest 语法
echo "📝 验证 manifest.yml..."
if [ -f "lzc-manifest.yml" ]; then
    if grep -q "lzc-sdk-version" lzc-manifest.yml && \
       grep -q "name:" lzc-manifest.yml && \
       grep -q "package:" lzc-manifest.yml && \
       grep -q "version:" lzc-manifest.yml && \
       grep -q "services:" lzc-manifest.yml; then
        echo -e "${GREEN}✅${NC} manifest.yml 结构正确"
    else
        echo -e "${RED}❌${NC} manifest.yml 结构不完整"
        all_good=false
    fi
fi

echo ""

# 检查可执行权限
echo "🔐 检查脚本权限..."
scripts=("build.sh" "build-lpk.sh")
for script in "${scripts[@]}"; do
    if [ -x "$script" ]; then
        echo -e "${GREEN}✅${NC} $script (可执行)"
    else
        echo -e "${YELLOW}⚠️${NC}  $script (不可执行)"
        chmod +x "$script"
        echo -e "  ${GREEN}→ 已设置可执行权限${NC}"
    fi
done

echo ""

# 检查构建工具
echo "🛠️  检查构建环境..."
if command -v lzc-cli &> /dev/null; then
    echo -e "${GREEN}✅${NC} lzc-cli 已安装"
    lzc-cli --version 2>/dev/null || echo "  版本: 未知"
else
    echo -e "${YELLOW}⚠️${NC}  lzc-cli 未安装"
    echo "  请先安装懒猫微服 CLI 工具"
fi

if command -v python3 &> /dev/null; then
    echo -e "${GREEN}✅${NC} python3 已安装"
else
    echo -e "${YELLOW}⚠️${NC}  python3 未安装（创建图标时需要）"
fi

echo ""

# 项目信息
echo "📊 项目信息..."
echo "  项目名称: $(grep '^name:' lzc-manifest.yml | awk '{print $2}')"
echo "  包名: $(grep '^package:' lzc-manifest.yml | awk '{print $2}')"
echo "  版本: $(grep '^version:' lzc-manifest.yml | awk '{print $2}')"
echo "  镜像: $(grep 'image:' lzc-manifest.yml | awk '{print $2}')"
echo "  端口: $(grep -oP '8484' lzc-manifest.yml | head -1)"

echo ""

# 总结
echo "======================"
if [ "$all_good" = true ]; then
    echo -e "${GREEN}✅ 所有检查通过！${NC}"
    echo ""
    echo "下一步："
    echo "  1. 构建 LPK: ./build-lpk.sh"
    echo "  2. 测试安装: lzc-cli app install tidarr.lpk"
    echo "  3. 启动应用: lzc-cli app start tidarr"
else
    echo -e "${RED}❌ 发现问题，请修复后重试${NC}"
    exit 1
fi

echo ""
echo "🎉 验证完成！"
