# AGENTS.md

Guidance for AI agents working in this repository.

## Product

**AiWorks** — a .NET 9 console app using `Microsoft.Extensions.AI` with OpenAI. Opens in **Visual Studio 2022** via `AiWorks.sln`.

## Cursor Cloud specific instructions

### Toolchain

- .NET SDK 9.0+ (`global.json` pins 9.0.x). Cloud VMs may need:

  ```bash
  export PATH="$HOME/.dotnet:$PATH"
  ```

  Install SDK if missing: https://dot.net/v1/dotnet-install.sh

### Services

| Service | Required | Notes |
|---------|----------|-------|
| AiWorks console | Yes | No background server; single `dotnet run` process |
| OpenAI API | Optional | Without `OPENAI_API_KEY` / User Secrets, app dry-runs |

### Lint / test / run

| Task | Command |
|------|---------|
| Restore | `dotnet restore AiWorks.sln` |
| Build | `dotnet build AiWorks.sln` |
| Run (dry-run) | `dotnet run --project src/AiWorks` |
| Run (with prompt) | `dotnet run --project src/AiWorks -- "Your prompt"` |

There is no separate linter or test project yet. Use `dotnet build` as the primary quality gate.

### Visual Studio (Windows)

Agents on Linux cannot launch Visual Studio. Document VS steps in README for users on Windows. User Secrets ID: `aiworks-visual-studio-sample`.

### Git workflow

- Default branch: `main`
- Agent feature branches: `cursor/<descriptive-name>-03f3`

### Update script

Run `dotnet restore AiWorks.sln` on VM startup to refresh NuGet packages.
