$configPath = "C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping"

if (Test-Path $configPath) {
    Invoke-Item $configPath
    Start-Process notepad.exe "$configPath\config.txt"
    Start-Process notepad.exe "$configPath\user_script.txt"
} else {
    Write-Host "Config directory not found at: $configPath" -ForegroundColor Red
    Write-Host "Please ensure the path is correct or create the directory."
}
