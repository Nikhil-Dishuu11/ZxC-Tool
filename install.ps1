# ZxD-Tool Installation Script for Windows
# Modified for standalone installation - No GitHub Auth Required

Write-Host "==========================================" -ForegroundColor Green
Write-Host "    ZxD-Tool Installation Script" -ForegroundColor Green
Write-Host "    Modified for Windows setup" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

# Check if running as administrator
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "This script should be run as Administrator for best results"
}

# Navigate to tool directory
$toolPath = Split-Path -Parent $PSScriptRoot
Set-Location $toolPath

Write-Host "[+] Checking for required software..." -ForegroundColor Yellow

# Check for Python
if (!(Get-Command python -ErrorAction SilentlyContinue) -and !(Get-Command python3 -ErrorAction SilentlyContinue)) {
    Write-Host "[-] Python not found. Please install Python 3.7+" -ForegroundColor Red
    Write-Host "    Download from: https://www.python.org/downloads/" -ForegroundColor Yellow
} else {
    Write-Host "[+] Python found" -ForegroundColor Green
}

# Check for Node.js
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "[-] Node.js not found. Please install Node.js" -ForegroundColor Red
    Write-Host "    Download from: https://nodejs.org/" -ForegroundColor Yellow
} else {
    Write-Host "[+] Node.js found" -ForegroundColor Green
}

# Check for Go
if (!(Get-Command go -ErrorAction SilentlyContinue)) {
    Write-Host "[-] Go not found (optional). Download from: https://golang.org/dl/" -ForegroundColor Yellow
} else {
    Write-Host "[+] Go found" -ForegroundColor Green
}

Write-Host "[+] Installing Node.js dependencies..." -ForegroundColor Yellow

# Initialize npm project if needed
if (!(Test-Path "package.json")) {
    npm init -y 2>$null
}

# Install npm packages
$npmPackages = @(
    "requests",
    "https-proxy-agent", 
    "crypto-random-string",
    "events",
    "fs",
    "net", 
    "cloudscraper",
    "request",
    "hcaptcha-solver",
    "randomstring",
    "cluster"
)

foreach ($package in $npmPackages) {
    try {
        Write-Host "  Installing $package..." -ForegroundColor Gray
        npm install $package 2>$null
    } catch {
        Write-Host "  Failed to install $package" -ForegroundColor Red
    }
}

Write-Host "[+] Installing Python dependencies..." -ForegroundColor Yellow

# Install Python requirements
if (Test-Path "requirements.txt") {
    try {
        pip install -r requirements.txt
    } catch {
        try {
            pip3 install -r requirements.txt
        } catch {
            Write-Host "  Some Python packages may have failed to install" -ForegroundColor Red
        }
    }
}

Write-Host "[+] Setting up proxies file..." -ForegroundColor Yellow

# Create a basic proxies file if it doesn't exist
if (!(Test-Path "proxies.txt")) {
    @"
# Add your proxy list here
# Format: IP:PORT
# Example:
# 127.0.0.1:8080
# 192.168.1.1:3128
"@ | Out-File -FilePath "proxies.txt" -Encoding UTF8
    Write-Host "  Created proxies.txt template" -ForegroundColor Gray
}

Write-Host "==========================================" -ForegroundColor Green
Write-Host "    Installation Complete!" -ForegroundColor Green  
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "To start the tool:" -ForegroundColor Cyan
Write-Host "  python c2.py" -ForegroundColor White
Write-Host ""
Write-Host "Default credentials:" -ForegroundColor Cyan
Write-Host "  Username: admin" -ForegroundColor White
Write-Host "  Password: admin" -ForegroundColor White
Write-Host ""
Write-Host "Important Notes:" -ForegroundColor Yellow
Write-Host "- Make sure to add proxies to proxies.txt" -ForegroundColor Gray
Write-Host "- This tool is for educational purposes only" -ForegroundColor Gray
Write-Host "- Follow all local laws and regulations" -ForegroundColor Gray
Write-Host "==========================================" -ForegroundColor Green
