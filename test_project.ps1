# DevOps Project - Local Testing Script
# Run this script to test your project locally before uploading to GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  DevOps Project - Local Testing" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Check Python script
Write-Host "Test 1: Testing Python script..." -ForegroundColor Yellow
try {
    python hello.py
    Write-Host "✓ Python script works!" -ForegroundColor Green
} catch {
    Write-Host "✗ Python script failed!" -ForegroundColor Red
}
Write-Host ""

# Test 2: Check Linux script (requires Git Bash or WSL)
Write-Host "Test 2: Testing Linux script..." -ForegroundColor Yellow
if (Test-Path "scripts\sysinfo.sh") {
    Write-Host "✓ sysinfo.sh file exists" -ForegroundColor Green
    try {
        bash scripts/sysinfo.sh
        Write-Host "✓ Linux script works!" -ForegroundColor Green
    } catch {
        Write-Host "⚠ Could not run bash script (Git Bash or WSL required)" -ForegroundColor Yellow
    }
} else {
    Write-Host "✗ sysinfo.sh file not found!" -ForegroundColor Red
}
Write-Host ""

# Test 3: Check Dockerfile
Write-Host "Test 3: Checking Dockerfile..." -ForegroundColor Yellow
if (Test-Path "Dockerfile") {
    Write-Host "✓ Dockerfile exists" -ForegroundColor Green
    Write-Host "  To test Docker, run: docker build -t hello-devops ." -ForegroundColor Gray
} else {
    Write-Host "✗ Dockerfile not found!" -ForegroundColor Red
}
Write-Host ""

# Test 4: Check GitHub Actions workflow
Write-Host "Test 4: Checking GitHub Actions workflow..." -ForegroundColor Yellow
if (Test-Path ".github\workflows\ci.yml") {
    Write-Host "✓ GitHub Actions workflow exists" -ForegroundColor Green
} else {
    Write-Host "✗ GitHub Actions workflow not found!" -ForegroundColor Red
}
Write-Host ""

# Test 5: Check Nomad job file
Write-Host "Test 5: Checking Nomad job file..." -ForegroundColor Yellow
if (Test-Path "nomad\hello.nomad") {
    Write-Host "✓ Nomad job file exists" -ForegroundColor Green
} else {
    Write-Host "✗ Nomad job file not found!" -ForegroundColor Red
}
Write-Host ""

# Test 6: Check Loki setup documentation
Write-Host "Test 6: Checking Loki setup documentation..." -ForegroundColor Yellow
if (Test-Path "monitoring\loki_setup.txt") {
    Write-Host "✓ Loki setup documentation exists" -ForegroundColor Green
} else {
    Write-Host "✗ Loki setup documentation not found!" -ForegroundColor Red
}
Write-Host ""

# Test 7: Check README
Write-Host "Test 7: Checking README..." -ForegroundColor Yellow
if (Test-Path "README.md") {
    Write-Host "✓ README.md exists" -ForegroundColor Green
    $readme = Get-Content "README.md" -Raw
    if ($readme -match "\[Your Name Here\]") {
        Write-Host "⚠ Remember to update README.md with your name!" -ForegroundColor Yellow
    } else {
        Write-Host "✓ README appears to be personalized" -ForegroundColor Green
    }
} else {
    Write-Host "✗ README.md not found!" -ForegroundColor Red
}
Write-Host ""

# Summary
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Testing Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Update README.md with your name and GitHub username" -ForegroundColor White
Write-Host "2. Review UPLOAD_INSTRUCTIONS.md for GitHub upload steps" -ForegroundColor White
Write-Host "3. Test Docker build manually if needed" -ForegroundColor White
Write-Host "4. Upload to GitHub and verify CI/CD pipeline" -ForegroundColor White
Write-Host ""
Write-Host "Good luck with your submission! 🚀" -ForegroundColor Green
