# 常見問題

> 安裝和使用過程中的常見問題及解決方案

## 目錄

- [安裝問題](#安裝問題)
- [MCP 問題](#mcp-問題)
- [技能問題](#技能問題)
- [Git 問題](#git-問題)
- [其他問題](#其他問題)

---

## 安裝問題

### Node.js 安裝失敗

**問題**：安裝 Node.js 時出現錯誤

**解決方案**：

```bash
# 移除舊版 nvm
rm -rf ~/.nvm

# 重新安裝 nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# 重新載入 shell
source ~/.bashrc

# 安裝 Node.js 22
nvm install 22
nvm use 22
nvm alias default 22
```

### OpenCode 安裝失敗

**問題**：安裝 OpenCode 時出現錯誤

**解決方案**：

```bash
# 確認 Node.js 已安裝
node -v

# 重新安裝 OpenCode
curl -fsSL https://opencode.ai/install | bash

# 或使用 npm 安裝
npm install -g opencode-ai
```

### uv 安裝失敗

**問題**：安裝 uv 時出現錯誤

**解決方案**：

```bash
# 手動安裝
curl -LsSf https://astral.sh/uv/install.sh | sh

# 設定 PATH
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

---

## MCP 問題

### MCP 伺服器無法連接

**問題**：OpenCode 顯示 MCP 伺服器未連接

**解決方案**：

1. 檢查配置檔案：
```bash
cat ~/.config/opencode/opencode.json
```

2. 確認命令正確：
```bash
# 測試 notebooklm-mcp
/home/ops/.local/bin/notebooklm-mcp --help

# 測試 firebase
firebase --version
```

3. 重啟 OpenCode

### NotebookLM 認證失敗

**問題**：NotebookLM MCP 無法認證

**解決方案**：

```bash
# 重新登入
notebooklm-mcp login

# 檢查認證檔案
ls -la ~/.notebooklm-mcp-cli/
```

### GitHub Token 無效

**問題**：GitHub MCP 無法連接

**解決方案**：

1. 建立新的 Personal Access Token：
   - 前往 https://github.com/settings/tokens
   - 點擊 'Generate new token (classic)'
   - 選擇權限：repo, read:org, workflow

2. 更新配置檔案：
```bash
# 編輯配置
nano ~/.config/opencode/opencode.json

# 更新 GITHUB_PERSONAL_ACCESS_TOKEN
```

---

## 技能問題

### 技能未載入

**問題**：技能未出現在可用技能列表中

**解決方案**：

1. 檢查技能目錄：
```bash
ls -la ~/.agents/skills/
```

2. 確認 SKILL.md 存在：
```bash
find ~/.agents/skills -name "SKILL.md"
```

3. 重啟 OpenCode

### 技能載入錯誤

**問題**：技能載入時出現錯誤

**解決方案**：

1. 檢查 SKILL.md 格式：
```bash
# 檢查 frontmatter
head -20 ~/.agents/skills/[skill-name]/SKILL.md
```

2. 確認 name 和 description 欄位存在

### 無法安裝新技能

**問題**：使用 skills CLI 安裝技能失敗

**解決方案**：

```bash
# 更新 skills CLI
npm install -g skills@latest

# 重新安裝
npx skills add [owner/repo] -g -y
```

---

## Git 問題

### Git 使用者未設定

**問題**：Git 提交時出現錯誤

**解決方案**：

```bash
# 設定使用者名稱
git config --global user.name "Your Name"

# 設定 Email
git config --global user.email "your.email@example.com"
```

### Git Token 無效

**問題**：Git 操作時出現認證錯誤

**解決方案**：

```bash
# 使用 gh CLI 認證
gh auth login

# 或設定 Git credential
gh auth setup-git
```

---

## 其他問題

### OpenCode 無法啟動

**問題**：執行 opencode 時出現錯誤

**解決方案**：

```bash
# 檢查 Node.js 版本
node -v

# 重新安裝 OpenCode
npm install -g opencode-ai

# 檢查配置檔案
cat ~/.config/opencode/opencode.json
```

### 配置檔案格式錯誤

**問題**：opencode.json 格式錯誤

**解決方案**：

```bash
# 使用 jq 檢查格式
cat ~/.config/opencode/opencode.json | jq .

# 或使用 Python
python -m json.tool ~/.config/opencode/opencode.json
```

### 權限問題

**問題**：無法寫入某些目錄

**解決方案**：

```bash
# 修正權限
sudo chown -R $(whoami) ~/.config/opencode
sudo chown -R $(whoami) ~/.agents
```

---

## 尋求幫助

如果以上方案無法解決問題，請：

1. 查看 OpenCode 文件：https://opencode.ai/docs
2. 提交 Issue：https://github.com/chengyuayo/opencode-stud/issues
3. 加入社群討論
