#!/usr/bin/env bash
# Build an installable plugin ZIP from the current checkout WITHOUT touching it.
# Used by CI for test builds of branches and pull requests, and by the release workflow.
# Files listed in .distignore are left out.
#
# Usage: build-zip.sh <version> <output.zip>
set -euo pipefail

VERSION="${1:?version required}"
OUTPUT="${2:?output zip path required}"
PLUGIN_DIR="stasimo-static-site-mount"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
# Resolve to an absolute path before changing directory (portable, no realpath -m).
mkdir -p "$(dirname "${OUTPUT}")"
OUTPUT="$(cd "$(dirname "${OUTPUT}")" && pwd)/$(basename "${OUTPUT}")"
STAGING="$(mktemp -d)"
trap 'rm -rf "${STAGING}"' EXIT

mkdir -p "${STAGING}/${PLUGIN_DIR}"
rsync -a --exclude-from="${ROOT}/.distignore" "${ROOT}/" "${STAGING}/${PLUGIN_DIR}/"

# Stamp the version into the copy only, so the build is recognisable in wp-admin.
"${ROOT}/.github/scripts/set-version.sh" "${VERSION}" "${STAGING}/${PLUGIN_DIR}"

rm -f "${OUTPUT}"
(cd "${STAGING}" && zip -qr "${OUTPUT}" "${PLUGIN_DIR}")
echo "Created ${OUTPUT}"
