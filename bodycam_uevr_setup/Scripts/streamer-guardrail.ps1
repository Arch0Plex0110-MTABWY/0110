$vdStreamer = Get-Process -Name "VirtualDesktop.Streamer" -ErrorAction SilentlyContinue
$steamVR = Get-Process -Name "vrserver", "vrmonitor" -ErrorAction SilentlyContinue

if ($vdStreamer -and $steamVR) {
    Write-Host "WARNING: Both Virtual Desktop Streamer and SteamVR are running!" -ForegroundColor Red
    Write-Host "Choose ONE: Virtual Desktop OR Steam Link" -ForegroundColor Yellow
} else {
    Write-Host "Streamer check passed." -ForegroundColor Green
}
