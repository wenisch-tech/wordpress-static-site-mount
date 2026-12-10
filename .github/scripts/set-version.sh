#!/usr/bin/env bash
# Write a version into the plugin header, the STASIMO_VERSION constant and the stable tag of readme.txt.
#
# Usage: set-version.sh <version> [plugin folder, default: repository root]
set -euo pipefail

VERSION="${1:?version required}"
DIR="${2:-$(cd "$(dirname "$0")/../.." && pwd)}"

sed -i "s/^\( \* Version:[[:space:]]*\).*/\1${VERSION}/" "${DIR}/stasimo-static-site-mount.php"
sed -i "s/define( 'STASIMO_VERSION', '[^']*' )/define( 'STASIMO_VERSION', '${VERSION}' )/" "${DIR}/stasimo-static-site-mount.php"
sed -i "s/^Stable tag:.*/Stable tag: ${VERSION}/" "${DIR}/readme.txt"

grep -q "^ \* Version:[[:space:]]*${VERSION}$" "${DIR}/stasimo-static-site-mount.php"
grep -q "define( 'STASIMO_VERSION', '${VERSION}' )" "${DIR}/stasimo-static-site-mount.php"
grep -q "^Stable tag: ${VERSION}$" "${DIR}/readme.txt"
