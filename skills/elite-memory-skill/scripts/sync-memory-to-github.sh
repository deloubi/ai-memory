#!/bin/bash
# 记忆系统自动化脚本 - Windows WSL 版本
# 每日 23:55 同步记忆到 GitHub 仓库

set -e

# Windows WSL 路径转换
WORKSPACE="/mnt/c/Users/xiany/.openclaw/workspace"
MEMORY_DIR="$WORKSPACE/memory"
MEMORY_MD="$WORKSPACE/MEMORY.md"
LOG_DIR="$WORKSPACE/logs"
TODAY=$(date +%Y-%m-%d)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOG_FILE="$LOG_DIR/memory-sync.log"

# 确保日志目录存在
mkdir -p "$LOG_DIR"

# 日志函数
log() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

log "开始同步记忆到 GitHub..."

# 检查是否已配置 memory remote
if ! git -C "$WORKSPACE" remote get-url memory >/dev/null 2>&1; then
    error_msg="❌ 未配置 memory remote。请先运行 setup-github-remote.ps1"
    log "$error_msg"
    echo "$error_msg"
    exit 1
fi

# 更新 MEMORY.md 的同步时间
if [ -f "$MEMORY_MD" ]; then
    # 使用 sed 的 GNU 版本（WSL 中默认）
    sed -i.bak "s/\*同步状态：.*/\*同步状态：✅ 已同步 (上次：$TIMESTAMP)/" "$MEMORY_MD"
    rm -f "${MEMORY_MD}.bak"
fi

# 更新今日记忆文件的同步状态
TODAY_FILE="$MEMORY_DIR/${TODAY}.md"
if [ -f "$TODAY_FILE" ]; then
    sed -i.bak "s/\*同步状态：.*/\*同步状态：✅ 已同步 (上次：$TIMESTAMP)/" "$TODAY_FILE"
    rm -f "${TODAY_FILE}.bak"
fi

# Git 操作
cd "$WORKSPACE"

# 检查是否有变更
git add -A
if git diff --cached --quiet; then
    log "ℹ️ 无变更，跳过提交"
else
    git commit -m "🧠 记忆同步 $(date '+%Y-%m-%d %H:%M')"
    log "✅ 本地提交完成"
fi

# 推送并捕获结果
push_result=0
git push memory main 2>&1 || {
    log "⚠️ 推送失败，尝试先拉取..."
    if git pull --rebase memory main 2>/dev/null; then
        git push memory main 2>/dev/null || push_result=1
    else
        push_result=1
    fi
}

if [ $push_result -eq 0 ]; then
    log "✅ 记忆同步完成"
    
    # 统计变更
    changed_files=$(git diff-tree --no-commit-id --name-only -r HEAD 2>/dev/null | wc -l | tr -d ' ')
    commit_hash=$(git rev-parse --short HEAD 2>/dev/null || echo "N/A")
    
    log "📊 本次同步：$changed_files 个文件，提交：$commit_hash"
else
    error_msg="⚠️ GitHub 推送失败，可能是网络问题或未配置凭证"
    log "$error_msg"
    echo "$error_msg"
fi

echo ""
echo "📋 同步状态："
echo "  本地仓库：$WORKSPACE"
echo "  Remote: $(git remote get-url memory 2>/dev/null || echo '未配置')"
echo "  最后同步：$TIMESTAMP"
