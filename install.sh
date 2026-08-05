#!/bin/bash
# Cerberus Shell Installation Script
# Author: Sudeepa Wanigarathna

set -e

echo "╔══════════════════════════════════════════════════════════╗"
echo "║     CERBERUS SHELL - Installation Script                ║"
echo "║     Author: Sudeepa Wanigarathna                        ║"
echo "╚══════════════════════════════════════════════════════════╝"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}[*] Installing Cerberus Shell...${NC}"

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo -e "${YELLOW}[!] Running as root${NC}"
fi

# Detect OS and install dependencies
if command -v apt &> /dev/null; then
    echo -e "${BLUE}[*] Detected Debian/Ubuntu based system${NC}"
    echo -e "${BLUE}[*] Installing dependencies...${NC}"
    sudo apt update
    sudo apt install -y g++ build-essential
elif command -v dnf &> /dev/null; then
    echo -e "${BLUE}[*] Detected Fedora/RHEL based system${NC}"
    echo -e "${BLUE}[*] Installing dependencies...${NC}"
    sudo dnf install -y gcc-c++ make
elif command -v pacman &> /dev/null; then
    echo -e "${BLUE}[*] Detected Arch based system${NC}"
    echo -e "${BLUE}[*] Installing dependencies...${NC}"
    sudo pacman -S gcc make
else
    echo -e "${YELLOW}[!] Could not detect package manager${NC}"
    echo -e "${YELLOW}[!] Please install g++ manually${NC}"
fi

# Download source
if [ -f "cerberus.cpp" ]; then
    echo -e "${BLUE}[*] Found cerberus.cpp${NC}"
else
    echo -e "${BLUE}[*] Downloading source...${NC}"
    wget -q https://raw.githubusercontent.com/sudeepa/cerberus-shell/main/cerberus.cpp
fi

# Compile
echo -e "${BLUE}[*] Compiling Cerberus Shell...${NC}"
g++ -std=c++17 -O2 -pthread -fno-stack-protector -z execstack -o cerberus cerberus.cpp

if [ -f "cerberus" ]; then
    echo -e "${GREEN}[+] Compilation successful!${NC}"
else
    echo -e "${RED}[-] Compilation failed!${NC}"
    exit 1
fi

# Install
echo -e "${BLUE}[*] Installing to /usr/local/bin/...${NC}"
sudo cp cerberus /usr/local/bin/
sudo chmod 755 /usr/local/bin/cerberus

# Create config directory
sudo mkdir -p /etc/cerberus
if [ -f "config.yaml" ]; then
    sudo cp config.yaml /etc/cerberus/
fi

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║     CERBERUS SHELL INSTALLED SUCCESSFULLY!              ║"
echo "║                                                         ║"
echo "║  Usage:                                                 ║"
echo "║    cerberus --ip you ip --port 4444                     ║"
echo "║                                                         ║"
echo "║  For help:                                              ║"
echo "║    cerberus --help                                      ║"
echo "║                                                         ║"
echo "║  Author: Sudeepa Wanigarathna                           ║"
echo "╚══════════════════════════════════════════════════════════╝"
