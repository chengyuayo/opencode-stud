#!/bin/bash
# 設定配置檔案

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
echo "   設定配置檔案"
echo "=========================================="
echo ""

# 取得腳本目錄
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# 設定 opencode.json
setup_opencode_json() {
    info "設定 opencode.json..."
    
    CONFIG_DIR="$HOME/.config/opencode"
    CONFIG_FILE="$CONFIG_DIR/opencode.json"
    
    mkdir -p "$CONFIG_DIR"
    
    if [ -f "$PROJECT_DIR/configs/opencode.json" ]; then
        cp "$PROJECT_DIR/configs/opencode.json" "$CONFIG_FILE"
        success "opencode.json 設定完成"
    else
        warning "找不到 opencode.json 範本"
    fi
}

# 設定 AGENTS.md
setup_agents_md() {
    info "設定 AGENTS.md..."
    
    if [ -f "$PROJECT_DIR/configs/AGENTS.md" ]; then
        cp "$PROJECT_DIR/configs/AGENTS.md" ~/AGENTS.md
        success "AGENTS.md 設定完成"
    else
        warning "找不到 AGENTS.md 範本"
    fi
}

# 設定 .gitignore
setup_gitignore() {
    info "設定 .gitignore..."
    
    if [ -f "$PROJECT_DIR/configs/.gitignore" ]; then
        cp "$PROJECT_DIR/configs/.gitignore" ~/.gitignore_global
        git config --global core.excludesfile ~/.gitignore_global
        success ".gitignore 設定完成"
    else
        warning "找不到 .gitignore 範本"
    fi
}

# 設定技能目錄
setup_skills_dir() {
    info "設定技能目錄..."
    
    SKILLS_DIR="$HOME/.config/opencode/skills"
    mkdir -p "$SKILLS_DIR"
    
    success "技能目錄設定完成"
}

# 執行設定
setup_opencode_json
setup_agents_md
setup_gitignore
setup_skills_dir

echo ""
success "配置檔案設定完成！"
echo ""
