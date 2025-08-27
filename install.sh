#!/bin/bash

echo "🧘 Installing Zenify meditation CLI tool..."
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null && ! command -v python &> /dev/null; then
    echo "❌ Error: Python is not installed. Please install Python first."
    exit 1
fi

# Use python3 if available, otherwise use python
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
    PIP_CMD="pip3"
else
    PYTHON_CMD="python"
    PIP_CMD="pip"
fi

echo "✅ Found Python: $($PYTHON_CMD --version)"

# Install the package
echo "📦 Installing Zenify..."
$PIP_CMD install -e .

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Zenify installed successfully!"
    echo ""
    echo "Usage examples:"
    echo "  zen                    # Start interactive menu"
    echo "  zen --help            # Show all options"
    echo "  zen -s lotus -d 5     # 5-min lotus meditation"
    echo "  zen --stats           # Show statistics"
    echo "  zen --lang zh         # Set to Chinese"
    echo ""
    echo "Try it now: zen"
else
    echo "❌ Installation failed. Please check the error messages above."
    exit 1
fi