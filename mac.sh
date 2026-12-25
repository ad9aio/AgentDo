#!/bin/sh
# AgentDo (ad9.ai) macOS Universal Installer - Pure 7-bit ASCII POSIX /bin/sh
# Usage: curl -fsSL https://ad9.ai/mac | sh
# Optional overrides: AD9_BASE_URL, AD9_NO_OPEN=1, AD9_INSTALL_LAUNCHAGENT=1

set -eu

BASE_URL="${AD9_BASE_URL:-https://ad9.ai}"
BASE_URL="${BASE_URL%/}"

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/ad9-mac-install.XXXXXX")"
NEW_DIR=""
CLOSED=""
cleanup() {
  rm -rf "$TMP_DIR"
  [ -n "$NEW_DIR" ] || return 0
  # Stopped between the two moves below: the app that was installed goes back to its place.
  if [ -d "$NEW_DIR/old/AgentDo.app" ] && [ ! -e "$TARGET_APP" ]; then
    if ! mv "$NEW_DIR/old/AgentDo.app" "$TARGET_APP"; then
      echo "[AgentDo] Your AgentDo is now in $NEW_DIR/old/AgentDo.app. Move it back to $TARGET_DIR." >&2
      return 0
    fi
  fi
  rm -rf "$NEW_DIR"
  # It was asked to close and can still be about to.
  ENDING=0
  while [ -n "$CLOSED" ] && [ "$ENDING" -lt 6 ] && pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1; do
    sleep 0.5
    ENDING=$((ENDING + 1))
  done
  if [ -n "$CLOSED" ] && [ -d "$TARGET_APP" ] && ! pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1; then
    echo "[AgentDo] AgentDo was closed. Open it again from $TARGET_DIR." >&2
  fi
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

MANIFEST_PATH="$TMP_DIR/manifest-mac.json"
ARCHIVE_PATH="$TMP_DIR/AgentDo-macOS-universal.tar.gz"
EXTRACT_DIR="$TMP_DIR/extract"
mkdir -p "$EXTRACT_DIR"

echo "[AgentDo] Installing AgentDo for macOS (Universal arm64 + x86_64)..."
echo "[AgentDo] Base URL: $BASE_URL"

# Fail closed: the release manifest is the only source of the archive URL and its SHA-256. If it
# cannot be fetched or lacks either field, stop here and download nothing (no unverified fallback).
manifest_unavailable() {
  echo "[AgentDo] Error: couldn't reach $BASE_URL ($1); check your network or try again." >&2
  exit 1
}

if ! curl -fsSL "$BASE_URL/download/mac/manifest.json" -o "$MANIFEST_PATH" 2>/dev/null; then
  manifest_unavailable "release manifest download failed"
fi
MANIFEST_TARBALL_URL="$(sed -n 's/.*"tarball_url"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$MANIFEST_PATH" | head -n 1 || true)"
EXPECTED_SHA256="$(sed -n 's/.*"tarball_sha256"[[:space:]]*:[[:space:]]*"\([0-9a-fA-F]\{64\}\)".*/\1/p' "$MANIFEST_PATH" | head -n 1 | tr '[:upper:]' '[:lower:]' || true)"
if [ -z "$MANIFEST_TARBALL_URL" ] || [ -z "$EXPECTED_SHA256" ]; then
  manifest_unavailable "release manifest has no tarball_url or tarball_sha256"
fi

# Mirrors of the same archive; every download must match the manifest's SHA-256.
PORTAL_TARBALL_URL="${BASE_URL}/download/mac?artifact=tar.gz&source=local"
FALLBACK_TARBALL_URL="https://ad9.ai/download/mac?artifact=tar.gz&source=local"

VERIFIED=0
for URL in "$MANIFEST_TARBALL_URL" "$PORTAL_TARBALL_URL" "$FALLBACK_TARBALL_URL"; do
  echo "[AgentDo] Downloading archive from $URL ..."
  rm -f "$ARCHIVE_PATH"
  if ! curl -fsSL "$URL" -o "$ARCHIVE_PATH" || [ ! -s "$ARCHIVE_PATH" ]; then
    echo "[AgentDo] Download failed from $URL; trying the next mirror..." >&2
    continue
  fi
  ACTUAL_SHA256="$(shasum -a 256 "$ARCHIVE_PATH" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
  echo "[AgentDo] Archive SHA-256: $ACTUAL_SHA256"
  if [ "$ACTUAL_SHA256" = "$EXPECTED_SHA256" ]; then
    VERIFIED=1
    echo "[AgentDo] SHA-256 checksum verified."
    break
  fi
  echo "[AgentDo] SHA-256 checksum mismatch from $URL (expected $EXPECTED_SHA256); trying the next mirror..." >&2
done

if [ "$VERIFIED" -ne 1 ]; then
  echo "[AgentDo] Error: no download matched the release SHA-256 (checksum mismatch or download failed on every mirror). Nothing was installed." >&2
  exit 1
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
# The new app is made complete beside the installed one, which stays as it is until then: whatever
# fails (a full disk, a closed window), there is an AgentDo.app that works.
NEW_DIR="$(mktemp -d "$TARGET_DIR/.AgentDo-install.XXXXXX")"
NEW_APP="$NEW_DIR/AgentDo.app"
mkdir "$NEW_DIR/old"
cp -R "$SOURCE_APP" "$NEW_APP"
chmod 0755 "$NEW_APP/Contents/MacOS/AgentDo"

if command -v xattr >/dev/null 2>&1; then
  xattr -dr com.apple.quarantine "$NEW_APP" >/dev/null 2>&1 || true
fi

if command -v codesign >/dev/null 2>&1; then
  if ! codesign --verify --deep --strict "$NEW_APP" >/dev/null 2>&1; then
    codesign --force --deep --sign - "$NEW_APP" >/dev/null 2>&1 || true
  fi
fi

# Stop a running AgentDo (window and daemon) and wait for it to exit before replacing the
# bundle: on TERM the daemon shuts down gracefully, which can take a moment, and `open` below
# would bring back the still-running old instance instead of starting the new version.
# Match the process name exactly (not -f on the command line, which also matches a shell
# that runs this script via `sh -c "$(curl ...)"`), and only this user's processes.
APP_PROC_NAME="AgentDo"
MY_UID="$(id -u)"
if pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1; then
  echo "[AgentDo] Stopping the running AgentDo ..."
  CLOSED=1
  pkill -TERM -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1 || true
  WAITED=0
  while pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1 && [ "$WAITED" -lt 20 ]; do
    sleep 0.5
    WAITED=$((WAITED + 1))
  done
  if pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1; then
    pkill -KILL -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1 || true
    sleep 1
  fi
  if pgrep -U "$MY_UID" -x "$APP_PROC_NAME" >/dev/null 2>&1; then
    echo "[AgentDo] Error: AgentDo is still running. Quit it and run this command again." >&2
    exit 1
  fi
fi
if [ -e "$TARGET_APP" ] && ! mv "$TARGET_APP" "$NEW_DIR/old/AgentDo.app"; then
  echo "[AgentDo] Error: $TARGET_APP could not be replaced. It is still the version from before." >&2
  exit 1
fi
if ! mv "$NEW_APP" "$TARGET_APP"; then
  echo "[AgentDo] Error: the new version could not be put into $TARGET_DIR. Run this command again." >&2
  exit 1
fi
CLOSED=""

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
