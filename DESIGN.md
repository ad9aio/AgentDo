---
version: alpha
name: AgentDo Apple Minimalist System
description: Canonical Apple-inspired Light and System Dark Mode design system governing the AgentDo desktop workbench and ad9.ai / ad9.io web portal for Middle-Layer AI users.
---

# AgentDo Apple Minimalist System

## Overview

AgentDo (`ad9.ai` / `ad9.io`) is built for the **Middle-Layer AI User**: people who have heard of AI coding and automation agents, have tried basic web chatbots, and want one clear recommendation plus a ready-to-paste first prompt within 10 seconds—without terminal overwhelm.

The visual language pairs Apple Human Interface Guidelines clarity with generous whitespace, calm tonal layering, and a single warm-tangerine interaction accent. Appearance adapts automatically to the operating system via `prefers-color-scheme` (`color-scheme: light dark`) across Light Mode and Apple-elevated Dark Mode, with strictly no manual appearance toggle switch.

## Colors

The palette balances calm, high-contrast neutrals with a single high-energy tangerine accent and Apple system blue for links and keyboard focus indicators.

- **Light Mode (`prefers-color-scheme: light`)**: Uses soft off-white canvas (`#F5F5F7`) and pure white elevated cards (`#FFFFFF`) paired with deep charcoal ink (`#1D1D1F`), muted secondary copy (`#515154`), subtle metadata (`#636366`), WCAG AA tangerine accent (`#C84308` with `#FFFFFF` text at `4.79:1`), and Apple blue links (`#0066CC`).
- **Dark Mode (`prefers-color-scheme: dark`)**: Uses true OLED black canvas (`#000000`), Apple elevated dark surfaces (`#1C1C1E`), and tertiary grouped containers (`#2C2C2E`) paired with crisp off-white ink (`#F5F5F7`), muted secondary copy (`#A1A1A6`), subtle metadata (`#98989D`), high-luminance tangerine accent (`#FF6B2C` paired strictly with `#1D1D1F` dark ink for `>= 6.97:1` contrast—never `#FFFFFF` text on `#FF6B2C`), and dark-mode blue links (`#2997FF`).

```yaml
colors:
  primary: "#C84308"
  secondary: "#0066CC"
  tertiary: "#515154"
  neutral: "#F5F5F7"
  light:
    surface: "#F5F5F7"
    surface-elevated: "#FFFFFF"
    on-surface: "#1D1D1F"
    muted: "#515154"
    subtle: "#636366"
    accent: "#C84308"
    on-accent: "#FFFFFF"
    link: "#0066CC"
  dark:
    surface: "#000000"
    surface-elevated: "#1C1C1E"
    surface-tertiary: "#2C2C2E"
    on-surface: "#F5F5F7"
    muted: "#A1A1A6"
    subtle: "#98989D"
    accent: "#FF6B2C"
    on-accent: "#1D1D1F"
    link: "#2997FF"
```

## Typography

Typography relies on the native Apple and system sans-serif stack (`SF Pro Display`, `SF Pro Text`, `PingFang SC`, `Segoe UI`, `Microsoft YaHei`) so Chinese, English, and Russian interfaces render with crisp native metrics and zero web-font flash, paired with `SF Mono` / `ui-monospace` for copyable starter prompts and terminal one-liners.

- **Discipline**: Editorial and workbench views enforce a disciplined 3-tier body/label hierarchy (`body-lg`, `body-md`, `label-sm`) with `<= 65ch` prose measure in `/guides` articles and `text-wrap: balance` on headings.

```yaml
typography:
  display-lg:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Display', 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 44px
    fontWeight: 700
    lineHeight: 1.12
    letterSpacing: -0.025em
  headline-lg:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Display', 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 28px
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: -0.02em
  headline-md:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Display', 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: -0.01em
  body-lg:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 17px
    fontWeight: 400
    lineHeight: 1.58
    letterSpacing: 0em
  body-md:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.55
    letterSpacing: 0em
  body-sm:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 13px
    fontWeight: 400
    lineHeight: 1.48
    letterSpacing: 0em
  label-md:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: 0em
  label-sm:
    fontFamily: "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'PingFang SC', 'Segoe UI', sans-serif"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: 0.01em
  code-sm:
    fontFamily: "ui-monospace, 'SF Mono', SFMono-Regular, Menlo, Consolas, monospace"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 1.5
    letterSpacing: 0em
```

## Layout

Both the desktop workbench and web portal follow a responsive, zero-horizontal-overflow grid (`0px` horizontal overflow from `360px` mobile to `1920px+` widescreen).

- **Desktop Workbench**: Uses a compact 3-column CSS subgrid (`app-grid`, `18px` gap) collapsing cleanly to 2 columns below `960px` and 1 column below `620px`, anchored by a top Scenario Compass and persistent bottom Lulu quick-ask dock.
- **Web Portal**: Uses centered containers (`1480px` max, `1320px` editorial/cards) with fluid horizontal padding and generous vertical rhythm on a `4px`/`8px` spacing scale.

```yaml
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  gutter: 18px
  margin: 32px
```

## Elevation & Depth

Hierarchy relies on **tonal layering**, hairline borders, and restrained Apple Liquid Glass materials rather than heavy drop shadows.

- **Light Mode**: Canvas `#F5F5F7` supports `#FFFFFF` cards separated by `1px solid rgba(0, 0, 0, 0.06)` borders and whisper-soft ambient shadows (`0 4px 16px rgba(0, 0, 0, 0.04)`).
- **Dark Mode**: True `#000000` canvas elevates `#1C1C1E` primary cards and `#2C2C2E` nested prompt wells separated by crisp hairline borders (`1px solid rgba(255, 255, 255, 0.10)`).
- **Liquid Glass & Accessibility**: Floating toolbars and the sticky portal header use `backdrop-filter: saturate(180%) blur(24px)` (`rgba(255, 255, 255, 0.82)` in Light Mode, `rgba(28, 28, 30, 0.80)` in Dark Mode), falling back to solid `#FFFFFF` / `#1C1C1E` when `@media (prefers-reduced-transparency: reduce)` is active and strengthening border contrast under `@media (prefers-contrast: more)`.

## Shapes

Containers use calm, approachable Apple-style corner radii scaled by surface hierarchy: compact chips and buttons use `8px`–`12px`, standard cards use `18px`, showcase panels use `24px`, and quick-ask pills use full capsule rounding (`9999px`).

```yaml
rounded:
  none: 0px
  sm: 8px
  md: 12px
  lg: 18px
  xl: 24px
  full: 9999px
```

## Motion & Micro-interaction

Motion exists solely to confirm spatial continuity and interactive feedback—never for decorative looping.

- **Explicit properties only**: Animate only GPU-composited `transform` and `opacity` (plus scoped `background-color` / `border-color`); never declare `transition: all`.
- **Duration rhythm**: Immediate micro-interactions (`state-change`) complete in `150ms`; sheets, modals, and drawers enter in `240ms` with deceleration and exit briskly in `160ms`.
- **Reduced motion**: Always honor `@media (prefers-reduced-motion: reduce)` by collapsing transition and animation durations to instant state changes.

| Token | Duration | Delay | Timing Function | Usage |
|---|---|---|---|---|
| `state-change` | `150ms` | `0ms` | `cubic-bezier(0.25, 0.1, 0.25, 1)` | Button hover, segmented tab switch, quick-ask chip press |
| `surface-enter` | `240ms` | `0ms` | `cubic-bezier(0.2, 0, 0, 1)` | Dialogs, macOS install popover, Scenario Compass card swap |
| `surface-exit` | `160ms` | `0ms` | `cubic-bezier(0.3, 0, 1, 1)` | Dismissing dialogs, closing popovers, collapsing disclosures |

```css
/* Canonical motion timing properties (non-YAML so designmd export stays clean) */
:root {
  --ad-motion-state-change: 150ms cubic-bezier(0.25, 0.1, 0.25, 1);
  --ad-motion-surface-enter: 240ms cubic-bezier(0.2, 0, 0, 1);
  --ad-motion-surface-exit: 160ms cubic-bezier(0.3, 0, 1, 1);
}
```

## Voice & Content Strategy

Every label, card summary, quick-ask chip, and `/guides` article is written for the **Middle-Layer AI User**—calm, concrete, empathetic, and free of intimidating configuration jargon.

- **Tone of voice**: Helpful, plain-spoken, and outcome-first. Explain *what job the tool finishes for you* and *how it differs from a normal web chat box* in everyday words; avoid hype, exclamation clutter, and condescending tone.
- **Progressive disclosure over jargon walls**: Never surface raw config/packaging jargon (`TOML`, `MSIX`, `UTF-8 BOM`, `MinGit`, `uv/bun`) in primary card summaries. Tuck technical calibration notes inside optional `<details>` disclosures (`Under-the-hood fixes`) for power users.
- **Zero blank-box anxiety**: Always accompany open agent inputs with clickable quick-ask chips and 1-click copyable starter prompts so users never stare at an empty prompt bar wondering what to type.
- **Button and action labels**: Use specific verb-plus-outcome phrases (`Copy 1st prompt`, `Free download for macOS`, `Run quick check`) instead of generic `OK` or `Submit`.
- **Trilingual parity (`zh` / `en` / `ru`)**: Maintain 100% key and section parity across Simplified Chinese, English, and natural Russian Cyrillic, with `0` CJK characters in English or Russian copy and `0` em-dashes in generated English/Russian prose.
- **Capitalization, dates, and units**: Use sentence case for UI headings, buttons, and form labels (`YYYY-MM-DD` for article dates, `3 min` / `3 分钟` for reading times, space between numbers and units).

## Components

Component tokens reference both Light Mode and Dark Mode semantic color pairs so every interactive button, card, prompt block, quick-ask chip, and link satisfies WCAG AA (`>= 4.5:1`) contrast automatically under `prefers-color-scheme`.

```yaml
components:
  button-primary-light:
    backgroundColor: "{colors.light.accent}"
    textColor: "{colors.light.on-accent}"
    typography: "{typography.label-md}"
    rounded: "{rounded.md}"
    padding: "{spacing.sm} {spacing.md}"
    height: 40px
  button-primary-dark:
    backgroundColor: "{colors.dark.accent}"
    textColor: "{colors.dark.on-accent}"
    typography: "{typography.label-md}"
    rounded: "{rounded.md}"
    padding: "{spacing.sm} {spacing.md}"
    height: 40px
  button-brand:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.light.on-accent}"
    typography: "{typography.label-md}"
    rounded: "{rounded.md}"
    padding: "{spacing.sm} {spacing.md}"
    height: 40px
  card-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.light.on-surface}"
    typography: "{typography.body-md}"
    rounded: "{rounded.lg}"
    padding: "{spacing.lg}"
  card-light-muted:
    backgroundColor: "{colors.light.surface}"
    textColor: "{colors.light.muted}"
    typography: "{typography.body-sm}"
    rounded: "{rounded.md}"
    padding: "{spacing.md}"
  card-light-subtle:
    backgroundColor: "{colors.neutral}"
    textColor: "{colors.light.subtle}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.sm}"
    padding: "{spacing.xs} {spacing.sm}"
  card-dark:
    backgroundColor: "{colors.dark.surface-elevated}"
    textColor: "{colors.dark.on-surface}"
    typography: "{typography.body-md}"
    rounded: "{rounded.lg}"
    padding: "{spacing.lg}"
  card-dark-muted:
    backgroundColor: "{colors.dark.surface}"
    textColor: "{colors.dark.muted}"
    typography: "{typography.body-sm}"
    rounded: "{rounded.md}"
    padding: "{spacing.md}"
  prompt-well-dark:
    backgroundColor: "{colors.dark.surface-tertiary}"
    textColor: "{colors.dark.subtle}"
    typography: "{typography.code-sm}"
    rounded: "{rounded.md}"
    padding: "{spacing.md}"
  hero-light:
    backgroundColor: "{colors.light.surface}"
    textColor: "{colors.light.on-surface}"
    typography: "{typography.display-lg}"
    rounded: "{rounded.none}"
    padding: "{spacing.xl} {spacing.margin}"
  section-heading-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.tertiary}"
    typography: "{typography.headline-lg}"
    rounded: "{rounded.xl}"
    padding: "{spacing.lg} {spacing.gutter}"
  card-title-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.light.on-surface}"
    typography: "{typography.headline-md}"
    rounded: "{rounded.lg}"
    padding: "{spacing.md}"
  article-prose-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.light.on-surface}"
    typography: "{typography.body-lg}"
    rounded: "{rounded.lg}"
    padding: "{spacing.lg}"
  chip-quick-ask-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.light.link}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.full}"
    padding: "{spacing.xs} {spacing.md}"
    height: 34px
  chip-quick-ask-dark:
    backgroundColor: "{colors.dark.surface-elevated}"
    textColor: "{colors.dark.link}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.full}"
    padding: "{spacing.xs} {spacing.md}"
    height: 34px
  link-inline-light:
    backgroundColor: "{colors.light.surface-elevated}"
    textColor: "{colors.secondary}"
    typography: "{typography.body-md}"
    rounded: "{rounded.sm}"
    padding: "{spacing.xs}"
```

## Do's and Don'ts

- **Do** strictly follow the user's operating system appearance via `@media (prefers-color-scheme: dark)` and `color-scheme: light dark`.
- **Don't** add an in-app or in-website manual Light/Dark theme toggle switch.
- **Do** pair Dark Mode accent `#FF6B2C` strictly with `#1D1D1F` (or `#000000`) ink (`>= 6.97:1`) and Light Mode accent `#C84308` with `#FFFFFF` ink (`4.79:1`).
- **Don't** place `#FFFFFF` text onto `#FF6B2C` surfaces or allow any body/UI text pair to fall below `4.5:1` WCAG AA contrast.
- **Do** limit each view to 1–2 prominent accent CTAs and open new editorial/compass sections directly with `<h1>` or `<h2>` headings (zero decorative pre-heading eyebrow badges).
- **Do** support `@media (prefers-reduced-motion: reduce)`, `@media (prefers-reduced-transparency: reduce)`, and `@media (prefers-contrast: more)`, and verify `0px` horizontal overflow from `360px` to `1920px+`.
- **Don't** expose internal acronyms (`TOML`, `MSIX`, `UTF-8 BOM`, `MinGit`) on primary card faces, and never include private author handles, internal project codenames, or deprecated animated mascot assets anywhere in code, copy, or assets.
