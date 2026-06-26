# 模組詳細說明

> 各模組的安裝細節和配置說明

## 目錄

- [#00 環境建置](#00-環境建置)
- [#01 NotebookLM](#01-notebooklm)
- [#02 GitHub](#02-github)
- [#03 Obsidian](#03-obsidian)
- [#04 第二大腦](#04-第二大腦)
- [#05 Firebase](#05-firebase)
- [#06 瀏覽器控制](#06-瀏覽器控制)
- [#07 技能套件](#07-技能套件)

---

## #00 環境建置

### 安裝內容

| 工具 | 版本 | 說明 |
|------|------|------|
| Node.js | v22+ | JavaScript 運行時 |
| OpenCode | v1.17+ | AI 程式碼助手 |
| uv | latest | Python 套件管理器 |

### 安裝腳本

```bash
./scripts/00-env-setup.sh
```

### 手動安裝

#### Node.js

```bash
# 安裝 nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# 安裝 Node.js 22
nvm install 22
nvm use 22
nvm alias default 22
```

#### OpenCode

```bash
curl -fsSL https://opencode.ai/install | bash
```

#### uv

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

---

## #01 NotebookLM

### 安裝內容

| 工具 | 說明 |
|------|------|
| notebooklm-mcp-cli | NotebookLM MCP 伺服器 |

### 安裝腳本

```bash
./scripts/01-notebooklm.sh
```

### 手動安裝

```bash
uv tool install notebooklm-mcp-cli
```

### 認證設定

```bash
notebooklm-mcp login
```

### MCP 配置

```json
{
  "notebooklm": {
    "type": "local",
    "command": [
      "/home/ops/.local/bin/notebooklm-mcp",
      "--transport",
      "stdio"
    ],
    "enabled": true
  }
}
```

---

## #02 GitHub

### 安裝內容

| 工具 | 說明 |
|------|------|
| GitHub CLI (gh) | GitHub 命令列工具 |

### 安裝腳本

```bash
./scripts/02-github.sh
```

### 手動安裝

```bash
# 新增倉庫
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# 安裝
sudo apt-get update
sudo apt-get install -y gh
```

### 認證設定

```bash
gh auth login
```

### MCP 配置

```json
{
  "github": {
    "type": "local",
    "command": ["npx", "-y", "@modelcontextprotocol/server-github"],
    "env": {
      "GITHUB_PERSONAL_ACCESS_TOKEN": "YOUR_TOKEN_HERE"
    },
    "enabled": true
  }
}
```

---

## #03 Obsidian

### 安裝內容

| 工具 | 說明 |
|------|------|
| mcpvault | Obsidian MCP 伺服器 |

### 安裝腳本

```bash
./scripts/03-obsidian.sh
```

### 筆記目錄

```
~/Documents/obsidian/
├── 每日筆記/
├── 創作庫/
└── 知識庫/
```

### MCP 配置

```json
{
  "obsidian": {
    "type": "local",
    "command": [
      "npx",
      "@bitbonsai/mcpvault",
      "/home/ops/Documents/obsidian"
    ],
    "enabled": true
  }
}
```

---

## #04 第二大腦

### 目錄結構

```
~/Documents/obsidian/
├── 每日筆記/          # 日誌、隨手記
│   └── README.md
├── 創作庫/            # 草稿、半成品
│   └── README.md
└── 知識庫/            # 整理好的知識
    └── README.md
```

### 安裝腳本

```bash
./scripts/04-second-brain.sh
```

---

## #05 Firebase

### 安裝內容

| 工具 | 說明 |
|------|------|
| firebase-tools | Firebase CLI |

### 安裝腳本

```bash
./scripts/05-firebase.sh
```

### 手動安裝

```bash
npm install -g firebase-tools
```

### 認證設定

```bash
firebase login
```

### MCP 配置

```json
{
  "firebase": {
    "type": "local",
    "command": ["npx", "-y", "firebase-tools@latest", "mcp"],
    "enabled": true
  }
}
```

---

## #06 瀏覽器控制

### 安裝內容

| 工具 | 說明 |
|------|------|
| Playwright MCP | 瀏覽器自動化 |
| open-computer-use | 桌面控制 |

### 安裝腳本

```bash
./scripts/06-browser.sh
```

### 手動安裝

```bash
# Playwright MCP
npm install -g @playwright/mcp

# open-computer-use
npm install -g open-computer-use

# 安裝 Playwright 瀏覽器
npx playwright install chromium
```

### MCP 配置

```json
{
  "playwright": {
    "type": "local",
    "command": ["npx", "-y", "@playwright/mcp"],
    "enabled": true
  },
  "open-computer-use": {
    "type": "local",
    "command": ["open-computer-use", "mcp"],
    "enabled": true
  }
}
```

---

## #07 技能套件

### 安裝內容

| 來源 | 技能數 | 說明 |
|------|--------|------|
| mattpocock/skills | 35 | 工程、生產力、寫作技能 |
| ui-ux-pro-max-skill | 7 | UI/UX 設計技能 |
| gstack | 1 | 工作流路由器 |
| 手動 | 2 | find-skills, skill-creator |

### 安裝腳本

```bash
./scripts/07-skills.sh
```

### 手動安裝

```bash
# 安裝 skills CLI
npm install -g skills

# 安裝 mattpocock/skills
npx skills add mattpocock/skills -g -y

# 安裝 ui-ux-pro-max-skill
npx skills add nextlevelbuilder/ui-ux-pro-max-skill -g -y

# 安裝 gstack
npx skills add garrytan/gstack -g -y
```

### 技能目錄

所有技能安裝在 `~/.agents/skills/` 目錄下。

---

## 完整 MCP 配置

以下是完整的 `~/.config/opencode/opencode.json` 配置：

```json
{
  "$schema": "https://opencode.ai/config.json",
  "plugin": ["superpowers@git+https://github.com/obra/superpowers.git"],
  "mcp": {
    "notebooklm": {
      "type": "local",
      "command": [
        "/home/ops/.local/bin/notebooklm-mcp",
        "--transport",
        "stdio"
      ],
      "enabled": true
    },
    "obsidian": {
      "type": "local",
      "command": [
        "npx",
        "@bitbonsai/mcpvault",
        "/home/ops/Documents/obsidian"
      ],
      "enabled": true
    },
    "firebase": {
      "type": "local",
      "command": ["npx", "-y", "firebase-tools@latest", "mcp"],
      "enabled": true
    },
    "playwright": {
      "type": "local",
      "command": ["npx", "-y", "@playwright/mcp"],
      "enabled": true
    },
    "open-computer-use": {
      "type": "local",
      "command": ["open-computer-use", "mcp"],
      "enabled": true
    },
    "github": {
      "type": "local",
      "command": ["npx", "-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "YOUR_TOKEN_HERE"
      },
      "enabled": true
    }
  },
  "experimental": {
    "mcp_timeout": 300000
  }
}
```
