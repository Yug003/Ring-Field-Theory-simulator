Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Ring Theory Visualizer - Localhost" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$pythonCmd = "python"
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Python not found!" -ForegroundColor Red
    Write-Host "Please install Python or open index.html directly" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "Starting server on port 8080..." -ForegroundColor Green
Write-Host ""
Write-Host "Open your browser to: http://localhost:8080" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
Write-Host ""

Start-Sleep -Seconds 1
Start-Process "http://localhost:8080"

python -m http.server 8080
