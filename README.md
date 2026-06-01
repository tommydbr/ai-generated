# ai-generated

All AI generated code — **AiWorks** is a .NET 9 console sample that uses [Microsoft.Extensions.AI](https://learn.microsoft.com/dotnet/ai/) and opens in **Visual Studio 2022**.

## Prerequisites

| Tool | Version |
|------|---------|
| [Visual Studio 2022](https://visualstudio.microsoft.com/vs/) | 17.12+ with **.NET desktop development** workload |
| [.NET SDK](https://dotnet.microsoft.com/download) | 9.0+ |

On Linux/macOS you can use `dotnet` CLI only (Visual Studio IDE is Windows-only).

## Open in Visual Studio

1. Clone this repository.
2. Double-click **`AiWorks.sln`** (or **File → Open → Project/Solution** in Visual Studio).
3. Set **AiWorks** as the startup project (bold name in Solution Explorer).
4. Press **F5** to build and run.

## Configure OpenAI (optional)

Without an API key the app runs in **dry-run** mode and prints setup instructions.

**Option A — User Secrets (recommended in Visual Studio)**

1. Right-click the **AiWorks** project → **Manage User Secrets**.
2. Add:

```json
{
  "OpenAI": {
    "ApiKey": "sk-your-key-here",
    "Model": "gpt-4o-mini"
  }
}
```

**Option B — Environment variable**

```bash
set OPENAI_API_KEY=sk-your-key-here
```

## Command line (all platforms)

```bash
dotnet restore AiWorks.sln
dotnet build AiWorks.sln
dotnet run --project src/AiWorks -- "Explain what AiWorks does in one sentence."
```

## GitHub Copilot in Visual Studio

For AI-assisted editing inside the IDE, enable [GitHub Copilot](https://learn.microsoft.com/visualstudio/ide/ai-assisted-development-visual-studio) in Visual Studio 2022 (17.8+). Copilot complements this sample app — it helps you write code; AiWorks demonstrates calling an LLM from your own .NET app.

## Solution layout

```
AiWorks.sln
src/AiWorks/          # Console app (Microsoft.Extensions.AI + OpenAI)
```
