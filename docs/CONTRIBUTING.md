# 貢獻指南

> 歡迎貢獻！請閱讀本指南

## 目錄

- [如何貢獻](#如何貢獻)
- [開發流程](#開發流程)
- [提交規範](#提交規範)
- [問題回報](#問題回報)
- [Pull Request](#pull-request)

---

## 如何貢獻

### 貢獻方式

1. **回報問題**：提交 Issue 回報 Bug
2. **建議功能**：提出新功能建議
3. **提交程式碼**：提交 Pull Request
4. **改善文件**：改善文件內容

### 開始之前

1. Fork 此倉庫
2. 建立功能分支：`git checkout -b feature/your-feature`
3. 提交變更：`git commit -m 'feat: add new feature'`
4. 推送分支：`git push origin feature/your-feature`
5. 建立 Pull Request

---

## 開發流程

### 1. 設定開發環境

```bash
# Clone 倉庫
git clone https://github.com/your-username/opencode-stud.git
cd opencode-stud

# 安裝依賴
npm install
```

### 2. 建立功能分支

```bash
# 從 main 建立分支
git checkout main
git pull origin main

# 建立功能分支
git checkout -b feature/your-feature
```

### 3. 開發和測試

- 確保腳本可執行：`chmod +x scripts/*.sh`
- 測試腳本：`./scripts/00-env-setup.sh`
- 檢查格式：確保 Markdown 格式正確

### 4. 提交變更

```bash
# 加入變更
git add .

# 提交
git commit -m "feat: add new feature"

# 推送
git push origin feature/your-feature
```

### 5. 建立 Pull Request

前往 GitHub 建立 Pull Request，並填寫：
- 標題：簡潔描述變更
- 內容：詳細說明變更內容和原因

---

## 提交規範

### 提交訊息格式

使用 [Conventional Commits](https://www.conventionalcommits.org/) 格式：

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### 類型 (type)

| 類型 | 說明 |
|------|------|
| feat | 新功能 |
| fix | 修復 Bug |
| docs | 文件更新 |
| style | 格式修正（不影響程式碼執行） |
| refactor | 重構（不新增功能或修復 Bug） |
| test | 測試相關 |
| chore | 雜項工作 |

### 範例

```bash
# 新功能
git commit -m "feat(scripts): add firebase installation script"

# 修復 Bug
git commit -m "fix(config): correct opencode.json schema"

# 文件更新
git commit -m "docs: update README with installation guide"
```

---

## 問題回報

### 回報 Bug

提交 Issue 時，請包含：

1. **問題描述**：清楚描述遇到的問題
2. **重現步驟**：提供重現問題的步驟
3. **預期行為**：描述預期的行為
4. **實際行為**：描述實際的行為
5. **環境資訊**：
   - 作業系統：Ubuntu 22.04 / 24.04 / 26.04
   - Node.js 版本：`node -v`
   - OpenCode 版本：`opencode --version`

### 範本

```markdown
## 問題描述

[清楚描述問題]

## 重現步驟

1. [步驟 1]
2. [步驟 2]
3. [步驟 3]

## 預期行為

[描述預期行為]

## 實際行為

[描述實際行為]

## 環境資訊

- 作業系統：[例如 Ubuntu 26.04]
- Node.js 版本：[例如 v22.22.1]
- OpenCode 版本：[例如 v1.17.7]
```

---

## Pull Request

### 提交前檢查

- [ ] 腳本可執行：`chmod +x scripts/*.sh`
- [ ] 腳本已測試
- [ ] 文件已更新
- [ ] 提交訊息符合規範

### PR 說明

提交 Pull Request 時，請包含：

1. **變更說明**：簡潔描述變更內容
2. **關聯 Issue**：如果有的話
3. **測試結果**：說明如何測試

### 範本

```markdown
## 變更說明

[簡潔描述變更內容]

## 關聯 Issue

Fixes #[issue-number]

## 測試結果

- [ ] 已測試安裝腳本
- [ ] 已測試配置檔案
- [ ] 已更新文件
```

---

## 行為準則

### 尊重他人

- 尊重每位貢獻者
- 建設性地提供回饋
- 專注於對事不對人

### 溝通方式

- 使用 Issue 進行討論
- 保持專業和友善
- 提供有幫助的回饋

---

## 授權條款

貢獻此倉庫即表示您同意將您的貢獻授權予 MIT 授權條款。

如有任何問題，請提交 Issue 詢問。
