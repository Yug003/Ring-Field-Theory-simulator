# Ring Theory Visualizer - Server Launcher
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Ring Theory Visualizer - Localhost" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is available
$pythonCmd = $null
if (Get-Command python -ErrorAction SilentlyContinue) {
    $pythonCmd = "python"
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    $pythonCmd = "python3"
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    $pythonCmd = "py"
}

if ($null -eq $pythonCmd) {
    Write-Host "ERROR: Python not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Python from https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "OR simply double-click 'index.html' to open it directly in your browser." -ForegroundColor Green
    Write-Host ""
    pause
    exit 1
}

Write-Host "✓ Python found: $pythonCmd" -ForegroundColor Green
Write-Host ""
Write-Host "Starting local server on port 8080..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Open your browser and navigate to:" -ForegroundColor Cyan
Write-Host "  http://localhost:8080" -ForegroundColor White -BackgroundColor DarkBlue
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Try to open browser automatically
Start-Sleep -Seconds 2
try {
    Start-Process "http://localhost:8080" -ErrorAction Stop
    Write-Host "✓ Browser opened automatically" -ForegroundColor Green
    Write-Host ""
}
catch {
    Write-Host "⚠ Could not open browser automatically. Please open manually." -ForegroundColor Yellow
    Write-Host ""
}

# Start the server
& $pythonCmd -m http.server 8080
