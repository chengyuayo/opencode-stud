#!/bin/bash
# #04 第二大腦 - 建立三層知識管理結構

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
echo "   #04 第二大腦"
echo "=========================================="
echo ""

# 建立第二大腦目錄結構
create_second_brain() {
    info "建立第二大腦目錄結構..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    # 建立三層結構
    mkdir -p "$OBSIDIAN_DIR/每日筆記"
    mkdir -p "$OBSIDIAN_DIR/創作庫"
    mkdir -p "$OBSIDIAN_DIR/知識庫"
    
    success "第二大腦目錄結構建立完成"
}

# 建立說明文件
create_readmes() {
    info "建立說明文件..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    # 每日筆記 README
    cat > "$OBSIDIAN_DIR/每日筆記/README.md" << 'EOF'
# 每日筆記

這裡是你的日誌和隨手記。

## 用途
- 記錄每天的工作進度
- 隨手記下想法和靈感
- 追蹤專案進度

## 建議用法
- 使用日期作為檔名：`2024-01-15.md`
- 每天建立一個新文件
- 定期回顧和整理
EOF

    # 創作庫 README
    cat > "$OBSIDIAN_DIR/創作庫/README.md" << 'EOF'
# 創作庫

這裡是你的草稿和半成品。

## 用途
- 寫作中的文章草稿
- 正在開發的專案文件
- 需要進一步整理的內容

## 建議用法
- 使用專案名稱作為子目錄
- 每個草稿使用有意義的檔名
- 完成後移到知識庫
EOF

    # 知識庫 README
    cat > "$OBSIDIAN_DIR/知識庫/README.md" << 'EOF'
# 知識庫

這裡是整理好的知識。

## 用途
- 技術筆記
- 學習心得
- 參考資料

## 建議用法
- 使用主題分類
- 建立內部連結
- 定期更新和維護
EOF

    success "說明文件建立完成"
}

# 建立 AGENTS.md
create_agents_md() {
    info "建立 AGENTS.md..."
    
    OBSIDIAN_DIR="$HOME/Documents/obsidian"
    
    cat > ~/AGENTS.md << 'EOF'
# AGENTS.md - Obsidian 筆記配置

## 筆記目錄路徑

- **根目錄**: `/home/ops/Documents/obsidian`
- **每日筆記**: `/home/ops/Documents/obsidian/每日筆記/`
- **創作庫**: `/home/ops/Documents/obsidian/創作庫/`
- **知識庫**: `/home/ops/Documents/obsidian/知識庫/`

## 使用方式

在 OpenCode 中，你可以使用 Obsidian MCP 來：
- 讀取筆記：使用 obsidian_read_note
- 寫入筆記：使用 obsidian_write_note
- 搜尋筆記：使用 obsidian_search_notes
- 管理標籤：使用 obsidian_manage_tags

## 筆記格式

- 使用 Markdown 格式
- 使用 frontmatter 添加元數據
- 建議使用 wikilinks 建立內部連結
EOF

    success "AGENTS.md 建立完成"
}

# 執行安裝
create_second_brain
create_readmes
create_agents_md

echo ""
success "#04 第二大腦建立完成！"
echo ""
echo "目錄結構："
echo "  ~/Documents/obsidian/"
echo "  ├── 每日筆記/    # 日誌、隨手記"
echo "  ├── 創作庫/      # 草稿、半成品"
echo "  └── 知識庫/      # 整理好的知識"
echo ""
