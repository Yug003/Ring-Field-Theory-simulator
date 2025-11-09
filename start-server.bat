@echo off
echo ========================================
echo   Ring Theory Visualizer - Localhost
echo ========================================
echo.
echo Starting local server on port 8080...
echo.
echo Open your browser and navigate to:
echo   http://localhost:8080
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.
python -m http.server 8080
