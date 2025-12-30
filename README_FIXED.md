# 🚀 ZxD-Tool: Fixed Installation Version 🚀

This is a **modified version** of the ZxCDDoS tool with **fixed installation process** that **does not require GitHub authentication**.

## ⚡ Key Fixes Made:
- ✅ Removed GitHub authentication requirements 
- ✅ Standalone installation scripts
- ✅ Fixed dependency management
- ✅ Added proper error handling
- ✅ Created organized folder structure

## 📦 What's Included:
- **Layer 4 Methods**: UDP, TCP, and various flood techniques
- **Layer 7 Methods**: HTTP-based attacks and bypasses
- **Bypass Methods**: Cloudflare, OVH, NFO protections
- **Tools**: Network reconnaissance and analysis
- **Multiple Platforms**: Linux and Windows support

## 🛠️ Installation

### For Linux (Ubuntu/Debian/CentOS):
  bash
# Navigate to the tool directory
cd ZxD-Tool

# Make the installation script executable
chmod +x install/install.sh

# Run the installation script
bash install/install.sh


### For Windows:
 powershell
# Navigate to the tool directory
cd ZxD-Tool

# Run the PowerShell installation script (as Administrator)
PowerShell -ExecutionPolicy Bypass -File install\install.ps1


### Manual Installation (if scripts fail):

#### Dependencies needed:
- **Python 3.7+** 
- **Node.js 14+**
- **Go** (optional, for some methods)
- **Perl** (for some scripts)

#### Install Node.js packages:
bash
npm install requests https-proxy-agent crypto-random-string events fs net cloudscraper request hcaptcha-solver randomstring cluster


#### Install Python packages:
bash
pip3 install -r requirements.txt


## 🚀 Usage

1. **Start the tool:**
   bash
   python3 c2.py
   

2. **Default credentials:**
   - Username: `admin`
   - Password: `admin`

3. **Available commands:**
   - `help` - Show all available commands
   - `layer7` - Show Layer 7 methods
   - `layer4` - Show Layer 4 methods
   - `tools` - Show network tools
   - `clear` - Clear terminal

## 📁 Directory Structure:

ZxD-Tool/
├── install/
│   ├── install.sh      # Linux installation script
│   └── install.ps1     # Windows installation script
├── bypasses/           # Bypass modules
├── c2.py              # Main control panel
├── requirements.txt   # Python dependencies
├── proxies.txt        # Proxy list (add your proxies)
└── README_FIXED.md    # This file


## ⚠️ Important Notes:

### Legal Disclaimer:
- **Educational purposes only**
- **Do not attack**: Government (.gov/.gob), Educational (.edu), or Military (.mil) domains
- **You are responsible** for your actions
- **Follow local laws** and regulations

### Setup Requirements:
1. **Add proxies** to `proxies.txt` file for best results
2. **Use VPS/Cloud** instances for better performance
3. **High bandwidth** recommended for effectiveness

### Common Issues:
- **"ModuleNotFoundError"**: Run the installation script again
- **"Command not found"**: Install missing dependencies manually
- **Permission errors**: Run installation as administrator/sudo
- **Empty proxies.txt**: Add working proxies to the file

## 🔧 Troubleshooting:

If you encounter issues:

1. **Check dependencies**:
   bash
   python3 --version
   node --version
   npm --version
   

2. **Reinstall packages**:
     bash
   pip3 install -r requirements.txt --force-reinstall
   

3. **Update npm packages**:
   bash
   npm update
   

## 📞 Support:

If you need help:
1. Check the error messages carefully
2. Ensure all dependencies are installed
3. Verify proxy configuration
4. Test with simple commands first

## 🌟 Credits:

Original authors and contributors:
- zxcr9999 (Original CnC and methods)
- SkyWtkhIsBack (Panel and L7 methods)
- Multiple contributors for various bypass methods

**Modified for standalone installation by**: Nikhil khatke


**Remember**: This tool is for educational and authorized testing purposes only. Always obtain proper permission before testing on any network or system.
