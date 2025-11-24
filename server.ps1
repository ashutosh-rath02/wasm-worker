# Simple HTTP server for WASM demo
# Requires Python 3

$port = 8000
$webDir = "web"

Write-Host "Starting HTTP server on http://localhost:$port" -ForegroundColor Green
Write-Host "Open http://localhost:$port/demo.html in your browser" -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop" -ForegroundColor Gray
Write-Host ""

# Try Python 3 first, then Python 2
if (Get-Command python3 -ErrorAction SilentlyContinue) {
    Set-Location $webDir
    python3 -m http.server $port
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    $pythonVersion = python --version 2>&1
    if ($pythonVersion -match "Python 3") {
        Set-Location $webDir
        python -m http.server $port
    } else {
        Write-Host "Python 3 is required. Please install Python 3." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "Python is not installed. Please install Python 3." -ForegroundColor Red
    Write-Host "Alternatively, you can use any HTTP server:" -ForegroundColor Yellow
    Write-Host "  - npx http-server web -p 8000" -ForegroundColor Cyan
    Write-Host "  - php -S localhost:8000 -t web" -ForegroundColor Cyan
    exit 1
}

