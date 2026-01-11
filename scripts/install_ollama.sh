#!/bin/bash
# Ollama 安装脚本
# 支持 macOS 和 Linux

set -e

echo "==================================="
echo "  Ollama Installation Script"
echo "==================================="
echo ""

# 检测操作系统
OS="$(uname -s)"
echo "Detected OS: $OS"

case "$OS" in
  Darwin)
    echo "Installing Ollama for macOS..."
    # macOS 使用 brew 安装
    if command -v brew &> /dev/null; then
      brew install ollama
    else
      echo "Error: Homebrew not found. Please install from https://brew.sh"
      exit 1
    fi
    ;;

  Linux)
    echo "Installing Ollama for Linux..."
    # Linux 官方安装脚本
    curl -fsSL https://ollama.com/install.sh | sh
    ;;

  *)
    echo "Error: Unsupported OS: $OS"
    exit 1
    ;;
esac

echo ""
echo "==================================="
echo "  Ollama installed successfully!"
echo "==================================="
echo ""
echo "Start service:"
echo "  macOS:  brew services start ollama"
echo "  Linux:  systemctl start ollama"
echo ""
echo "Or run directly:"
echo "  ollama serve"
echo ""
