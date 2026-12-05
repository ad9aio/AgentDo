# Security Policy & Architecture (`AgentDo v0.3.0`)

## Supported Versions

| Version | Supported | Notes |
| --- | --- | --- |
| `0.3.x` | Yes | OS Keychain/DPAPI vault + `v2` sealed envelopes + isolated blueprint signing |
| `< 0.3.0` | Upgrade recommended | Legacy `v1` control-plane transport (`Deprecation: true`) |

## Cryptographic & Binary Hardening Overview

1. **End-to-End Authenticated Control-Plane Envelopes (`v2`)**:
   - Desktop-to-cloud control-plane requests (`/v1/genie/*`) are encrypted and authenticated using ephemeral `X25519` key agreement + `HKDF-SHA256` domain-separated key derivation + `ChaCha20-Poly1305` AEAD + `Ed25519` server response signatures (`ad9-prod-2026-v2`).
   - Strict anti-downgrade enforcement on `v0.3.0+` clients, server-side `NonceReplayCache` (`409 replay_detected`), and authenticated clock-skew auto-recovery.
   - `rustls` (`webpki-roots`) TLS verification without trusting injected local MITM root CAs while preserving standard `HTTP CONNECT` proxy compatibility.
2. **OS-Backed Local Credential Vault**:
   - Customer and BYOK API keys are stored in **macOS Keychain** (`io.ad9.AgentDo`) or **Windows DPAPI** (`CurrentUser` scope), scrubbed from `desktop_state.json`, and zeroized from transient memory buffers (`zeroize`).
   - Outgoing local gateway upstream headers mark credentials with `HeaderValue::set_sensitive(true)`.
3. **Offline Ed25519 Blueprint Verification**:
   - All 22 AI tool installation recipes and 9 Pro tuning presets in `manifest.signed.json` are signed offline with Ed25519 (`ad9-manifest-prod-2026-v1`, public key `2f17fcb12ea472559dfa9db09d27306eacea8e5461c1c42b1579fd4df7cd9670`) and verified prior to execution alongside 1-second rollback snapshots.
4. **AV-Clean Reproducible Binary Hardening**:
   - Built without binary packers (no UPX) or entropy-spiking string XOR macros to preserve clean Windows Defender, SmartScreen, and macOS Gatekeeper heuristics.
   - Compiled with `--remap-path-prefix`, symbol stripping, `lto = "fat"`, Windows MSVC Control Flow Guard (`CFG`), Intel CET Shadow Stack (`/CETCOMPAT`), `/Brepro`, and `asInvoker` UAC manifest.

## Verifying Official Release Downloads

Every release on [GitHub Releases](https://github.com/ad9aio/AgentDo/releases) includes `SHA256SUMS.txt`:

- **Windows (PowerShell)**:
  ```powershell
  Get-FileHash .\AgentDo-0.3.0-windows-x64-setup.exe -Algorithm SHA256
  ```
- **macOS (Terminal)**:
  ```sh
  shasum -a 256 AgentDo-0.3.0-macos-universal.dmg
  ```

## Reporting a Vulnerability

Please report security issues privately to **security@ad9.io** with reproduction steps and affected version/OS. We acknowledge reports within 48 hours.
