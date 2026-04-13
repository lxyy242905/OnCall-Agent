# Upload documents to vector database
Write-Host "Uploading documents..." -ForegroundColor Green

$docsPath = "aiops-docs"
$uploadUrl = "http://localhost:9900/api/upload"

# Check service
Write-Host "Checking service status..." -ForegroundColor Yellow
try {
    $health = Invoke-WebRequest -Uri "http://localhost:9900/milvus/health" -TimeoutSec 5 -ErrorAction Stop
    Write-Host "Service is running" -ForegroundColor Green
} catch {
    Write-Host "Service not running! Please run start.ps1 first" -ForegroundColor Red
    exit 1
}

# Get files
$files = Get-ChildItem -Path $docsPath -Filter *.md

if ($files.Count -eq 0) {
    Write-Host "No markdown files found" -ForegroundColor Red
    exit 1
}

Write-Host "Found $($files.Count) documents" -ForegroundColor Cyan

# Upload files
$success = 0
$failed = 0

foreach ($file in $files) {
    Write-Host "Uploading: $($file.Name)" -ForegroundColor Yellow
    
    try {
        $result = curl.exe -s -X POST $uploadUrl -F "file=@$($file.FullName)"
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  Success" -ForegroundColor Green
            $success++
        } else {
            Write-Host "  Failed: $result" -ForegroundColor Red
            $failed++
        }
    } catch {
        Write-Host "  Failed: $_" -ForegroundColor Red
        $failed++
    }
    
    Start-Sleep -Milliseconds 500
}

# Summary
Write-Host ""
Write-Host "Upload Summary:" -ForegroundColor Cyan
Write-Host "  Success: $success" -ForegroundColor Green
Write-Host "  Failed: $failed" -ForegroundColor $(if ($failed -gt 0) { "Red" } else { "Green" })

if ($failed -eq 0) {
    Write-Host "All documents uploaded successfully!" -ForegroundColor Green
}
