#!/bin/sh
# AgentDo (ad9.io) macOS Universal Installer - Pure 7-bit ASCII POSIX /bin/sh
# Usage: curl -fsSL https://ad9.io/mac | sh
# Optional overrides: AD9_BASE_URL, AD9_NO_OPEN=1, AD9_INSTALL_LAUNCHAGENT=1

set -eu

BASE_URL="${AD9_BASE_URL:-https://ad9.io}"
BASE_URL="${BASE_URL%/}"

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/ad9-mac-install.XXXXXX")"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT INT TERM

MANIFEST_PATH="$TMP_DIR/manifest-mac.json"
ARCHIVE_PATH="$TMP_DIR/AgentDo-macOS-universal.tar.gz"
EXTRACT_DIR="$TMP_DIR/extract"
mkdir -p "$EXTRACT_DIR"

echo "[AgentDo] Installing AgentDo for macOS (Universal arm64 + x86_64)..."
echo "[AgentDo] Base URL: $BASE_URL"

EXPECTED_SHA256=""
MANIFEST_TARBALL_URL=""

if curl -fsSL "$BASE_URL/download/mac/manifest.json" -o "$MANIFEST_PATH" 2>/dev/null; then
  MANIFEST_TARBALL_URL="$(sed -n 's/.*"tarball_url"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$MANIFEST_PATH" | head -n 1 || true)"
  EXPECTED_SHA256="$(sed -n 's/.*"tarball_sha256"[[:space:]]*:[[:space:]]*"\([0-9a-fA-F]\{64\}\)".*/\1/p' "$MANIFEST_PATH" | head -n 1 | tr '[:upper:]' '[:lower:]' || true)"
fi

GITHUB_TARBALL_URL="https://github.com/ad9aio/AgentDo/releases/download/v0.11.0/AgentDo-0.11.0-macos-universal.tar.gz"
PORTAL_TARBALL_URL="${BASE_URL}/download/mac?artifact=tar.gz&source=local"
FALLBACK_TARBALL_URL="https://ad9.io/download/mac?artifact=tar.gz&source=local"

DOWNLOADED=0
for URL in "$MANIFEST_TARBALL_URL" "$GITHUB_TARBALL_URL" "$PORTAL_TARBALL_URL" "$FALLBACK_TARBALL_URL"; do
  if [ -z "$URL" ]; then
    continue
  fi
  echo "[AgentDo] Downloading archive from $URL ..."
  if curl -fsSL "$URL" -o "$ARCHIVE_PATH" && [ -s "$ARCHIVE_PATH" ]; then
    DOWNLOADED=1
    echo "[AgentDo] Download succeeded."
    break
  fi
done

if [ "$DOWNLOADED" -ne 1 ]; then
  echo "[AgentDo] Error: failed to download AgentDo macOS archive from all configured sources." >&2
  exit 1
fi

ACTUAL_SHA256="$(shasum -a 256 "$ARCHIVE_PATH" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
echo "[AgentDo] Archive SHA-256: $ACTUAL_SHA256"

if [ -n "$EXPECTED_SHA256" ]; then
  if [ "$ACTUAL_SHA256" != "$EXPECTED_SHA256" ]; then
    echo "[AgentDo] Error: SHA-256 checksum mismatch! Expected $EXPECTED_SHA256, got $ACTUAL_SHA256" >&2
    exit 1
  fi
  echo "[AgentDo] SHA-256 checksum verified."
fi

tar -xzf "$ARCHIVE_PATH" -C "$EXTRACT_DIR"

SOURCE_APP=""
if [ -d "$EXTRACT_DIR/AgentDo.app" ]; then
  SOURCE_APP="$EXTRACT_DIR/AgentDo.app"
else
  SOURCE_APP="$(find "$EXTRACT_DIR" -maxdepth 3 -name "AgentDo.app" -type d | head -n 1 || true)"
fi

if [ -z "$SOURCE_APP" ] || [ ! -d "$SOURCE_APP" ]; then
  echo "[AgentDo] Error: AgentDo.app was not found inside the downloaded archive." >&2
  exit 1
fi

if [ -w "/Applications" ]; then
  TARGET_DIR="/Applications"
else
  TARGET_DIR="$HOME/Applications"
  mkdir -p "$TARGET_DIR"
fi

TARGET_APP="$TARGET_DIR/AgentDo.app"
echo "[AgentDo] Installing to $TARGET_APP ..."
pkill -TERM -f "AgentDo.app/Contents/MacOS/AgentDo" >/dev/null 2>&1 || true
rm -rf "$TARGET_APP"
cp -R "$SOURCE_APP" "$TARGET_APP"
chmod 0755 "$TARGET_APP/Contents/MacOS/AgentDo"

if command -v xattr >/dev/null 2>&1; then
  xattr -dr com.apple.quarantine "$TARGET_APP" >/dev/null 2>&1 || true
fi

if command -v codesign >/dev/null 2>&1; then
  if ! codesign --verify --deep --strict "$TARGET_APP" >/dev/null 2>&1; then
    codesign --force --deep --sign - "$TARGET_APP" >/dev/null 2>&1 || true
  fi
fi

if [ "${AD9_INSTALL_LAUNCHAGENT:-0}" = "1" ]; then
  LAUNCH_AGENTS_DIR="$HOME/Library/LaunchAgents"
  PLIST_PATH="$LAUNCH_AGENTS_DIR/ai.ad9.agentdo.plist"
  mkdir -p "$LAUNCH_AGENTS_DIR"
  cat > "$PLIST_PATH" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>ai.ad9.agentdo</string>
  <key>ProgramArguments</key>
  <array>
    <string>$TARGET_APP/Contents/MacOS/AgentDo</string>
    <string>--daemon</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
EOF
  echo "[AgentDo] LaunchAgent written to $PLIST_PATH"
fi

if [ "${AD9_NO_OPEN:-0}" != "1" ] && command -v open >/dev/null 2>&1; then
  echo "[AgentDo] Launching $TARGET_APP ..."
  open "$TARGET_APP" || true
fi

echo "[AgentDo] macOS installation complete: $TARGET_APP"
