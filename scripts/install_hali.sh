#!/usr/bin/env bash
set -Eeuo pipefail

# Installs the latest hali release by default; set VERSION=x.y.z to pin.
REPO="natemarks/hali"
EXECUTABLE="hali"
INSTALL_DIR="${HOME}/bin"
INSTALL_PATH="${INSTALL_DIR}/${EXECUTABLE}"

overwrite=false

usage() {
  cat <<'EOF'
Usage: install_hali.sh [--overwrite]

Installs the latest hali release to $HOME/bin, or upgrades an older one.
Set VERSION=x.y.z to install a specific release instead.

Options:
  --overwrite  Reinstall even if the requested version is already installed.
  -h, --help   Show this help text.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --overwrite)
      overwrite=true
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "ERROR: unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

# hali only publishes x86_64 linux tarballs
if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "ERROR: hali tarballs are only built for x86_64 (this is $(uname -m))" >&2
  exit 1
fi

# the /releases/latest redirect avoids the GitHub API rate limit
if [[ -z "${VERSION:-}" ]]; then
  latest_url="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${REPO}/releases/latest")"
  VERSION="${latest_url##*/v}"
fi
if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "ERROR: could not determine hali version (got '${VERSION}')" >&2
  exit 1
fi

if [[ -x "${INSTALL_PATH}" && "${overwrite}" != true ]]; then
  installed="$("${INSTALL_PATH}" --version 2>/dev/null | awk '{print $NF}' || true)"
  if [[ "${installed}" == "${VERSION}" ]]; then
    echo "hali ${VERSION} already installed at ${INSTALL_PATH}. Use --overwrite to reinstall."
    exit 0
  fi
  echo "Upgrading hali ${installed:-unknown} -> ${VERSION}"
fi

ARCHIVE="${EXECUTABLE}-v${VERSION}-x86_64-linux.tar.gz"
BASE_URL="https://github.com/${REPO}/releases/download/v${VERSION}"

mkdir -p "${INSTALL_DIR}"

tmpdir="$(mktemp -d)"

cleanup() {
  rm -rf "${tmpdir}"
}

trap cleanup EXIT

echo "Downloading ${BASE_URL}/${ARCHIVE}"
curl -fsSL "${BASE_URL}/${ARCHIVE}" -o "${tmpdir}/${ARCHIVE}"
curl -fsSL "${BASE_URL}/SHA256SUMS" -o "${tmpdir}/SHA256SUMS"

if ! (cd "${tmpdir}" && grep " ${ARCHIVE}\$" SHA256SUMS | sha256sum --check --quiet); then
  echo "ERROR: checksum verification failed for ${ARCHIVE}" >&2
  exit 1
fi

# tarball layout is hali-vX.Y.Z/hali (alongside completions, man page, README)
src="${EXECUTABLE}-v${VERSION}/${EXECUTABLE}"
tar -xzf "${tmpdir}/${ARCHIVE}" -C "${tmpdir}" "${src}"
install -m 0755 "${tmpdir}/${src}" "${INSTALL_PATH}"

echo "Installed ${EXECUTABLE} ${VERSION} to ${INSTALL_PATH}"
