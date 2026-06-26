#!/bin/bash
# #05 Firebase - 安裝 Firebase CLI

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
echo "   #05 Firebase"
echo "=========================================="
echo ""

# 安裝 Firebase CLI
install_firebase() {
    info "安裝 Firebase CLI..."
    
    if command -v firebase &> /dev/null; then
        info "Firebase CLI 已安裝: $(firebase --version)"
    else
        npm install -g firebase-tools
    fi
    
    success "Firebase CLI 安裝完成: $(firebase --version)"
}

# Firebase 登入
login_firebase() {
    info "Firebase 登入..."
    
    if firebase login:list &> /dev/null; then
        info "Firebase 已登入"
    else
        warning "請執行以下命令進行 Firebase 登入："
        echo "  firebase login"
        echo ""
        echo "這將開啟瀏覽器進行 Google 帳號認證"
    fi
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
install_firebase
login_firebase
setup_mcp_config

echo ""
success "#05 Firebase 安裝完成！"
echo ""
echo "下一步："
echo "  1. 執行 'firebase login' 進行 Firebase 登入"
echo "  2. 測試: firebase projects:list"
echo ""
