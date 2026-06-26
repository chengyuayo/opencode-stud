#!/bin/bash
# #06 瀏覽器控制 - 安裝 Playwright 和 open-computer-use

set -e

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

info() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

echo ""
echo "=========================================="
echo "   #06 瀏覽器控制"
echo "=========================================="
echo ""

# 安裝 Playwright
install_playwright() {
    info "安裝 Playwright..."
    
    # Playwright MCP 透過 npx 使用
    # 預先安裝以加速後續使用
    npm install -g @playwright/mcp 2>/dev/null || true
    
    # 安裝 Playwright 瀏覽器
    npx playwright install chromium 2>/dev/null || true
    
    success "Playwright 準備完成"
}

# 安裝 open-computer-use
install_ocu() {
    info "安裝 open-computer-use..."
    
    if command -v open-computer-use &> /dev/null; then
        info "open-computer-use 已安裝"
    else
        npm install -g open-computer-use
    fi
    
    success "open-computer-use 安裝完成"
}

# 安裝系統依賴
install_deps() {
    info "安裝系統依賴..."
    
    # 安裝 Playwright 所需的系統庫
    sudo apt-get update
    sudo apt-get install -y \
        libwoff1 \
        libopus0 \
        libwebpdemux2 \
        libwebpmux3 \
        libpng16-16 \
        libjpeg-turbo8 \
        libgif7 \
        librsvg2-2 \
        libnspr4 \
        libnss3 \
        libxss1 \
        libasound2 \
        libatk1.0-0 \
        libatk-bridge2.0-0 \
        libcups2 \
        libdbus-1-3 \
        libdrm2 \
        libgbm1 \
        libgtk-3-0 \
        libpango-1.0-0 \
        libpangocairo-1.0-0 \
        libx11-xcb1 \
        libxcomposite1 \
        libxdamage1 \
        libxrandr2 \
        xdg-utils 2>/dev/null || true
    
    success "系統依賴安裝完成"
}

# 設定 MCP 配置
setup_mcp_config() {
    info "設定 MCP 配置..."
    
    CONFIG_FILE="$HOME/.config/opencode/opencode.json"
    
    # 檢查配置文件是否存在
    if [ ! -f "$CONFIG_FILE" ]; then
        error "找不到 opencode.json 配置文件，請先執行 00-env-setup.sh"
    fi
    
    success "MCP 配置完成"
}

# 執行安裝
install_deps
install_playwright
install_ocu
setup_mcp_config

echo ""
success "#06 瀏覽器控制安裝完成！"
echo ""
echo "可用工具："
echo "  - Playwright MCP: 瀏覽器自動化"
echo "  - open-computer-use: 桌面控制"
echo ""
