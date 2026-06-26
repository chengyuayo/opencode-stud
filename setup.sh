#!/bin/bash
# 設定所有腳本為可執行

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "設定腳本執行權限..."

chmod +x "$SCRIPT_DIR/scripts/"*.sh

echo "完成！"
echo ""
echo "現在可以執行安裝腳本："
echo "  ./install.sh"
echo ""
