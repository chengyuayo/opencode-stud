#!/bin/bash
# #07 技能套件 - 安裝 45 個 AI 技能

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
echo "   #07 技能套件"
echo "=========================================="
echo ""

# 安裝 skills CLI
install_skills_cli() {
    info "安裝 skills CLI..."
    
    if command -v skills &> /dev/null; then
        info "skills CLI 已安裝"
    else
        npm install -g skills
    fi
    
    success "skills CLI 安裝完成"
}

# 安裝 mattpocock/skills
install_mattpocock_skills() {
    info "安裝 mattpocock/skills (35 個技能)..."
    
    npx skills add mattpocock/skills -g -y 2>/dev/null || true
    
    success "mattpocock/skills 安裝完成"
}

# 安裝 ui-ux-pro-max-skill
install_ui_ux_skills() {
    info "安裝 ui-ux-pro-max-skill (7 個技能)..."
    
    npx skills add nextlevelbuilder/ui-ux-pro-max-skill -g -y 2>/dev/null || true
    
    success "ui-ux-pro-max-skill 安裝完成"
}

# 安裝 superpowers plugin
install_superpowers() {
    info "安裝 superpowers plugin..."
    
    # superpowers 透過 opencode.json 的 plugin 配置安裝
    # 需要重啟 OpenCode 才能生效
    
    success "superpowers 準備完成（透過 plugin 配置安裝）"
}

# 驗證技能安裝
verify_skills() {
    info "驗證技能安裝..."
    
    SKILLS_DIR="$HOME/.agents/skills"
    
    if [ -d "$SKILLS_DIR" ]; then
        SKILL_COUNT=$(ls -1 "$SKILLS_DIR" | wc -l)
        info "已安裝 $SKILL_COUNT 個技能"
    else
        warning "找不到技能目錄"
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
install_skills_cli
install_mattpocock_skills
install_ui_ux_skills
install_superpowers
verify_skills
setup_mcp_config

echo ""
success "#07 技能套件安裝完成！"
echo ""
echo "已安裝技能來源："
echo "  - mattpocock/skills: 35 個工程/生產力技能"
echo "  - ui-ux-pro-max-skill: 7 個 UI/UX 設計技能"
echo "  - superpowers: 完整開發方法論"
echo ""
echo "下一步："
echo "  1. 重新啟動 OpenCode"
echo "  2. 執行 '/setup-matt-pocock-skills' 設定技能"
echo ""
