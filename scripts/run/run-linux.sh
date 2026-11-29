#!/bin/bash
set -e

# Builds and runs the release app on the host. The content database is not in
# the repo, so it is fetched from the pinned manabi-content release first.

ROOT="$(dirname "$(realpath "$0")")/../.."

"$ROOT/scripts/content/fetch_content.sh"
cd "$ROOT/manabi_do"
flutter build linux --release
exec ./build/linux/x64/release/bundle/manabi_do
