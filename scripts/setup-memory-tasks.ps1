# Configure Memory System Scheduled Tasks
# Uses Windows Task Scheduler

$WORKSPACE = "C:\Users\xiany\.openclaw\workspace"

Write-Host "Configuring Memory System Scheduled Tasks" -ForegroundColor Cyan
Write-Host "=========================================="
Write-Host ""

# Task 1: Morning Memory Read (Daily 08:00)
$taskName1 = "EliteMemory-MorningRead"
$scriptPath1 = "$WORKSPACE\skills\elite-memory-skill\scripts\morning-memory-read.sh"

Write-Host "Creating task: $taskName1 (Daily 08:00)"

$action1 = New-ScheduledTaskAction -Execute "wsl" `
    -Argument "bash $scriptPath1" `
    -WorkingDirectory $WORKSPACE
    
$trigger1 = New-ScheduledTaskTrigger -Daily -At 8:00AM
$settings1 = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

try {
    Register-ScheduledTask -TaskName $taskName1 `
        -Action $action1 `
        -Trigger $trigger1 `
        -Settings $settings1 `
        -Description "Elite Memory - Morning Memory Read" `
        -Force | Out-Null
    Write-Host "  SUCCESS: Task created" -ForegroundColor Green
} catch {
    Write-Host "  WARNING: Task creation failed (requires admin privileges)" -ForegroundColor Yellow
}

# Task 2: GitHub Sync (Daily 23:55)
$taskName2 = "EliteMemory-GitHubSync"
$scriptPath2 = "$WORKSPACE\skills\elite-memory-skill\scripts\sync-memory-to-github.sh"

Write-Host "Creating task: $taskName2 (Daily 23:55)"

$action2 = New-ScheduledTaskAction -Execute "wsl" `
    -Argument "bash $scriptPath2" `
    -WorkingDirectory $WORKSPACE
    
$trigger2 = New-ScheduledTaskTrigger -Daily -At 11:55PM
$settings2 = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

try {
    Register-ScheduledTask -TaskName $taskName2 `
        -Action $action2 `
        -Trigger $trigger2 `
        -Settings $settings2 `
        -Description "Elite Memory - GitHub Sync" `
        -Force | Out-Null
    Write-Host "  SUCCESS: Task created" -ForegroundColor Green
} catch {
    Write-Host "  WARNING: Task creation failed (requires admin privileges)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "To view created tasks:" -ForegroundColor Cyan
Write-Host "  Get-ScheduledTask | Where-Object { `$_.TaskName -like 'EliteMemory*' }"
Write-Host ""
Write-Host "To run tasks manually:" -ForegroundColor Cyan
Write-Host "  Start-ScheduledTask -TaskName $taskName1"
Write-Host "  Start-ScheduledTask -TaskName $taskName2"
Write-Host ""
Write-Host "If tasks failed to create, run this script as Administrator" -ForegroundColor Yellow
