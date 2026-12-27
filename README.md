# GhostFrame

> **Give your computer a goal. Let AI agents work through the steps.**

GhostFrame is an AI-powered desktop agent for Windows. It turns an outcome you describe into a persistent mission, gives desktop-capable agents tools to work through multi-step tasks, and keeps progress, memory, and human approvals visible in one application.

[![Latest Release](https://img.shields.io/github/v/release/Carlos21062009/ghostframe?display_name=tag)](https://github.com/Carlos21062009/ghostframe/releases)
[![Downloads](https://img.shields.io/github/downloads/Carlos21062009/ghostframe/total)](https://github.com/Carlos21062009/ghostframe/releases)
[![License](https://img.shields.io/github/license/Carlos21062009/ghostframe)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows%20x64-blue)](#system-requirements)
[![Built with Electron](https://img.shields.io/badge/Electron-33-47848f?logo=electron&logoColor=white)](https://www.electronjs.org/)

**Downloads:** [Windows installer](https://github.com/Carlos21062009/ghostframe/releases/latest) · [Source code](https://github.com/Carlos21062009/ghostframe/releases/latest)

[![Support GhostFrame on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/sparkresearch)

---

## What makes GhostFrame different?

Most AI chat apps return an answer. GhostFrame is designed around **computer work**: describe a goal, let an agent plan and act through multiple steps, and review the result. It is a desktop application—not an MCP server or a browser plugin.

### Core capabilities

- **Goal-based missions** — missions keep a goal, a cycle, verifiable subtasks, progress notes, and status. Repeating the same mission can resume its existing goal.
- **Desktop interaction** — Windows-oriented mouse and keyboard automation, an isolated agent browser, and tools for files, shell commands, and Python tasks.
- **Multi-agent workspace** — configure multiple teammates with different roles and model/provider settings.
- **Virtual worker swarm** — each run can deploy eight helper cursor roles for recon, scanning, synchronization, guarding, relay, mapping, ping, and logging. These are visual/tool-support workers, not eight separately billed LLM agents.
- **Live mind map** — inspect goals, plans, thoughts, actions, results, decisions, memory, and verification in a separate graph window.
- **Persistent memory** — local memory and app state are stored on the computer, with sanitization and recovery handling for corrupted data.
- **Provider routing and failover** — a catalog of 43 provider entries, OpenAI-compatible and other supported API protocols, health-aware routing, retries, and backoff.
- **Triggers and recurring work** — time-based, file, window, idle, and agent-chain events can start missions.
- **Human oversight** — approval prompts for sensitive actions, per-agent stop controls, and a global kill switch (`Ctrl` + `Alt` + `G`).

Features depend on the configured model/provider, credentials, operating system, and permissions. A feature marked as implemented is not necessarily verified against every real external service. See the [feature status](docs/audit/FEATURE_STATUS.md) and [test report](docs/audit/BUILD_AND_TEST_STATUS.md).

## Download

The [v1.4.0 GitHub Release](https://github.com/Carlos21062009/ghostframe/releases/tag/v1.4.0) has been created, but its Windows installer and complete source ZIP are **not attached yet**. Do not treat the page as a downloadable build until both files appear in its Assets section. The current `main` branch contains documentation and repository governance files; it does not yet contain the full application source tree. The prepared source archive and installer are available as separate release-package files and will be listed here once attached.

**Installer security note:** the Windows installer is not Authenticode-signed. Windows SmartScreen may display a warning. Download only from this repository's Releases page and verify the SHA-256 checksum shown in the release notes before running it.

## System requirements

- Windows x64 for the published NSIS installer.
- A desktop session for mouse, keyboard, overlay, and browser automation.
- Node.js 20.x and npm for development from source.
- An API key or compatible endpoint for the AI provider you configure. GhostFrame does not include paid model access; provider usage may incur charges.

The v1.4.0 build and UI checks were recorded on Windows 10 (build 17763) with Node.js 20.18.0. The minimum supported Windows version and macOS/Linux compatibility are not formally established. Although build targets exist for other desktop platforms, they are not part of the verified v1.4.0 installer release.

## Build from source

```bash
git clone https://github.com/Carlos21062009/ghostframe.git
cd ghostframe
npm ci
npm run dev
```

Useful validation and packaging commands:

```bash
npm run typecheck   # TypeScript check for the renderer
npm run build       # Build the Vite renderer and Electron main process
npm test            # Run the automated test suites
npm run dist        # Create the Windows x64 NSIS installer
```

Optional environment settings are documented in `.env.example`. Never commit a real `.env` file, provider key, token, or credential. Configure personal provider credentials in the application wherever possible.

## Languages and technology stack

GhostFrame's application stack is built around:

- **TypeScript** — Electron main process, agent runtime, desktop APIs, and application logic.
- **TSX / React** — desktop interface and interactive views.
- **JavaScript** — Node.js tooling and runtime ecosystem where applicable.
- **CSS** — interface styling.
- **PowerShell** — Windows-specific scripts and system integration.
- **JSON** — application, build, and tool configuration.

**Core technologies:** Electron 33, React, Vite, Node.js 20, npm, and TypeScript.

> GitHub's language bar is calculated automatically from source files committed to the repository. Listing a language here documents the project's technology stack, but does not change the language statistics. The current `main` branch does not yet include the full application source tree, so GitHub may continue to identify PowerShell as the primary language until the actual application source files are committed.

## Architecture at a glance

| Area | Location | Responsibility |
|---|---|---|
| Electron main process | `electron/main.ts` | Window lifecycle, IPC, kill switch, mission chaining |
| Agent runtime | `electron/agent.ts` | Mission loop, planning, tool execution, progress |
| Testable agent core | `electron/agentCore.ts` | Decision logic and policies without Electron dependencies |
| Worker swarm | `electron/swarm.ts` | Eight virtual helper-worker roles |
| Tool registry | `electron/tools.ts` | File, shell, Python, browser, mouse, and memory tools |
| AI providers | `electron/providers.ts` | Provider catalog, API protocols, failover |
| Memory and storage | `electron/memory.ts`, `electron/store.ts` | Local persistence and protected settings |
| Desktop UI | `src/` | React interface, views, overlays, and mind map |
| Tests | `scripts/` | Agent-core and provider-engine automated suites |
| Engineering docs | `docs/audit/` | Architecture, feature status, test evidence, security findings |

## Test status

The repository's audit records **117 automated tests passing** in the v1.4.0 validation environment: 76 agent-core tests and 41 provider-engine tests. It also records a successful renderer/Electron build, a successful renderer typecheck, and 23/23 UI captures. These are recorded project results, not a guarantee that every provider or every machine configuration has been tested.

Real-provider live checks were not run because they require external credentials and network access. The detailed record, including unverified items and known limitations, is in [`docs/audit/BUILD_AND_TEST_STATUS.md`](docs/audit/BUILD_AND_TEST_STATUS.md).

## Safety, privacy, and operating costs

GhostFrame can interact with the desktop and run commands. Use it only on a computer and in accounts where you have permission to act. Review proposed sensitive or irreversible actions, keep the application updated, and do not use autonomous automation as a substitute for your own review.

- Agent loops can continue until stopped and may consume API credits while the app is open. Monitor provider usage; use **Stop** or `Ctrl` + `Alt` + `G` when you want execution to end.
- Prompt-injection defenses, sandbox checks, and destructive-command guards reduce risk but do not eliminate it. Treat browser and web content as untrusted.
- On Windows, secrets stored by the app use Electron `safeStorage` backed by Windows DPAPI. This does not make the machine or an active session immune to compromise.
- Never paste passwords, recovery codes, payment data, or private keys into prompts, issues, screenshots, or logs.

Read [`SECURITY.md`](SECURITY.md) and the [security findings](docs/audit/SECURITY_FINDINGS.md) before using the application with sensitive workflows.

## Contributing

Bug reports, security reports, documentation improvements, and code contributions are welcome. Start with [`CONTRIBUTING.md`](CONTRIBUTING.md), review the [technical debt register](docs/audit/TECHNICAL_DEBT.md), and open an issue with clear reproduction steps. For security concerns, follow the private reporting instructions in [`SECURITY.md`](SECURITY.md) rather than opening a public issue.

## Project documentation

- [Feature status and verification levels](docs/audit/FEATURE_STATUS.md)
- [Current architecture](docs/audit/ARCHITECTURE_CURRENT.md)
- [Build and test status](docs/audit/BUILD_AND_TEST_STATUS.md)
- [Security findings](docs/audit/SECURITY_FINDINGS.md)
- [Technical debt](docs/audit/TECHNICAL_DEBT.md)
- [Changelog](CHANGELOG.md)
- [Engineering decisions](GHOSTFRAME_DECISIONS.md)
- [Risk register](GHOSTFRAME_RISK_REGISTER.md)

## License

GhostFrame is distributed under the MIT License. See [`LICENSE`](LICENSE) for the exact terms.

---

## GhostFrame em português (Brasil)

O **GhostFrame** é um agente de IA para desktop, com foco em executar tarefas no computador a partir de objetivos. Em vez de apenas responder em um chat, ele organiza missões persistentes, acompanha subtarefas, usa ferramentas de computador e mantém o usuário no controle de ações importantes.

**Principais recursos:** missões orientadas a objetivos; automação de mouse e teclado no Windows; vários agentes com papéis diferentes; oito cursores auxiliares por execução; mapa mental ao vivo; memória local; catálogo de 43 provedores de IA; failover; gatilhos por horário, arquivo, janela, ociosidade e outro agente; aprovações humanas e kill switch global.

**Download:** a [release v1.4.0](https://github.com/Carlos21062009/ghostframe/releases/tag/v1.4.0) já foi criada, mas o instalador e o ZIP completo do código-fonte ainda não estão anexados. Não considere a página um download funcional até que os dois arquivos apareçam na seção Assets. A branch `main` ainda contém apenas documentação e arquivos de governança. O instalador não possui assinatura Authenticode; confira o SHA-256 nas notas antes de executar.

**Desenvolvimento:** use Node.js 20.x, execute `npm ci` e `npm run dev`. Para validar, rode `npm run typecheck`, `npm run build` e `npm test`. Consulte os documentos de auditoria para distinguir recursos verificados daqueles que ainda precisam de validação em ambiente real.

**Atenção:** agentes podem executar comandos e controlar o computador. A automação contínua pode consumir créditos da API até que você pressione **PARAR** ou `Ctrl` + `Alt` + `G`. Revise ações sensíveis, nunca compartilhe credenciais em prompts e leia [`SECURITY.md`](SECURITY.md).

---

**GhostFrame — Make the impossible look easy.**