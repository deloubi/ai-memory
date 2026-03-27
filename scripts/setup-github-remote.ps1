# 配置 GitHub Memory Remote
# 运行前请确保已在 GitHub 创建私有仓库

param(
    [string]$GitHubUser = "",
    [string]$RepoName = "ai-memory"
)

$WORKSPACE = "C:\Users\xiany\.openclaw\workspace"

Write-Host "🧠 配置 GitHub Memory Remote" -ForegroundColor Cyan
Write-Host "================================"
Write-Host ""

# 如果未提供用户名，提示输入
if ([string]::IsNullOrEmpty($GitHubUser)) {
    $GitHubUser = Read-Host "请输入你的 GitHub 用户名"
}

if ([string]::IsNullOrEmpty($GitHubUser)) {
    Write-Host "❌ 未提供 GitHub 用户名" -ForegroundColor Red
    exit 1
}

$REMOTE_URL = "https://github.com/${GitHubUser}/${RepoName}.git"

Write-Host "📦 仓库地址：$REMOTE_URL"
Write-Host ""

# 检查 remote 是否已存在
$existing = git -C $WORKSPACE remote get-url memory 2>$null
if ($existing) {
    Write-Host "⚠️  memory remote 已存在：$existing" -ForegroundColor Yellow
    $overwrite = Read-Host "是否覆盖？(y/n)"
    if ($overwrite -ne "y") {
        Write-Host "❌ 已取消"
        exit 0
    }
    git -C $WORKSPACE remote remove memory
}

# 添加 remote
Write-Host "🔗 添加 memory remote..."
git -C $WORKSPACE remote add memory $REMOTE_URL

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ remote 添加成功" -ForegroundColor Green
} else {
    Write-Host "❌ 添加失败" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "📋 下一步：" -ForegroundColor Cyan
Write-Host "1. 在 GitHub 创建私有仓库：$RepoName"
Write-Host "   访问：https://github.com/new"
Write-Host "   名称：$RepoName"
Write-Host "   可见性：Private"
Write-Host ""
Write-Host "2. 推送初始提交："
Write-Host "   cd $WORKSPACE"
Write-Host "   git add MEMORY.md memory/"
Write-Host "   git commit -m 'Initial memory commit'"
Write-Host "   git push memory main"
Write-Host ""
Write-Host "3. 配置凭证（二选一）："
Write-Host "   - 使用 GitHub CLI: gh auth login"
Write-Host "   - 使用 Personal Access Token"
Write-Host ""
