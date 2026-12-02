#!/usr/bin/env bash
set -Eeuo pipefail

# Installs the latest StyLua release to ~/bin, overwriting any existing binary.
# Set VERSION=x.y.z to install a specific release instead.
REPO="JohnnyMorganz/StyLua"
EXECUTABLE="stylua"
INSTALL_PATH="${HOME}/bin/${EXECUTABLE}"

case "$(uname -m)" in
  x86_64) ARCH="x86_64" ;;
  aarch64) ARCH="aarch64" ;;
  *)
    echo "ERROR: unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

# the /releases/latest redirect avoids the GitHub API rate limit
if [[ -z "${VERSION:-}" ]]; then
  latest_url="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${REPO}/releases/latest")"
  VERSION="${latest_url##*/v}"
fi
if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "ERROR: could not determine ${EXECUTABLE} version (got '${VERSION}')" >&2
  exit 1
fi

ARCHIVE="${EXECUTABLE}-linux-${ARCH}.zip"
URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ARCHIVE}"

tmpdir="$(mktemp -d)"
trap 'rm -rf "${tmpdir}"' EXIT

# StyLua releases do not publish checksums, so there is nothing to verify against
echo "Downloading ${URL}"
curl -fsSL "${URL}" -o "${tmpdir}/${ARCHIVE}"

unzip -q "${tmpdir}/${ARCHIVE}" "${EXECUTABLE}" -d "${tmpdir}"
mkdir -p "$(dirname "${INSTALL_PATH}")"
install -m 0755 "${tmpdir}/${EXECUTABLE}" "${INSTALL_PATH}"

echo "Installed ${EXECUTABLE} ${VERSION} to ${INSTALL_PATH}"
