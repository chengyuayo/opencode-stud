#!/bin/bash
# #02 GitHub - 安裝 GitHub CLI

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
echo "   #02 GitHub CLI"
echo "=========================================="
echo ""

# 安裝 GitHub CLI
install_gh() {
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

# 設定 Git 配置
setup_git() {
    info "設定 Git 配置..."
    
    # 檢查是否已設定
    if [ -n "$(git config --global user.name)" ]; then
        info "Git 使用者: $(git config --global user.name)"
    else
        read -p "請輸入 Git 使用者名稱: " git_username
        read -p "請輸入 Git Email: " git_email
        
        git config --global user.name "$git_username"
        git config --global user.email "$git_email"
    fi
    
    # 設定預設分支
    git config --global init.defaultBranch main
    
    success "Git 配置完成"
}

# GitHub 登入
login_github() {
    info "GitHub 登入..."
    
    if gh auth status &> /dev/null; then
        info "GitHub 已登入"
    else
        warning "請執行以下命令進行 GitHub 登入："
        echo "  gh auth login"
        echo ""
        echo "選擇以下選項："
        echo "  - GitHub.com"
        echo "  - HTTPS"
        echo "  - 使用瀏覽器認證（或貼上 Token）"
    fi
}

# 設定 GitHub Token
setup_token() {
    info "設定 GitHub Token..."
    
    if [ -n "$GITHUB_PERSONAL_ACCESS_TOKEN" ]; then
        info "GitHub Token 已設定"
    else
        warning "請建立 Personal Access Token："
        echo "  1. 前往 https://github.com/settings/tokens"
        echo "  2. 點擊 'Generate new token (classic)'"
        echo "  3. 選擇權限: repo, read:org, workflow"
        echo "  4. 複製 Token"
        echo "  5. 執行: gh auth login --with-token"
    fi
}

# 執行安裝
install_gh
setup_git
login_github
setup_token

echo ""
success "#02 GitHub CLI 安裝完成！"
echo ""
echo "下一步："
echo "  1. 執行 'gh auth login' 進行 GitHub 登入"
echo "  2. 測試: gh repo list"
echo ""
