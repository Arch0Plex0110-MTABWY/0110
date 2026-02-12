$configPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\config.txt"

if (Test-Path $configPath) {
    # Backup config
    $backupPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\config_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    Copy-Item $configPath $backupPath
    Write-Host "Backup saved to: $backupPath"

    $content = Get-Content $configPath

    # Ensure VR_RenderingMethod=1
    if ($content -match "VR_RenderingMethod=") {
        $content = $content -replace "VR_RenderingMethod=.*", "VR_RenderingMethod=1"
    } else {
        $content += "`r`nVR_RenderingMethod=1"
    }

    # Ensure VR_PassDepthToRuntime=true
    if ($content -match "VR_PassDepthToRuntime=") {
        $content = $content -replace "VR_PassDepthToRuntime=.*", "VR_PassDepthToRuntime=true"
    } else {
        $content += "`r`nVR_PassDepthToRuntime=true"
    }

    $content | Set-Content $configPath
    Write-Host "Config updated for Stable VD (RenderingMethod=1, Depth=True)." -ForegroundColor Green
    Write-Host "Next: Start Virtual Desktop -> Launch SteamVR inside VD -> launch Bodycam -> inject" -ForegroundColor Cyan
} else {
    Write-Host "Config file not found at: $configPath" -ForegroundColor Red
}
