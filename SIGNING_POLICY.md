# Release and Signing Policy

Releases are published by the maintainers of the GitHub repository [`ad9aio/AgentDo`](https://github.com/ad9aio/AgentDo). Every release comes with `SHA256SUMS.txt`, the SHA-256 checksums of its installers.

## Windows

`AgentDo.exe` and `AgentDo-<version>-windows-x64-setup.exe` do not carry an Authenticode code signature yet, so Windows SmartScreen may ask before the first start. To check a download, compare its checksum with the one in `SHA256SUMS.txt`:

```powershell
Get-FileHash .\AgentDo-<version>-windows-x64-setup.exe -Algorithm SHA256
```

The install script (`irm https://ad9.ai/win | iex`) checks the download against the same checksum from the release manifest and installs nothing if it does not match.

## Updates from Inside the App

From 0.14.18 on, AgentDo can load and install a new version when you click "Update now". Each release comes with an update record (version, file name, size and SHA-256 checksum) signed with Ed25519; the public key is part of the app. A download that does not match the signed record is deleted and never started. The installers themselves are the same files as above.

## Setup Recipes

The setup recipes inside the app are signed offline with Ed25519 and verified before they run. See [`SECURITY.md`](SECURITY.md).

## Privacy & Security Commitment

- AgentDo does **not** upload your source code, personal documents, or other AI tools' local chat history. (The usage report reads those tools' session files on your computer, only to count usage; the files are not sent anywhere.) One exception: when you ask the built-in assistant, what it reads to solve your problem (app versions, relevant config lines) is sent to the cloud model; personal folders are read only after you allow it. Encrypted product diagnostics are on by default and can be switched off in Settings; messages you send to the built-in AgentDo cloud assistant are stored with keys and passwords stripped, for up to 90 days. Details: https://ad9.ai/en/privacy
- The API key that AgentDo saves for you is protected via OS-native encrypted vaults (Windows DPAPI / macOS Keychain) and is never sent to third-party analytics endpoints.
- Every local tool configuration edit creates a SHA-256 verified snapshot for 1-second rollback and preserves the user's existing official or BYOK API routes unless explicitly changed by the user.

## macOS

macOS builds are not notarized by Apple yet, so macOS blocks the first start of the app installed from the `.dmg` until you allow it under System Settings → Privacy & Security. They come with published SHA-256 checksums, too; the install script checks the download itself:

```sh
curl -fsSL https://ad9.ai/mac | sh
```
