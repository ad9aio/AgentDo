<div align="center">
  <img src="docs/shots/agentdo-icon.png" width="84" height="84" alt="AgentDo" />
  <h1>AgentDo</h1>
  <p><strong>Claude Code or Codex won’t install or connect? AgentDo helps you fix it.</strong></p>
  <p>Free desktop app for Windows and macOS · no account needed · works with your own API key</p>
  <p>
    <a href="https://github.com/ad9aio/AgentDo/releases/latest"><img src="https://img.shields.io/github/v/release/ad9aio/AgentDo?style=flat-square&color=c94208&label=latest" alt="Latest release" /></a>
    <a href="https://github.com/ad9aio/AgentDo/releases"><img src="https://img.shields.io/github/downloads/ad9aio/AgentDo/total?style=flat-square&color=15803d&label=downloads" alt="Downloads" /></a>
  </p>
  <p>
    <a href="https://ad9.ai/en/">Website</a> · <a href="https://ad9.ai/zh/">中文</a> · <a href="https://ad9.ai/ru/">Русский</a> · <a href="https://ad9.ai/en/guides">Guides</a> · <a href="https://ad9.ai/en/help">Help</a>
  </p>
  <img src="docs/shots/home-hero-en.png" alt="AgentDo after installing Claude Code" width="100%" />
</div>

## Install

**Windows 10 / 11 (x64)**: [download the installer](https://github.com/ad9aio/AgentDo/releases/latest), or paste this into PowerShell:

```powershell
irm https://ad9.ai/win | iex
```

**macOS 11 or later (Apple silicon and Intel)**: [download the .dmg](https://github.com/ad9aio/AgentDo/releases/latest), or paste this into Terminal:

```sh
curl -fsSL https://ad9.ai/mac | sh
```

The installer for Windows has no code signature yet and the Mac app is not notarized by Apple yet, so both systems ask once before the first start. The [download page](https://ad9.ai/en/download) shows where to click. `SHA256SUMS.txt` is attached to every release.

## What it does on your computer

### Installs the tool

Pick Claude Code or Codex and click install. No Node.js? AgentDo installs that too. You see every step and can cancel at any time.

<img src="docs/shots/home-install-en.png" alt="AgentDo installing Claude Code step by step" width="100%" />

### Finds out why it cannot connect

The check looks at the settings Claude Code and Codex use now: a key that is rejected, a wrong address, a proxy that no longer runs, no connection. It says what is wrong in plain words and what to do next. It works with any provider and changes nothing.

<img src="docs/shots/home-check-en.png" alt="The check found a setting that points to a stopped local proxy" width="100%" />

### Changes settings, and can change them back

It saves your old settings first, so one click brings them back (installed software stays). If you ask the cloud AI assistant for help, it shows you the exact line it wants to change and waits for you to click Allow.

## Free and paid

| | Free | Plus, Pro, Max |
| --- | --- | --- |
| Install tools, check, back up and undo, guides | yes, no account needed | yes |
| Your own API key | yes | yes |
| Cloud AI assistant | a few questions, then a 7-day trial after sign-in | included |
| Model usage for Claude Code, Codex and other tools | no | daily quota, one key for all tools |

A tool needs a model to work: enter your own key, or buy a plan. Prices: [ad9.ai/en/pricing](https://ad9.ai/en/pricing). There is no automatic renewal.

## Tools

AgentDo works with 22 AI tools.

- **Installed by AgentDo on Windows (13):** Claude Code, Claude Desktop, Codex CLI, Codex Desktop, Claude for VS Code, Cline, Kilo Code, TRAE, Zed, OpenCode, CodeWhale, OpenClaw, Cherry Studio
- **Installed by AgentDo on macOS (6):** Claude Code, Codex CLI, OpenClaw, Claude for VS Code, Cline, Kilo Code
- **For the others** you get the official link and a guide: T3 Code, Orca, Paseo, CC Switch, Magpie, WorkBuddy, SillyTavern, Hermes Agent, STranslate

## Privacy

- Keys are kept in the Windows or macOS credential store and shown only in masked form.
- The usage report reads the session files of your AI tools to count tokens. This happens on your computer and is not uploaded.
- What the cloud assistant reads to answer you is sent to the cloud model. Folders such as Documents, Desktop and Downloads are read only after you click Allow.
- Encrypted product diagnostics are on by default. You can turn them off in Settings.

More: [privacy](https://ad9.ai/en/privacy) · [SECURITY.md](SECURITY.md) · [SIGNING_POLICY.md](SIGNING_POLICY.md)

## 中文

Claude Code、Codex 装不上、连不上？AgentDo 帮你搞定。点一下就安装，连不上时帮你找原因，改设置前先备份。免费，不用登录，可以用你自己的 API 密钥。下载和教程：[ad9.ai/zh](https://ad9.ai/zh/)

## Русский

Claude Code или Codex не ставится? Нет связи? AgentDo поможет: установка в один клик, помощь, если нет связи, и копия настроек перед каждой правкой. Бесплатно, без входа, работает с вашим ключом API. Загрузка и гайды: [ad9.ai/ru](https://ad9.ai/ru/)

## What’s new in 0.14.20

- Windows: Claude Desktop and Codex Desktop are installed from the maker's own package, with visible progress. When that address cannot be reached, AgentDo tries the Microsoft Store within seconds and says what else works.
- Claude Desktop, Cline and Kilo Code are now really connected. Zed and Cherry Studio show the one step that is left to you.
- A key or provider that a tool already had is set aside when you connect it and put back by "Remove my key". Settings files that cannot be read are left alone, and Undo keeps what you changed since.
- After an update the window is as you left it.

Known issues are listed in the [release notes](https://github.com/ad9aio/AgentDo/releases/tag/v0.14.20).

Earlier versions: [all releases](https://github.com/ad9aio/AgentDo/releases)

## Help

Questions and problems: [GitHub Issues](https://github.com/ad9aio/AgentDo/issues) or `ad9aio@gmail.com`
