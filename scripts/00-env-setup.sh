#!/bin/bash
# #00 環境建置 - 安裝 Node.js, OpenCode, uv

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
echo "   #00 環境建置"
echo "=========================================="
echo ""

# 安裝 Node.js
install_nodejs() {
    info "安裝 Node.js..."
    
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node -v)
        info "Node.js 已安裝: $NODE_VERSION"
        
        # 檢查版本是否符合要求
        REQUIRED_VERSION="22"
        CURRENT_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
        
        if [ "$CURRENT_VERSION" -lt "$REQUIRED_VERSION" ]; then
            warning "Node.js 版本過低，正在升級..."
            curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
            export NVM_DIR="$HOME/.nvm"
            [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
            nvm install 22
            nvm use 22
            nvm alias default 22
        fi
    else
        info "安裝 nvm..."
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
        
        export NVM_DIR="$HOME/.nvm"
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
        
        info "安裝 Node.js 22..."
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

# 執行安裝
install_nodejs
install_opencode
install_uv

echo ""
success "#00 環境建置完成！"
echo ""
