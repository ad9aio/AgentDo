# Code Signing Policy

## Windows Code Signing (SignPath Foundation)

Free code signing on Windows is provided by [SignPath.io](https://signpath.io/), using a certificate issued by the [SignPath Foundation](https://signpath.org/).

### Project Roles & Review Controls

- **Committers & Reviewers**: Maintainers of the [`ad9aio/AgentDo`](https://github.com/ad9aio/AgentDo) GitHub organization.
- **Approvers**: Designated repository owners who review and approve release builds in SignPath before signed installers are published to GitHub Releases.
- **Build Integrity**: All Windows release binaries (`AgentDo.exe` and `AgentDo-<version>-windows-x64-setup.exe`) are compiled deterministically from tagged commits in this repository via GitHub Actions (`.github/workflows/release-windows-signpath.yml`) with `/Brepro`, `/CETCOMPAT`, Control Flow Guard, and verified Ed25519 blueprint manifests.

### Privacy & Security Commitment

- AgentDo does **not** upload your source code, local files, or other AI tools' local chat history. Encrypted product diagnostics are on by default and can be switched off in Settings; messages you send to the built-in AgentDo cloud assistant are stored with keys and passwords stripped, for up to 90 days. Details: https://ad9.ai/en/privacy
- API keys stored locally are protected via OS-native encrypted vaults (Windows DPAPI / macOS Keychain) and are never sent to third-party analytics endpoints.
- Every local tool configuration edit creates a SHA-256 verified snapshot for 1-second rollback and preserves the user's existing official or BYOK API routes unless explicitly changed by the user.

## macOS Distribution

macOS builds (`AgentDo-<version>-macos-universal.tar.gz`) are distributed transparently with published SHA-256 checksums via our open-source POSIX installer script:

```sh
curl -fsSL https://ad9.io/mac | sh
```
