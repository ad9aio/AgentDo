# AgentDo v0.2.0 (Windows x64 & macOS Universal2)

## 中文发布说明

**AgentDo v0.2.0** 是面向 Windows 10 / 11 与 macOS (Apple Silicon + Intel Universal2) 的 Apple HIG 极简风 AI 软件一键安装、场景罗盘选型、高手最佳实践调教与本地智能网关伴侣（内置助手：噜噜 🍊）。

- **macOS (M 系列芯片 & Intel 通用版) 一行终端快速安装**（自动校验 SHA-256）：
  ```sh
  curl -fsSL https://ad9.io/mac | sh
  ```
  或直接下载安装包：[AgentDo-macOS-universal.dmg](https://ad9.io/download/mac)
- **Windows 10 / 11 一行 PowerShell 快速安装**（自动校验 SHA-256）：
  ```powershell
  irm https://ad9.io/win | iex
  ```
  或直接下载安装包：[AgentDo-Setup-latest.exe](https://ad9.io/download/windows)
- **v0.2.0 核心更新**：
  - **原生 macOS Universal2 客户端正式上线**：单包同时原生支持 Apple Silicon (`arm64`) 与 Intel (`x86_64`)，静默常驻与秒级唤醒体验一致
  - **3 秒场景罗盘 & 首日开箱指令**：面向听说过 Agent 但不知如何选型或提问的用户，按真实任务直给软件对比与一键复制开箱提示词，支持噜噜底部一键快问
  - **Apple 原生跟随系统深色模式 (Dark Mode)**：桌面端与官网全量支持 `#000000` / `#1C1C1E` 原生暗色外观，自动跟随操作系统切换
  - **全新三语实战指南频道 (`/guides`)**：访问 [https://ad9.ai/guides](https://ad9.ai/guides) 获取零门槛选型对比、提示词模板与省流攻略（支持 RSS 订阅 [https://ad9.ai/feed.xml](https://ad9.ai/feed.xml)）
  - **22 款主流 AI 软件 + 9 套 Pro 秘籍 + 1 秒快照回滚**：Free 档提供 30 天免费精灵装机排障陪伴，Plus (¥115) / Pro (¥360) / Max (¥820) 解锁通用 `https://api.ad9.io` 密钥与全软件自动打通

---

## English Release Notes

**AgentDo v0.2.0** is a lightweight Apple HIG minimalist desktop AI installer, scenario-first setup companion (helper mascot: Lulu), and local smart gateway for **Windows 10/11 (x64)** and **macOS Universal2 (Apple Silicon + Intel)**.

- **macOS Universal2 one-line install** (with automatic SHA-256 verification):
  ```sh
  curl -fsSL https://ad9.io/mac | sh
  ```
  Direct DMG download: [AgentDo-macOS-universal.dmg](https://ad9.io/download/mac)
- **Windows 10/11 one-line PowerShell install** (with automatic SHA-256 verification):
  ```powershell
  irm https://ad9.io/win | iex
  ```
  Direct installer download: [AgentDo-Setup-latest.exe](https://ad9.io/download/windows)
- **What is new in v0.2.0**:
  - **Native macOS Universal2 release**: Single universal Mach-O bundle (`arm64` + `x86_64`) packaged as `.dmg` and `.tar.gz`
  - **3-Second Scenario Compass & Day-1 Starter Prompts**: Plain-language tool comparisons, one-click copyable starter prompts, and Lulu quick-ask chips
  - **Apple System Dark Mode**: Automatic OS-following `#000000` / `#1C1C1E` dark appearance across both desktop client and web portal (`DESIGN.md` included)
  - **Practical AI Guides Channel (`/guides`)**: Read step-by-step tutorials and prompt playbooks at [https://ad9.ai/en/guides](https://ad9.ai/en/guides) (RSS: [https://ad9.ai/en/feed.xml](https://ad9.ai/en/feed.xml))
  - **22 AI tools, 9 Pro tuning presets, and 1-second rollback snapshots**: Free 30-day Lulu setup companion, plus Plus / Pro / Max tiers unlocking universal `https://api.ad9.io` keys

---

## Описание релиза (Русский)

**AgentDo v0.2.0** — лёгкий минималистичный установщик ИИ-приложений в стиле Apple HIG, помощник по выбору сценариев и настройке (маскот Лулу) и локальный умный шлюз для **Windows 10/11 (x64)** и **macOS Universal2 (Apple Silicon и Intel)**.

- **Быстрая установка на macOS Universal2 в терминале** (с проверкой SHA-256):
  ```sh
  curl -fsSL https://ad9.io/mac | sh
  ```
  Прямая загрузка DMG: [AgentDo-macOS-universal.dmg](https://ad9.io/download/mac)
- **Быстрая установка на Windows 10/11 в PowerShell** (с проверкой SHA-256):
  ```powershell
  irm https://ad9.io/win | iex
  ```
  Прямая загрузка установщика: [AgentDo-Setup-latest.exe](https://ad9.io/download/windows)
- **Новое в v0.2.0**:
  - **Нативный клиент для macOS Universal2**: единый пакет для Apple Silicon (`arm64`) и Intel (`x86_64`) в форматах `.dmg` и `.tar.gz`
  - **Компас сценариев за 3 секунды и готовые первые запросы**: понятное сравнение инструментов без сложного жаргона и быстрые подсказки Лулу
  - **Системная тёмная тема Apple (`#000000` / `#1C1C1E`)**: автоматическое переключение вслед за ОС в клиенте и на сайте
  - **Канал практических гайдов (`/guides`)**: инструкции и шаблоны запросов на [https://ad9.ai/ru/guides](https://ad9.ai/ru/guides) (RSS: [https://ad9.ai/ru/feed.xml](https://ad9.ai/ru/feed.xml))

---

## SHA-256 Checksums

```text
0388ae1769e7154b86c21416bfb524f4f4c7657a998b8876907877bcc93009bd  releases/AgentDo-Setup-latest.exe
263396c83286fb755c7dcdd2596b2b2141c1ed5192866d4cb66be653a5e65019  releases/AgentDo-macOS-universal.dmg
32fa0fe80f1b471c6253f48f0dd4cb5abcc07b2e73f884072f4ffb6a6989908c  releases/AgentDo-macOS-universal.tar.gz
```
