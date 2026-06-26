# OpenCode 懶人包

> 一行命令，打造完整 AI 程式碼開發環境

[![GitHub stars](https://img.shields.io/github/stars/chengyuayo/opencode-stud?style=social)](https://github.com/chengyuayo/opencode-stud)
[![GitHub issues](https://img.shields.io/github/issues/chengyuayo/opencode-stud)](https://github.com/chengyuayo/opencode-stud/issues)

## 快速安裝

```bash
curl -fsSL https://raw.githubusercontent.com/chengyuayo/opencode-stud/main/install.sh | bash
```

或使用 Git：

```bash
git clone https://github.com/chengyuayo/opencode-stud.git
cd opencode-stud
./install.sh
```

## 環境需求

| 項目 | 版本 | 說明 |
|------|------|------|
| 作業系統 | Ubuntu 22.04+ | 測試於 Ubuntu 26.04 |
| Node.js | v22+ | 使用 nvm 安裝 |
| Python | 3.10+ | 使用 uv 管理 |
| Git | 2.30+ | 版本控制 |

## 模組一覽

| 模組 | 說明 | 安裝腳本 |
|------|------|----------|
| [環境建置](#00-環境建置) | Node.js, OpenCode, uv | `scripts/00-env-setup.sh` |
| [NotebookLM](#01-notebooklm) | Google NotebookLM MCP | `scripts/01-notebooklm.sh` |
| [GitHub](#02-github) | GitHub CLI 整合 | `scripts/02-github.sh` |
| [Obsidian](#03-obsidian) | Obsidian MCP 筆記 | `scripts/03-obsidian.sh` |
| [第二大腦](#04-第二大腦) | 三層知識結構 | `scripts/04-second-brain.sh` |
| [Firebase](#05-firebase) | Firebase MCP 整合 | `scripts/05-firebase.sh` |
| [瀏覽器控制](#06-瀏覽器控制) | Playwright + OCU | `scripts/06-browser.sh` |
| [技能套件](#07-技能套件) | 45 個 AI 技能 | `scripts/07-skills.sh` |

## 目錄結構

```
opencode-stud/
├── README.md                    # 本文件
├── install.sh                   # 一鍵安裝腳本
├── scripts/
│   ├── 00-env-setup.sh         # 環境建置
│   ├── 01-notebooklm.sh       # NotebookLM
│   ├── 02-github.sh            # GitHub CLI
│   ├── 03-obsidian.sh          # Obsidian
│   ├── 04-second-brain.sh      # 第二大腦
│   ├── 05-firebase.sh          # Firebase
│   ├── 06-browser.sh           # 瀏覽器控制
│   ├── 07-skills.sh            # 技能套件
│   └── setup-config.sh         # 配置檔案設定
├── configs/
│   ├── opencode.json           # OpenCode 主配置
│   ├── AGENTS.md               # Agent 配置
│   └── .gitignore              # Git 忽略清單
├── skills/
│   └── SKILLS.md               # 技能清單文件
└── docs/
    ├── MODULES.md              # 模組詳細說明
    ├── TROUBLESHOOTING.md      # 常見問題
    └── CONTRIBUTING.md         # 貢獻指南
```

## 各模組說明

### #00 環境建置

安裝基礎開發環境：

- Node.js v22+ (透過 nvm)
- OpenCode CLI v1.17+
- uv (Python 套件管理器)

```bash
./scripts/00-env-setup.sh
```

### #01 NotebookLM

整合 Google NotebookLM，讓 AI 讀取你的筆記：

- notebooklm-mcp-cli
- Google 帳號認證

```bash
./scripts/01-notebooklm.sh
```

### #02 GitHub

GitHub CLI 整合，直接操作 Issues/PR：

- gh CLI
- Git 配置
- Token 設定

```bash
./scripts/02-github.sh
```

### #03 Obsidian

Obsidian MCP 整合，讀取/寫入筆記：

- mcpvault
- 筆記目錄結構

```bash
./scripts/03-obsidian.sh
```

### #04 第二大腦

建立三層知識管理結構：

```
~/Documents/obsidian/
├── 每日筆記/          # 日誌、隨手記
├── 創作庫/            # 草稿、半成品
└── 知識庫/            # 整理好的知識
```

```bash
./scripts/04-second-brain.sh
```

### #05 Firebase

Firebase MCP 整合：

- firebase-tools
- 專案配置

```bash
./scripts/05-firebase.sh
```

### #06 瀏覽器控制

自動化瀏覽器操作：

- Playwright MCP
- open-computer-use

```bash
./scripts/06-browser.sh
```

### #07 技能套件

安裝 45 個 AI 技能：

| 來源 | 技能數 | 說明 |
|------|--------|------|
| 內建 | 1 | customize-opencode |
| 手動 | 3 | find-skills, skill-creator, gstack |
| mattpocock/skills | 35 | 工程、生產力、寫作技能 |
| ui-ux-pro-max | 7 | UI/UX 設計技能 |

```bash
./scripts/07-skills.sh
```

## MCP 伺服器配置

安裝完成後，`~/.config/opencode/opencode.json` 將包含：

```json
{
  "$schema": "https://opencode.ai/config.json",
  "plugin": ["superpowers@git+https://github.com/obra/superpowers.git"],
  "mcp": {
    "notebooklm": { ... },
    "obsidian": { ... },
    "firebase": { ... },
    "playwright": { ... },
    "open-computer-use": { ... },
    "github": { ... }
  }
}
```

詳細配置請參考 [docs/MODULES.md](docs/MODULES.md)

## 技能清單

共 45 個技能，分類如下：

- **工具類**：find-skills, skill-creator, gstack
- **工程類**：tdd, diagnosing-bugs, codebase-design 等 15 個
- **生產力類**：grill-me, handoff, teach 等 8 個
- **寫作類**：edit-article, writing-beats 等 4 個
- **設計類**：ui-ux-pro-max, design, design-system 等 7 個
- **其他類**：obsidian-vault, setup-pre-commit 等 4 個

完整清單請參考 [skills/SKILLS.md](skills/SKILLS.md)

## 常見問題

請參考 [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)

## 授權條款

MIT License

## 貢獻

歡迎提交 Issue 和 Pull Request！

請參考 [docs/CONTRIBUTING.md](docs/CONTRIBUTING.md)
