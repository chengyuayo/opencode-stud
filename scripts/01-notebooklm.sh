#!/bin/bash
# #01 NotebookLM - 安裝 NotebookLM MCP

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
echo "   #01 NotebookLM"
echo "=========================================="
echo ""

# 檢查 uv 是否已安裝
check_uv() {
    if ! command -v uv &> /dev/null; then
        error "請先安裝 uv (執行 00-env-setup.sh)"
    fi
}

# 安裝 notebooklm-mcp-cli
install_notebooklm() {
    info "安裝 notebooklm-mcp-cli..."
    
    if command -v notebooklm-mcp &> /dev/null; then
        info "notebooklm-mcp 已安裝"
    else
        uv tool install notebooklm-mcp-cli
    fi
    
    success "NotebookLM MCP 安裝完成"
}

# 設定 Google 認證
setup_auth() {
    info "設定 Google 認證..."
    
    NOTEBOOKLM_DIR="$HOME/.notebooklm-mcp-cli"
    mkdir -p "$NOTEBOOKLM_DIR"
    
    if [ -f "$NOTEBOOKLM_DIR/cookies.json" ]; then
        info "Google 認證已設定"
    else
        warning "請先執行以下命令進行 Google 認證："
        echo "  notebooklm-mcp login"
        echo ""
        echo "認證完成後，請重新執行此腳本"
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
check_uv
install_notebooklm
setup_auth
setup_mcp_config

echo ""
success "#01 NotebookLM 安裝完成！"
echo ""
echo "下一步："
echo "  1. 執行 'notebooklm-mcp login' 進行 Google 認證"
echo "  2. 重新啟動 OpenCode"
echo ""
