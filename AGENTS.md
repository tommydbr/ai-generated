# AGENTS.md

Guidance for AI agents working in this repository.

## Repository status

This is a **stub repository**: the only tracked project file is `README.md`. There is no application source, package manifest, test suite, linter config, or service definitions yet.

## Cursor Cloud specific instructions

### What is in scope today

- Clone/pull and work on files under `/workspace`.
- Use standard VM tooling when code is added later: Node.js (v22 via nvm), `pnpm`/`npm`/`yarn`, Python 3.12, and `git`.

### Services

| Service | Required | Notes |
|---------|----------|-------|
| *(none)* | — | No dev servers, databases, or containers are defined in this repo. |

### Lint / test / run

There are **no** `package.json`, `Makefile`, `pyproject.toml`, or similar entry points. Do not invent commands until the project adds them.

When application code lands, update this section with:

- The package manager and install command (match the lockfile in repo).
- Lint and test commands from CI or `package.json` scripts.
- How to start each service in **development** mode (not production builds).

### Git workflow

- Default branch: `main`.
- Feature branches for agents: `cursor/<descriptive-name>-03f3`.

### Update script behavior

The VM startup update script is intentionally a no-op (`true`) because there are no dependency manifests to refresh. Once dependencies exist, change the update script to the minimal install command only (e.g. `pnpm install`), not dev-server startup.
