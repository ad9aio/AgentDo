<div align="center">
  <img src="docs/shots/lulu-icon.png" width="76" height="76" alt="AgentDo Lulu Mascot" />
  <h1>AgentDo (ad9.ai)</h1>
  <p><strong>One-Click AI App Installer, Scenario-First Tuning Companion &amp; Local Smart Gateway for Windows 10/11 &amp; macOS Universal2</strong></p>
  <p>面向 Windows 10/11 与 macOS (Apple Silicon + Intel) 的轻量级 AI 软件一键装机、场景罗盘、高手秘籍调优与 1 秒快照回滚伴侣（内置助手：噜噜 🍊）</p>
  <p>
    <a href="https://github.com/ad9aio/AgentDo/releases/latest"><img src="https://img.shields.io/github/v/release/ad9aio/AgentDo?style=flat-square&color=d97757&label=Latest%20Release" alt="Latest Release" /></a>
    <a href="https://github.com/ad9aio/AgentDo/releases"><img src="https://img.shields.io/github/downloads/ad9aio/AgentDo/total?style=flat-square&color=1f883d&label=Downloads" alt="GitHub Downloads" /></a>
    <a href="https://github.com/ad9aio/AgentDo/stargazers"><img src="https://img.shields.io/github/stars/ad9aio/AgentDo?style=flat-square&color=f59e0b&label=Stars" alt="GitHub Stars" /></a>
    <a href="https://github.com/ad9aio/AgentDo/actions/workflows/verify-manifests.yml"><img src="https://github.com/ad9aio/AgentDo/actions/workflows/verify-manifests.yml/badge.svg" alt="Verify Release Manifests" /></a>
  </p>
  <p>
    <a href="https://ad9.ai">Official Website (ad9.ai)</a> ·
    <a href="https://ad9.ai/guides">Practical AI Guides (/guides)</a> ·
    <a href="https://github.com/ad9aio/AgentDo/releases/latest">Download v0.3.0 Installers</a> ·
    <a href="docs/AgentDo_Official_Guide.pdf">Official PDF Guide</a> ·
    <a href="SECURITY.md">Security Architecture</a>
  </p>
</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/shots/win11-workbench-zh-dark.png" />
  <img src="docs/shots/win11-workbench-zh.png" alt="AgentDo v0.3.0 Workbench — Light and Dark Mode with 22 Authentic AI App Logos" width="100%" />
</picture>

---

## Quick Install / 一键极速安装 / Быстрая установка

### Windows 10 / 11 (x64)

- **Direct Installer (`.exe`, ~4.0 MB)**: [**Download `AgentDo-0.3.0-windows-x64-setup.exe`**](https://github.com/ad9aio/AgentDo/releases/download/v0.3.0/AgentDo-0.3.0-windows-x64-setup.exe)
- **One-Line PowerShell** (auto-verifies `SHA-256` before silent install):
  ```powershell
  irm https://ad9.io/win | iex
  ```

### macOS 11+ Universal2 (Apple Silicon M1–M4 + Intel)

- **Direct Disk Image (`.dmg`, ~8.4 MB)**: [**Download `AgentDo-0.3.0-macos-universal.dmg`**](https://github.com/ad9aio/AgentDo/releases/download/v0.3.0/AgentDo-0.3.0-macos-universal.dmg)
- **One-Line Terminal** (auto-verifies `SHA-256` and installs `/Applications/AgentDo.app`):
  ```sh
  curl -fsSL https://ad9.io/mac | sh
  ```

---

## What's New in `v0.3.0`

- **22 Authentic Vector AI App Logos**: Instant visual recognition across the Desktop Workbench, Scenario Compass, and [ad9.ai/guides](https://ad9.ai/guides) in both Light and Dark OS modes.
- **OS Keychain & Windows DPAPI Credential Vault**: Local API keys are stored in macOS Keychain (`io.ad9.AgentDo`) or Windows DPAPI (`CurrentUser`), scrubbed from plaintext disk state, and zeroized in memory.
- **`v2` Sealed Envelope Security**: End-to-end `X25519 + HKDF-SHA256 + ChaCha20-Poly1305 + Ed25519` authenticated control-plane encryption, replay defense, and AV-clean reproducible PE/Mach-O builds (`CFG`, `/CETCOMPAT`, `/Brepro`).
- **Official GitHub Releases & Signed Manifests**: Single canonical installers, `SHA256SUMS.txt`, and offline Ed25519-signed `manifest.signed.json` (`ad9-manifest-prod-2026-v1`).

---

## 22 Supported AI Apps & Agents

| Category | Supported Tools |
| --- | --- |
| **Desktop Cowork & Coding Agents** | `Claude Desktop`, `Claude Code`, `Codex Desktop`, `Codex CLI`, `VS Code + Claude`, `TRAE`, `Cline`, `Kilo Code`, `Zed AI`, `T3 Code`, `OpenCode`, `Orca`, `CodeWhale` |
| **24/7 Remote & Autonomous Agents** | `OpenClaw` (Feishu / Telegram), `Hermes Agent`, `Paseo`, `WorkBuddy` |
| **Knowledge Base, Roleplay & Translation** | `Cherry Studio`, `SillyTavern`, `STranslate`, `CC Switch`, `Magpie` |

---

## Repository Contents

- [`releases/manifest.json`](releases/manifest.json) & [`releases/manifest-mac.json`](releases/manifest-mac.json) — Live SHA-256 & version metadata consumed by `ad9.ai`, `win.ps1`, and `mac.sh`
- [`releases/SHA256SUMS.txt`](releases/SHA256SUMS.txt) — Canonical SHA-256 checksums for `v0.3.0` release assets
- [`blueprints/catalog.public.json`](blueprints/catalog.public.json) — Public index of all 22 AI tool blueprints and 9 Pro presets
- [`docs/AgentDo_Official_Guide.pdf`](docs/AgentDo_Official_Guide.pdf) — Trilingual (`中文` / `English` / `Русский`) illustrated user manual
- [`DESIGN.md`](DESIGN.md) & [`SECURITY.md`](SECURITY.md) — Design system specification & cryptographic security documentation

If AgentDo saves you setup time, feel free to check out the [**v0.3.0 Release Notes**](https://github.com/ad9aio/AgentDo/releases/latest), react with 👍/🚀, or leave a ⭐ **Star** on this repository!
