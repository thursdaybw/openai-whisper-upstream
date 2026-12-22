#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
DEB=openai-whisper-upstream_20250625-1local2_amd64.deb
OLD=/usr/local/bin/whisper
if [[ ! -f "$DEB" ]]; then echo "Missing $DEB" >&2; exit 1; fi
if [[ -e "$OLD" ]]; then
  if ! grep -q 'from whisper.transcribe import cli' "$OLD"; then
    echo "Refusing to replace unexpected $OLD" >&2; exit 1
  fi
fi
sudo apt install "./$DEB"
/usr/bin/whisper --help >/dev/null
if [[ -e "$OLD" ]]; then
  sudo rm -- "$OLD"
fi
hash -r
printf 'Installed executable: '; command -v whisper
whisper --help >/dev/null
printf 'Whisper installed and help verified. Cached models untouched.\n'
