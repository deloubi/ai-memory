# GitHub CLI Authentication Script
# Run this to authenticate with GitHub for automated sync

$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host "GitHub CLI Authentication" -ForegroundColor Cyan
Write-Host "========================="
Write-Host ""
Write-Host "This will open your browser to authenticate with GitHub."
Write-Host ""
Write-Host "Steps:"
Write-Host "1. Browser will open automatically"
Write-Host "2. Sign in to GitHub if not already"
Write-Host "3. Authorize GitHub CLI"
Write-Host "4. Return here - authentication will complete automatically"
Write-Host ""
Write-Host "Press Enter to start..."
Read-Host

# Run gh auth login with web flow
gh auth login --web --hostname github.com

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Authentication successful!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Checking status..."
    gh auth status
} else {
    Write-Host ""
    Write-Host "Authentication failed. Please try again." -ForegroundColor Red
}
