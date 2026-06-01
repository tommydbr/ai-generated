# ai-generated

All AI generated code — **AiWorks** is a .NET 9 console sample using [Microsoft.Extensions.AI](https://learn.microsoft.com/dotnet/ai/) with OpenAI.

## One development environment (Cursor + VS Code + Visual Studio)

This repo uses a **shared workspace** so you can pick one editor without reconfiguring the project:

| Editor | Open this file | AI assistance |
|--------|----------------|---------------|
| **[Cursor](https://cursor.com/)** | `AiWorks.code-workspace` | Built-in Agent, Tab, Composer (`.cursor/rules/`) |
| **[VS Code](https://code.visualstudio.com/)** | `AiWorks.code-workspace` | GitHub Copilot extension (recommended) |
| **[Visual Studio 2022](https://visualstudio.microsoft.com/vs/)** | `AiWorks.sln` | GitHub Copilot in VS |

Cursor is a fork of VS Code — both read the same `.vscode/` settings, launch configs, and tasks. You do **not** install Cursor inside VS Code; instead, open the same workspace in either app.

### Quick setup

```bash
chmod +x scripts/setup-unified-ide.sh
./scripts/setup-unified-ide.sh
```

Or manually:

```bash
dotnet restore AiWorks.sln
cursor AiWorks.code-workspace    # or: code AiWorks.code-workspace
```

Press **F5** to build and debug AiWorks.

### Sync Cursor with your VS Code setup (one time)

1. In **Cursor**: `Cursor Settings` → **General** → **Account** → **Import from VS Code**
2. This copies extensions, themes, keybindings, and user settings from VS Code into Cursor.

See [docs/UNIFIED_IDE.md](docs/UNIFIED_IDE.md) for full details.

### Dev Container (optional)

Open `AiWorks.code-workspace` in VS Code or Cursor and choose **Reopen in Container** for a reproducible .NET 9 environment.

## Prerequisites

| Tool | Version |
|------|---------|
| [.NET SDK](https://dotnet.microsoft.com/download) | 9.0+ |
| Cursor or VS Code | Latest |
| Visual Studio 2022 (optional, Windows) | 17.12+ |

## Configure OpenAI (optional)

Without an API key the app runs in **dry-run** mode.

**User Secrets** (Visual Studio, VS Code, or CLI):

```bash
dotnet user-secrets set "OpenAI:ApiKey" "sk-your-key" --project src/AiWorks
dotnet user-secrets set "OpenAI:Model" "gpt-4o-mini" --project src/AiWorks
```

Or set `OPENAI_API_KEY` in your environment / launch profile.

## Command line

```bash
dotnet run --project src/AiWorks -- "Explain what AiWorks does in one sentence."
```

## Solution layout

```
AiWorks.code-workspace   # Open in Cursor or VS Code
AiWorks.sln              # Open in Visual Studio
src/AiWorks/             # Console app
.vscode/                 # Shared debug/tasks/settings
.cursor/rules/           # Cursor AI project rules
.devcontainer/           # Optional containerized dev environment
```
