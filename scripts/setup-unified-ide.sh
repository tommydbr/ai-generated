#!/usr/bin/env bash
# Configures VS Code and documents Cursor for a single shared AiWorks workspace.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKSPACE="$ROOT/AiWorks.code-workspace"
EXTENSIONS=(
  "ms-dotnettools.csharp"
  "ms-dotnettools.csdevkit"
  "ms-dotnettools.vscode-dotnet-runtime"
  "EditorConfig.EditorConfig"
)

echo "=== AiWorks unified IDE setup ==="
echo "Repository: $ROOT"
echo ""

if command -v dotnet >/dev/null 2>&1; then
  echo "Restoring NuGet packages..."
  dotnet restore "$ROOT/AiWorks.sln"
  echo "Building solution..."
  dotnet build "$ROOT/AiWorks.sln" -v q
else
  echo "WARNING: dotnet not found. Install .NET 9 SDK: https://dot.net/download"
fi

echo ""
if command -v code >/dev/null 2>&1; then
  echo "Installing recommended VS Code extensions..."
  for ext in "${EXTENSIONS[@]}"; do
    code --install-extension "$ext" --force 2>/dev/null || echo "  (skip) $ext — install manually if needed"
  done
  echo ""
  echo "Opening workspace in VS Code..."
  code "$WORKSPACE" >/dev/null 2>&1 &
else
  echo "VS Code CLI (code) not found. Install from https://code.visualstudio.com/"
fi

echo ""
echo "=== One environment, three editors ==="
echo ""
echo "  Cursor (AI-native):  cursor $WORKSPACE"
echo "  VS Code (+ Copilot): code $WORKSPACE"
echo "  Visual Studio:       open AiWorks.sln (Windows only)"
echo ""
echo "Cursor is a VS Code fork — it reads the same .vscode/ folder and"
echo "AiWorks.code-workspace. Import VS Code settings into Cursor once:"
echo "  Cursor Settings > General > Account > Import from VS Code"
echo ""
echo "Press F5 in Cursor or VS Code to debug AiWorks."
