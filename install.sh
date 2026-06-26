#!/bin/bash
# OpenCode 懶人包 - 一鍵安裝腳本
# 使用方法: curl -fsSL https://raw.githubusercontent.com/chengyuayo/opencode-stud/main/install.sh | bash

set -e

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 輔助函數
info() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# 檢查是否為 root 用戶
check_root() {
    if [ "$EUID" -eq 0 ]; then
        warning "請勿使用 root 用戶執行此腳本"
        read -p "是否繼續？(y/N): " confirm
        if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
            exit 1
        fi
    fi
}

# 檢查作業系統
check_os() {
    if [[ "$OSTYPE" != "linux-gnu"* ]]; then
        error "此腳本僅支援 Linux 系統"
    fi
    info "作業系統: $(lsb_release -d 2>/dev/null | cut -f2 || echo 'Unknown')"
}

# 安裝 Node.js
install_nodejs() {
    info "安裝 Node.js..."
    
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node -v)
        info "Node.js 已安裝: $NODE_VERSION"
    else
        # 安裝 nvm
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
        export NVM_DIR="$HOME/.nvm"
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
        
        # 安裝 Node.js 22
        nvm install 22
        nvm use 22
        nvm alias default 22
    fi
    
    success "Node.js 安裝完成: $(node -v)"
}

# 安裝 OpenCode
install_opencode() {
    info "安裝 OpenCode..."
    
    if command -v opencode &> /dev/null; then
        info "OpenCode 已安裝: $(opencode --version)"
    else
        curl -fsSL https://opencode.ai/install | bash
    fi
    
    success "OpenCode 安裝完成: $(opencode --version)"
}

# 安裝 uv
install_uv() {
    info "安裝 uv..."
    
    if command -v uv &> /dev/null; then
        info "uv 已安裝: $(uv --version)"
    else
        curl -LsSf https://astral.sh/uv/install.sh | sh
        
        # 設定 PATH
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
        export PATH="$HOME/.local/bin:$PATH"
    fi
    
    success "uv 安裝完成: $(uv --version)"
}

# 安裝 NotebookLM MCP
install_notebooklm() {
    info "安裝 NotebookLM MCP..."
    
    if command -v notebooklm-mcp &> /dev/null; then
        info "notebooklm-mcp 已安裝"
    else
        uv tool install notebooklm-mcp-cli
    fi
    
    success "NotebookLM MCP 安裝完成"
}

# 安裝 GitHub CLI
install_github() {
    info "安裝 GitHub CLI..."
    
    if command -v gh &> /dev/null; then
        info "GitHub CLI 已安裝: $(gh --version | head -n1)"
    else
        # 安裝 gnupg 和 curl
        sudo apt-get update
        sudo apt-get install -y gnupg curl
        
        # 新增 GitHub CLI 倉庫
        curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
        sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
        echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
        
        sudo apt-get update
        sudo apt-get install -y gh
    fi
    
    success "GitHub CLI 安裝完成: $(gh --version | head -n1)"
}

# 安裝 Obsidian MCP
install_obsidian() {
    info "安裝 Obsidian MCP (mcpvault)..."
    
    # mcpvault 透過 npx 使用，不需要全域安裝
    success "Obsidian MCP 準備完成（透過 npx 使用）"
}

# 安裝 Firebase
install_firebase() {
    info "安裝 Firebase..."
    
    if command -v firebase &> /dev/null; then
        info "Firebase 已安裝: $(firebase --version)"
    else
        npm install -g firebase-tools
    fi
    
    success "Firebase 安裝完成"
}

# 安裝 Playwright
install_playwright() {
    info "安裝 Playwright..."
    
    # Playwright 透過 npx 使用
    success "Playwright 準備完成（透過 npx 使用）"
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

# 安裝技能
install_skills() {
    info "安裝 AI 技能..."
    
    # 安裝 skills CLI
    if ! command -v skills &> /dev/null; then
        npm install -g skills
    fi
    
    # 安裝 mattpocock/skills
    info "安裝 mattpocock/skills..."
    npx skills add mattpocock/skills -g -y 2>/dev/null || true
    
    # 安裝 ui-ux-pro-max-skill
    info "安裝 ui-ux-pro-max-skill..."
    npx skills add nextlevelbuilder/ui-ux-pro-max-skill -g -y 2>/dev/null || true
    
    success "技能安裝完成"
}

# 安裝 superpowers plugin
install_superpowers() {
    info "安裝 superpowers plugin..."
    
    # superpowers 透過 opencode.json 的 plugin 配置安裝
    success "superpowers 準備完成（透過 plugin 配置安裝）"
}

# 設定配置檔案
setup_configs() {
    info "設定配置檔案..."
    
    # 建立配置目錄
    mkdir -p ~/.config/opencode/skills
    
    # 複製配置檔案
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    
    if [ -f "$SCRIPT_DIR/../configs/opencode.json" ]; then
        cp "$SCRIPT_DIR/../configs/opencode.json" ~/.config/opencode/opencode.json
        success "opencode.json 配置完成"
    fi
    
    if [ -f "$SCRIPT_DIR/../configs/AGENTS.md" ]; then
        cp "$SCRIPT_DIR/../configs/AGENTS.md" ~/AGENTS.md
        success "AGENTS.md 配置完成"
    fi
}

# 設定第二大腦結構
setup_second_brain() {
    info "設定第二大腦結構..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    mkdir -p "$OBSIDIAN_DIR/每日筆記"
    mkdir -p "$OBSIDIAN_DIR/創作庫"
    mkdir -p "$OBSIDIAN_DIR/知識庫"
    
    success "第二大腦結構建立完成"
}

# 主安裝流程
main() {
    echo ""
    echo "=========================================="
    echo "   OpenCode 懶人包 - 一鍵安裝腳本"
    echo "=========================================="
    echo ""
    
    check_root
    check_os
    
    # 安裝各組件
    install_nodejs
    install_opencode
    install_uv
    install_notebooklm
    install_github
    install_obsidian
    install_firebase
    install_playwright
    install_ocu
    install_skills
    install_superpowers
    
    # 設定配置
    setup_configs
    setup_second_brain
    
    echo ""
    echo "=========================================="
    success "安裝完成！"
    echo "=========================================="
    echo ""
    echo "下一步："
    echo "  1. 重新啟動終端機或執行: source ~/.bashrc"
    echo "  2. 啟動 OpenCode: opencode"
    echo "  3. 執行 '/setup-matt-pocock-skills' 設定技能"
    echo ""
    echo "更多資訊請參考: https://github.com/chengyuayo/opencode-stud"
    echo ""
}

# 執行主流程
main "$@"
