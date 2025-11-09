# Ring Theory Visualizer Launcher
# Description: Launch the Ring Theory Visualizer locally
# Platform: Windows PowerShell

Write-Host "Ring Theory Visualizer Launcher" -ForegroundColor Magenta
Write-Host "================================" -ForegroundColor Magenta
Write-Host ""

# Check if Python is available
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "Python found" -ForegroundColor Green
    
    # Start the HTTP server
    Write-Host "Starting server on http://localhost:8080 ..." -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Features:" -ForegroundColor Yellow
    Write-Host "  - Rainbow pattern color mode" -ForegroundColor White
    Write-Host "  - Animated cyclic wheel visualization" -ForegroundColor White
    Write-Host "  - Prime/composite field detection" -ForegroundColor White
    Write-Host "  - Zero divisor highlighting" -ForegroundColor White
    Write-Host "  - Interactive tooltips on hover" -ForegroundColor White
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
    Write-Host "================================" -ForegroundColor Magenta
    Write-Host ""
    
    # Open browser
    Start-Sleep -Seconds 1
    Start-Process "http://localhost:8080"
    
    # Start Python HTTP server
    python -m http.server 8080
    
} else {
    Write-Host "Python not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Install Python from https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "Or double-click index.html to open it directly." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
}
