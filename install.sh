#!/usr/bin/env sh
set -e

REPO="ariellev/releases"

command -v node >/dev/null 2>&1 || {
  echo "error: Node.js is required — install from https://nodejs.org"
  exit 1
}

TARBALL_URL=$(curl -sSf "https://api.github.com/repos/${REPO}/releases/latest" \
  | grep '"browser_download_url"' \
  | grep '\.tgz' \
  | cut -d '"' -f4)

[ -z "$TARBALL_URL" ] && {
  echo "error: could not find release at https://github.com/${REPO}/releases"
  exit 1
}

echo "installing ply from ${TARBALL_URL} ..."
npm install -g "$TARBALL_URL"
echo "done.  run: ply --help"
