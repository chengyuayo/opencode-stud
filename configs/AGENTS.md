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

## 目錄結構

```
~/Documents/obsidian/
├── 每日筆記/          # 日誌、隨手記
├── 創作庫/            # 草稿、半成品
└── 知識庫/            # 整理好的知識
```
