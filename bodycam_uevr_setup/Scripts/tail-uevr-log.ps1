$logPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\log.txt"

if (Test-Path $logPath) {
    Get-Content $logPath -Tail 80
} else {
    Write-Host "Log file not found at: $logPath" -ForegroundColor Red
}
