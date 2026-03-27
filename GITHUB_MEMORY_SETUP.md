# GitHub Memory 同步配置指南

> **目的：** 将记忆文件自动同步到 GitHub 私有仓库，实现备份和多设备同步  
> **状态：** ⏳ 待配置

---

## 📋 配置步骤

### 步骤 1: 在 GitHub 创建仓库

1. 访问 https://github.com/new
2. 仓库名称：`ai-memory`
3. 可见性：**Private** (私有)
4. 不要初始化 README
5. 点击 "Create repository"

---

### 步骤 2: 配置 Git Remote

**方式 A: 使用 PowerShell 脚本（推荐）**

```powershell
cd C:\Users\xiany\.openclaw\workspace
.\scripts\setup-github-remote.ps1
```

按提示输入你的 GitHub 用户名。

**方式 B: 手动配置**

```powershell
cd C:\Users\xiany\.openclaw\workspace

# 替换 YOUR_GITHUB_USERNAME 为你的用户名
git remote add memory https://github.com/YOUR_GITHUB_USERNAME/ai-memory.git

# 验证
git remote -v
```

---

### 步骤 3: 配置 GitHub 凭证

**方式 A: 使用 GitHub CLI（推荐）**

```powershell
# 安装 gh (如果未安装)
winget install GitHub.cli

# 登录
gh auth login
```

按提示选择：
- GitHub.com
- HTTPS
- Login with a web browser
- 复制代码，在浏览器中授权

**方式 B: 使用 Personal Access Token**

1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 权限：勾选 `repo` (Full control of private repositories)
4. 生成后复制 token
5. 推送时使用：`https://TOKEN@github.com/username/ai-memory.git`

---

### 步骤 4: 推送初始提交

```powershell
cd C:\Users\xiany\.openclaw\workspace

# 添加文件
git add MEMORY.md memory/

# 提交
git commit -m "🧠 Initial memory commit"

# 推送到 GitHub
git push memory main
```

如果是第一次推送，可能需要设置上游分支：
```powershell
git push -u memory main
```

---

### 步骤 5: 设置定时任务（可选）

**自动同步任务（每日 23:55）**

以**管理员身份**运行 PowerShell：

```powershell
cd C:\Users\xiany\.openclaw\workspace
.\scripts\setup-memory-tasks.ps1
```

**手动验证任务：**

```powershell
# 查看任务
Get-ScheduledTask | Where-Object { $_.TaskName -like 'EliteMemory*' }

# 手动运行测试
Start-ScheduledTask -TaskName "EliteMemory-GitHubSync"

# 查看任务历史
Get-ScheduledTaskInfo -TaskName "EliteMemory-GitHubSync"
```

---

## ✅ 验证配置

### 检查 Remote 配置

```powershell
git -C C:\Users\xiany\.openclaw\workspace remote -v
```

应看到：
```
memory  https://github.com/username/ai-memory.git (fetch)
memory  https://github.com/username/ai-memory.git (push)
```

### 检查定时任务

```powershell
Get-ScheduledTask -TaskName "EliteMemory-GitHubSync" | Select-Object State, LastRunTime, NextRunTime
```

### 检查 GitHub 仓库

访问 https://github.com/你的用户名/ai-memory

应看到：
- MEMORY.md
- memory/ 目录
- 最近的提交记录

---

## 🔧 故障排查

### 问题 1: 推送失败 - Authentication failed

**原因：** GitHub 凭证未配置或过期

**解决：**
```powershell
# 清除旧凭证
git credential-manager erase

# 重新登录
gh auth login

# 或重新设置 remote
git remote set-url memory https://github.com/username/ai-memory.git
```

### 问题 2: 定时任务无法运行

**原因：** 权限不足或 bash 路径问题

**解决：**
1. 以管理员身份运行 PowerShell
2. 重新运行 `setup-memory-tasks.ps1`
3. 检查任务历史查看错误信息

### 问题 3: 同步冲突

**原因：** 多设备同时修改

**解决：**
```powershell
cd C:\Users\xiany\.openclaw\workspace

# 拉取最新
git pull --rebase memory main

# 解决冲突后
git add .
git commit -m "Resolve merge conflict"
git push memory main
```

---

## 📊 同步内容

| 文件/目录 | 同步频率 | 说明 |
|-----------|----------|------|
| `MEMORY.md` | 每次同步 | 长期记忆 |
| `SESSION-STATE.md` | 每次同步 | 会话状态 |
| `memory/*.md` | 每次同步 | 每日记忆 |
| `memory/projects/` | 每次同步 | 项目记忆 |
| `logs/memory-sync.log` | ❌ 不同步 | 本地日志 |

---

## 🔒 安全提示

1. **仓库必须是 Private** - 记忆包含个人隐私
2. **不要上传敏感信息** - API Key、密码等
3. **定期检查提交历史** - 确保无意外上传
4. **使用 2FA** - GitHub 账号启用双重验证

---

## 📝 快速命令参考

```powershell
# 手动同步
cd C:\Users\xiany\.openclaw\workspace
bash skills/elite-memory-skill/scripts/sync-memory-to-github.sh

# 查看同步日志
Get-Content logs\memory-sync.log -Tail 20

# 检查 remote 状态
git remote -v

# 查看最近提交
git log --oneline -5
```

---

**配置完成后删除此文件，或保留作为参考。**
