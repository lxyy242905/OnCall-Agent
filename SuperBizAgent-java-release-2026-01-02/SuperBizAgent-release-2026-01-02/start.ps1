# SuperBizAgent Startup Script

Write-Host "========================================" -ForegroundColor Green
Write-Host "  SuperBizAgent Startup Script" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# 1. Set Java 17 Environment
Write-Host "[Step 1/3] Setting Java 17 Environment..." -ForegroundColor Yellow
$env:JAVA_HOME = "C:\Program Files\Java\java17"
$env:Path = "D:\maven\apache-maven-3.9.4\bin;$env:JAVA_HOME\bin;$env:Path"
Write-Host "Success: Java version: " -NoNewline
java -version 2>&1 | Select-String "version" | ForEach-Object { Write-Host $_ -ForegroundColor Green }

# 2. Set API Key
Write-Host ""
Write-Host "[Step 2/3] Setting DashScope API Key..." -ForegroundColor Yellow
$env:DASHSCOPE_API_KEY = "sk-11d5b6995f994187bb779c33f37962fb"
Write-Host "Success: API Key configured" -ForegroundColor Green

# 3. Start Application
Write-Host ""
Write-Host "[Step 3/3] Starting Spring Boot Application..." -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

try {
    D:\maven\apache-maven-3.9.4\bin\mvn.cmd spring-boot:run
} catch {
    Write-Host ""
    Write-Host "Error: Startup failed!" -ForegroundColor Red
    Write-Host "Error message: $_" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}
