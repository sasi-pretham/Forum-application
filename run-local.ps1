# PowerShell script to run the forum application locally

Write-Host "Starting Forum Application..." -ForegroundColor Green

# Check if MySQL is running
$mysqlRunning = Test-NetConnection -ComputerName localhost -Port 3306 -InformationLevel Quiet -WarningAction SilentlyContinue

if (-not $mysqlRunning) {
    Write-Host "MySQL is not running on port 3306" -ForegroundColor Yellow
    Write-Host "Starting MySQL with Docker..." -ForegroundColor Yellow
    docker-compose up -d mysql
    Start-Sleep -Seconds 5
}

# Start backend in background
Write-Host "Starting Backend..." -ForegroundColor Green
$backendJob = Start-Job -ScriptBlock {
    Set-Location $using:PWD
    Set-Location backend
    mvn spring-boot:run
}

# Wait a bit for backend to start
Start-Sleep -Seconds 10

# Start frontend
Write-Host "Starting Frontend..." -ForegroundColor Green
Set-Location frontend
npm start

# Cleanup on exit
Register-ObjectEvent -InputObject ([System.Console]) -EventName CancelKeyPress -Action {
    Write-Host "`nStopping services..." -ForegroundColor Yellow
    Stop-Job $backendJob
    Remove-Job $backendJob
    docker-compose stop
}

