# AGENTS.md

Guidance for AI agents working in this repository.

## Product

**AiWorks** — a .NET 9 console app using `Microsoft.Extensions.AI` with OpenAI.

## Unified IDE

Open **`AiWorks.code-workspace`** in Cursor or VS Code (shared `.vscode/` config). Open **`AiWorks.sln`** in Visual Studio on Windows. See `docs/UNIFIED_IDE.md`.

## Cursor Cloud specific instructions

### Toolchain

- .NET SDK 9.0+ (`global.json` pins 9.0.x). Cloud VMs may need:

  ```bash
  export PATH="$HOME/.dotnet:$PATH"
  ```

- Unified IDE setup script: `./scripts/setup-unified-ide.sh`

### Services

| Service | Required | Notes |
|---------|----------|-------|
| AiWorks console | Yes | Single `dotnet run` process |
| OpenAI API | Optional | Dry-run without key |

### Lint / test / run

| Task | Command |
|------|---------|
| Restore | `dotnet restore AiWorks.sln` |
| Build | `dotnet build AiWorks.sln` |
| Run | `dotnet run --project src/AiWorks` |
| IDE setup | `./scripts/setup-unified-ide.sh` |

Use `dotnet build` as the primary quality gate (no separate test project yet).

### Cursor vs VS Code on Cloud VMs

- Cursor cannot be installed *inside* VS Code; both are separate apps sharing this repo's workspace file.
- On Linux VMs, launch VS Code with: `code AiWorks.code-workspace`
- Cursor project rules live in `.cursor/rules/aiworks.mdc`

### Git workflow

- Default branch: `main`
- Agent feature branches: `cursor/<descriptive-name>-03f3`

### Update script

```bash
export PATH="$HOME/.dotnet:$PATH"
dotnet restore AiWorks.sln
```
