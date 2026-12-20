# SkyShield AI — One-Click Full-Stack Launcher (Windows PowerShell)
# Starts FastAPI ML Backend (port 8000) and Vite React Frontend (port 5173)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

if (-not (Test-Path "$Root\backend\.venv\Scripts\python.exe")) {
    Write-Host "ERROR: backend\.venv not found. Run setup instructions in README.md first." -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "$Root\backend\data\skyshield.db")) {
    Write-Host "Building SQLite database from raw-data..." -ForegroundColor Cyan
    & "$Root\backend\.venv\Scripts\python.exe" -m backend.app.data_pipeline
}

if (-not (Test-Path "$Root\SkyShield_AI\models\severity_model.joblib")) {
    Write-Host "Training ML models..." -ForegroundColor Cyan
    & "$Root\backend\.venv\Scripts\python.exe" -m backend.app.train_models
}

Write-Host "Starting SkyShield AI FastAPI Backend on http://127.0.0.1:8000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$Root'; .\backend\.venv\Scripts\python.exe -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000"

Start-Sleep -Seconds 2
Write-Host "Starting SkyShield AI Frontend on http://localhost:5173 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$Root'; npm run dev"

Write-Host ""
Write-Host "SkyShield AI is launching!" -ForegroundColor White
Write-Host "  Dashboard : http://localhost:5173"
Write-Host "  API Docs  : http://127.0.0.1:8000/docs"
