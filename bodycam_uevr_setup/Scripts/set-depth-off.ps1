$configPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\config.txt"

if (Test-Path $configPath) {
    # Backup
    $backupPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\config_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    Copy-Item $configPath $backupPath
    Write-Host "Backup saved to: $backupPath"

    $content = Get-Content $configPath
    $content = $content -replace "VR_PassDepthToRuntime=true", "VR_PassDepthToRuntime=false"
    $content | Set-Content $configPath
    Write-Host "VR_PassDepthToRuntime set to false (Depth OFF)." -ForegroundColor Yellow
    Write-Host "Logs updated."
} else {
    Write-Host "Config file not found at: $configPath" -ForegroundColor Red
}
