#!/bin/bash

# macOS Screen MCP Setup Script

echo "🍎 macOS Screen MCP Server Setup"
echo "================================"

# Get the current directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/venv"

# Check if virtual environment exists
if [ ! -d "$VENV_DIR" ]; then
    echo "Creating virtual environment..."
    python3 -m venv "$VENV_DIR"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source "$VENV_DIR/bin/activate"

# Install the package
echo "Installing macos-screen-mcp..."
pip install -e .

# Get the absolute path to the python executable
PYTHON_PATH=$(which python)

echo ""
echo "✅ Installation complete!"
echo ""
echo "📋 To configure Claude Desktop, add this to your claude_desktop_config.json:"
echo ""
echo "{"
echo "  \"mcpServers\": {"
echo "    \"macos-screen\": {"
echo "      \"command\": \"$PYTHON_PATH\","
echo "      \"args\": [\"-m\", \"macos_screen_mcp\"],"
echo "      \"env\": {}"
echo "    }"
echo "  }"
echo "}"
echo ""
echo "🔧 Your claude_desktop_config.json is located at:"
echo "   ~/Library/Application Support/Claude/claude_desktop_config.json"
echo ""
echo "🚀 To test the server, run:"
echo "   source $VENV_DIR/bin/activate && python -m macos_screen_mcp"