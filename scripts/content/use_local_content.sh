#!/usr/bin/env bash
# Put manabi-content's working database in the app, to see a content change
# (made in the back office or with its tools) without releasing it.
#
#   scripts/content/use_local_content.sh            # copy it in, mark the pin
#   scripts/content/use_local_content.sh --install  # and build + install on the emulator
#   scripts/content/use_local_content.sh --restore  # back to the pinned release
#   scripts/content/use_local_content.sh --restore --install  # and put it on the emulator
#
# The app replaces its content only when the tag in manabi_do/content.lock
# changes, so this sets a tag of its own, `<release>-local-<time>`, new on every
# run. The pre-commit hook refuses a commit while that tag is there, and
# --restore puts the real pin back and fetches the released database.
#
# CONTENT_REPO points at manabi-content (default: beside this repo). --install
# uses the Windows adb.exe (ADB) and a Windows temp folder (WINTMP), as in
# AGENTS.md.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONTENT_REPO="${CONTENT_REPO:-$(dirname "$ROOT")/manabi-content}"
ASSET="manabi_do_content.db"
LOCK="$ROOT/manabi_do/content.lock"
SAVED="$ROOT/manabi_do/.dart_tool/content.lock.release"
DEST="$ROOT/manabi_do/assets/$ASSET"
ADB="${ADB:-/mnt/c/Users/miout/AppData/Local/Android/Sdk/platform-tools/adb.exe}"
WINTMP="${WINTMP:-/mnt/c/Users/miout/AppData/Local/Temp}"
PKG="com.github.mirai_toto.manabi_do"

read_tag() { grep -E '^tag[[:space:]]*=' "$LOCK" | head -1 | cut -d= -f2- | tr -d '[:space:]'; }

# The phone only changes when a build with the new database is installed.
install_on_emulator() {
  ( cd "$ROOT/manabi_do" && flutter build apk --debug )
  cp "$ROOT/manabi_do/build/app/outputs/flutter-apk/app-debug.apk" "$WINTMP/manabi-debug.apk"
  timeout 120 "$ADB" install -r "$(wslpath -w "$WINTMP/manabi-debug.apk")" | tr -d '\r' | tail -1
  timeout 20 "$ADB" shell am force-stop "$PKG"
  timeout 20 "$ADB" shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
  echo "installed and launched; the app swaps in this content on start (your progress is kept)"
}

restore=0
install=0
for arg in "$@"; do
  case "$arg" in
    --restore) restore=1 ;;
    --install) install=1 ;;
    *) echo "error: unknown option $arg (--install, --restore)" >&2; exit 1 ;;
  esac
done

if [ "$restore" -eq 1 ]; then
  if [ -f "$SAVED" ]; then
    cp "$SAVED" "$LOCK"
    rm -f "$SAVED"
  fi
  case "$(read_tag)" in
    *-local*) echo "error: content.lock still has a local tag and no saved pin; restore it from git" >&2; exit 1 ;;
  esac
  "$ROOT/scripts/content/fetch_content.sh"
  if [ "$install" -eq 1 ]; then
    install_on_emulator
  else
    echo "The emulator keeps the local content until a build is installed: add --install."
  fi
  exit 0
fi

SOURCE="$CONTENT_REPO/db/$ASSET"
[ -f "$SOURCE" ] || { echo "error: no database at $SOURCE; set CONTENT_REPO" >&2; exit 1; }

# The app opens the file as is, so its schema must be the app's.
want="$(sed -nE 's/.*int get schemaVersion => ([0-9]+);.*/\1/p' "$ROOT/manabi_do/lib/data/database/app_database.dart")"
have="$(sqlite3 "$SOURCE" 'PRAGMA user_version')"
if [ "$want" != "$have" ]; then
  echo "error: manabi-content's database is schema $have, the app is $want" >&2
  exit 1
fi

# Keep the real pin once, so repeated runs do not save a local tag over it.
case "$(read_tag)" in
  *-local*) ;;
  *) mkdir -p "$(dirname "$SAVED")"; cp "$LOCK" "$SAVED" ;;
esac
release="$(grep -E '^tag[[:space:]]*=' "$SAVED" | head -1 | cut -d= -f2- | tr -d '[:space:]')"
tag="$release-local-$(date +%H%M%S)"
sed -i -E "s|^tag[[:space:]]*=.*|tag = $tag|" "$LOCK"

mkdir -p "$(dirname "$DEST")"
cp "$SOURCE" "$DEST"
echo "content from $CONTENT_REPO ($(git -C "$CONTENT_REPO" rev-parse --short HEAD), \
$(git -C "$CONTENT_REPO" status --porcelain db | grep -q . && echo 'with uncommitted changes' || echo 'as committed'))"
echo "in place at manabi_do/assets/$ASSET, content.lock tag $tag"

if [ "$install" -eq 1 ]; then
  install_on_emulator
fi
echo "Back to the release: scripts/content/use_local_content.sh --restore --install"
