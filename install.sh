#!/bin/bash

# ZxD-Tool Installation Script - No GitHub Auth Required
# Modified for standalone installation

echo "=========================================="
echo "    ZxD-Tool Installation Script"
echo "    Modified for standalone setup"
echo "=========================================="

# Check if running on supported system
if ! command -v apt-get &> /dev/null && ! command -v yum &> /dev/null; then
    echo "Error: This script requires apt-get (Ubuntu/Debian) or yum (CentOS/RHEL)"
    exit 1
fi

# Function to install packages on Debian/Ubuntu
install_debian() {
    echo "[+] Installing packages for Debian/Ubuntu..."
    sudo apt-get update
    sudo apt-get install git -y
    sudo apt-get install golang -y
    sudo apt-get install perl -y
    sudo apt-get install python3 -y
    sudo apt-get install python2 -y || echo "Python2 not available, skipping..."
    sudo apt-get install python3-pip -y
    sudo apt-get install nodejs -y
    sudo apt-get install npm -y
    sudo apt-get install wget -y
    sudo apt-get install curl -y
}

# Function to install packages on CentOS/RHEL
install_centos() {
    echo "[+] Installing packages for CentOS/RHEL..."
    yum install git -y
    yum install golang -y
    yum install perl -y
    yum install python2 -y
    yum install python3 -y
    yum install python3-pip -y
    yum install nodejs -y
    yum install npm -y
    yum install wget -y
    yum install curl -y
}

# Detect and install based on system
if command -v apt-get &> /dev/null; then
    install_debian
elif command -v yum &> /dev/null; then
    install_centos
fi

# Navigate to tool directory
cd "$(dirname "$0")/.."

echo "[+] Installing Node.js dependencies..."
npm init -y 2>/dev/null || echo "npm init skipped"

# Install required npm packages (removed the ones that require external auth)
npm install requests 2>/dev/null || echo "Failed to install requests"
npm install https-proxy-agent 2>/dev/null || echo "Failed to install https-proxy-agent"
npm install crypto-random-string 2>/dev/null || echo "Failed to install crypto-random-string"
npm install events 2>/dev/null || echo "Failed to install events"
npm install fs 2>/dev/null || echo "Failed to install fs"
npm install net 2>/dev/null || echo "Failed to install net"
npm install cloudscraper 2>/dev/null || echo "Failed to install cloudscraper"
npm install request 2>/dev/null || echo "Failed to install request"
npm install hcaptcha-solver 2>/dev/null || echo "Failed to install hcaptcha-solver"
npm install randomstring 2>/dev/null || echo "Failed to install randomstring"
npm install cluster 2>/dev/null || echo "Failed to install cluster"

echo "[+] Installing Python dependencies..."
pip3 install -r requirements.txt 2>/dev/null || echo "Some Python packages may have failed to install"

# Try to install Chrome for some bypass methods
echo "[+] Attempting to install Google Chrome..."
if command -v apt-get &> /dev/null; then
    wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb 2>/dev/null || echo "Chrome download failed"
    sudo apt-get install ./google-chrome-stable_current_amd64.deb -y 2>/dev/null || echo "Chrome installation failed"
    rm -f google-chrome-stable_current_amd64.deb 2>/dev/null
fi

# Set file permissions
echo "[+] Setting file permissions..."
find . -type f -name "*.sh" -exec chmod +x {} \; 2>/dev/null
find . -type f -name "*.py" -exec chmod +x {} \; 2>/dev/null
find . -type f -name "*.pl" -exec chmod +x {} \; 2>/dev/null
find . -type f -name "*.js" -exec chmod +x {} \; 2>/dev/null
chmod +x * 2>/dev/null

# Increase file descriptor limit
echo "[+] Setting ulimit..."
ulimit -n 999999 2>/dev/null || echo "Could not set ulimit, you may need to set this manually"

echo "=========================================="
echo "    Installation Complete!"
echo "=========================================="
echo ""
echo "To start the tool:"
echo "  python3 c2.py"
echo ""
echo "Default credentials:"
echo "  Username: admin"
echo "  Password: admin"
echo ""
echo "Note: Some features may require additional manual configuration"
echo "=========================================="
