#!/system/bin/sh
# Lightweight GitHub Releases OTA checker for Galaxy J4+ (Android 10, no Magisk)
# Pure POSIX sh, Unix LF

UPDATE_URL="${1:-${UPDATE_URL:-https://github.com/labib2026/j4plus-oneui4-rro/releases/latest/download/update.json}}"
DOWNLOAD_DIR="${DOWNLOAD_DIR:-/sdcard/Download}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VERSION_FILE="${VERSION_FILE:-$SCRIPT_DIR/installed_version.txt}"
TMP_JSON="$DOWNLOAD_DIR/.ota_update.json"

cleanup() {
  rm -f "$TMP_JSON" 2>/dev/null
}
trap cleanup EXIT

fetch_text() {
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$1"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO- "$1"
  else
    echo "ERROR: Neither curl nor wget is available." >&2
    return 1
  fi
}

download_file() {
  if command -v curl >/dev/null 2>&1; then
    curl -fSL -o "$2" "$1"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$2" "$1"
  else
    echo "ERROR: Neither curl nor wget is available." >&2
    return 1
  fi
}

calc_sha256() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}' | tr 'A-F' 'a-f'
  elif command -v toybox >/dev/null 2>&1; then
    toybox sha256sum "$1" | awk '{print $1}' | tr 'A-F' 'a-f'
  else
    echo "ERROR: sha256sum not available." >&2
    return 1
  fi
}

json_field() {
  # Matches top-level keys indented by 2 spaces (ignores nested components[])
  sed -n "s/^  \"$1\": *\"\([^\"]*\)\".*/\1/p" "$TMP_JSON" | head -n 1
}

case "$UPDATE_URL" in
  *"<USERNAME>"*|*"<REPO>"*)
    echo "ERROR: Replace <USERNAME>/<REPO> in UPDATE_URL (or pass URL as arg 1)." >&2
    exit 1
    ;;
esac

if [ -f "$VERSION_FILE" ]; then
  LOCAL_VER="$(tr -d ' \t\r\n' < "$VERSION_FILE")"
else
  LOCAL_VER="0.0"
fi
[ -n "$LOCAL_VER" ] || LOCAL_VER="0.0"

echo "Checking OTA manifest: $UPDATE_URL"
if ! fetch_text "$UPDATE_URL" > "$TMP_JSON"; then
  echo "ERROR: Failed to fetch update.json." >&2
  exit 1
fi

REMOTE_VER="$(json_field version)"
FILENAME="$(json_field filename)"
EXPECTED_SHA="$(json_field sha256 | tr 'A-F' 'a-f')"
DL_URL="$(json_field url)"
CHANGELOG="$(json_field changelog)"

if [ -z "$REMOTE_VER" ] || [ -z "$FILENAME" ] || [ -z "$EXPECTED_SHA" ] || [ -z "$DL_URL" ]; then
  echo "ERROR: Malformed update.json (missing version/filename/sha256/url)." >&2
  exit 1
fi

if [ "$REMOTE_VER" = "$LOCAL_VER" ]; then
  echo "UP TO DATE (installed=$LOCAL_VER, remote=$REMOTE_VER)"
  exit 0
fi

echo "UPDATE AVAILABLE: $LOCAL_VER -> $REMOTE_VER"
[ -n "$CHANGELOG" ] && echo "Changelog: $CHANGELOG"

DEST="$DOWNLOAD_DIR/$FILENAME"
echo "Downloading $FILENAME -> $DEST ..."
if ! download_file "$DL_URL" "$DEST"; then
  rm -f "$DEST" 2>/dev/null
  echo "ERROR: Download failed." >&2
  exit 1
fi

ACTUAL_SHA="$(calc_sha256 "$DEST")" || exit 1
if [ "$ACTUAL_SHA" = "$EXPECTED_SHA" ]; then
  echo "SHA-256 VERIFIED: $DEST"
  echo "Ready to flash in TWRP. After flashing, run:"
  echo "  echo '$REMOTE_VER' > '$VERSION_FILE'"
  exit 0
else
  rm -f "$DEST" 2>/dev/null
  echo "CHECKSUM MISMATCH: expected=$EXPECTED_SHA got=$ACTUAL_SHA (deleted corrupt file)" >&2
  exit 1
fi
