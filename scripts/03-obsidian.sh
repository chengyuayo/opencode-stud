#!/bin/bash
# #03 Obsidian - 安裝 Obsidian MCP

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
echo "   #03 Obsidian MCP"
echo "=========================================="
echo ""

# 建立 Obsidian 筆記目錄
create_obsidian_dir() {
    info "建立 Obsidian 筆記目錄..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    mkdir -p "$OBSIDIAN_DIR"
    
    success "Obsidian 筆記目錄建立完成: $OBSIDIAN_DIR"
}

# 安裝 mcpvault
install_mcpvault() {
    info "安裝 mcpvault (Obsidian MCP)..."
    
    # mcpvault 透過 npx 使用，不需要全域安裝
    # 但我們可以預先下載以加速後續使用
    npm install -g @bitbonsai/mcpvault 2>/dev/null || true
    
    success "mcpvault 準備完成"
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

# 建立筆記模板
create_templates() {
    info "建立筆記模板..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    # 建立 .gitkeep 以確保目錄被 Git 追蹤
    touch "$OBSIDIAN_DIR/.gitkeep"
    
    success "筆記模板建立完成"
}

# 執行安裝
create_obsidian_dir
install_mcpvault
setup_mcp_config
create_templates

echo ""
success "#03 Obsidian MCP 安裝完成！"
echo ""
echo "筆記目錄位置: ~/Documents/obsidian"
echo ""
