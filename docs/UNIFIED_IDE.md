# Unified IDE setup (Cursor + VS Code)

AiWorks is configured so **one workspace** works across editors without duplicate setup.

## How the pieces fit together

```
AiWorks.code-workspace  ──►  Cursor  (AI-native editor, VS Code fork)
         │                 ──►  VS Code (+ GitHub Copilot)
         │
AiWorks.sln             ──►  Visual Studio 2022 (Windows)

Shared config:
  .vscode/settings.json   launch, tasks, editor settings
  .vscode/extensions.json recommended extensions (VS Code)
  .cursor/rules/          Cursor Agent instructions
  .editorconfig           formatting for all editors
```

## Cursor vs VS Code

| Question | Answer |
|----------|----------|
| Can I install Cursor inside VS Code? | **No.** Cursor is a separate application (VS Code fork with built-in AI). |
| Can both use the same project? | **Yes.** Open `AiWorks.code-workspace` in either editor. |
| Where is AI in VS Code? | Install **GitHub Copilot** and **Copilot Chat** (listed in `.vscode/extensions.json`). |
| Where is AI in Cursor? | Built-in — plus project rules in `.cursor/rules/aiworks.mdc`. |

## First-time setup

### 1. Restore and build

```bash
dotnet restore AiWorks.sln
dotnet build AiWorks.sln
```

### 2. Choose your editor

**Cursor (recommended for AI-assisted work)**

```bash
cursor AiWorks.code-workspace
```

Import existing VS Code preferences once: **Cursor Settings → General → Account → Import from VS Code**.

**VS Code**

```bash
code AiWorks.code-workspace
```

Install recommended extensions when prompted, or run:

```bash
./scripts/setup-unified-ide.sh
```

**Visual Studio (Windows)**

Double-click `AiWorks.sln` or open from **File → Open → Project/Solution**.

### 3. Debug

- **F5** — launches `AiWorks (console)` (dry-run without API key)
- **Run and Debug** panel → **AiWorks (with prompt)** — passes a sample prompt

## Environment variables

Set in `.vscode/launch.json` `env` block, your shell, or User Secrets:

| Variable | Purpose |
|----------|---------|
| `OPENAI_API_KEY` | OpenAI API key |
| `DOTNET_ENVIRONMENT` | `Development` (default in launch config) |

User Secrets ID: `aiworks-visual-studio-sample`

```bash
dotnet user-secrets set "OpenAI:ApiKey" "sk-..." --project src/AiWorks
```

## Dev Container

1. Install the **Dev Containers** extension (VS Code or Cursor).
2. Open `AiWorks.code-workspace`.
3. Command Palette → **Dev Containers: Reopen in Container**.

The container includes .NET 9 and C# Dev Kit extensions; `postCreateCommand` runs `dotnet restore`.

## Keeping configs in sync

When you change debug or build settings:

1. Update `.vscode/launch.json` and `.vscode/tasks.json`
2. Mirror launch/tasks in `AiWorks.code-workspace` if you use multi-root settings there
3. Visual Studio uses `AiWorks.sln` + `.vscode` is ignored — use **Manage User Secrets** for the same keys

## Troubleshooting

| Issue | Fix |
|-------|-----|
| C# extension not loading | Install **C# Dev Kit** + **.NET Install Tool** from recommendations |
| F5 says program not found | Run **Tasks: Run Build Task** or `dotnet build AiWorks.sln` first |
| Copilot not in Cursor | Use Cursor's built-in AI; Copilot is a VS Code extension |
| Different settings in Cursor vs VS Code | Import VS Code profile into Cursor, or copy `settings.json` user folder |
