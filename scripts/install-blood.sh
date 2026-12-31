#!/usr/bin/env bash
# Instala a versão verificada em pasta explicitamente escolhida, sem alterar PATH global.
set -euo pipefail
dest=${1:?Uso: scripts/install-blood.sh DIRETORIO_NOVO}
version=0.0.28
case "$(uname -s):$(uname -m)" in
  Linux:x86_64) platform=linux-x86_64; digest=6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b ;;
  Darwin:arm64) platform=macos-arm64; digest=67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1 ;;
  Linux:aarch64) platform=linux-arm64; digest=657610f36a2c0b04148a651f2f1308f58ef304e11f2991a4b7e0ad2207db1bce ;;
  *) echo "Plataforma não suportada por este instalador." >&2; exit 1 ;;
esac
if [[ -e "$dest" || -L "$dest" ]]; then
  echo "Escolha um diretório que ainda não exista." >&2; exit 1
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
archive="blood-${version}-${platform}.tar.gz"
curl --fail --location --silent --show-error --retry 2 --max-time 180 \
  "https://github.com/anomalyco/blood/releases/download/v${version}/${archive}" -o "$tmp/$archive"
if command -v sha256sum >/dev/null; then
  (cd "$tmp"; printf '%s  %s\n' "$digest" "$archive" | sha256sum -c -)
else
  (cd "$tmp"; printf '%s  %s\n' "$digest" "$archive" | shasum -a 256 -c -)
fi
mkdir -p "$dest"
tar -xzf "$tmp/$archive" -C "$dest"
"$dest/blood" --version
