#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
VERSION=20250625-1local2
.venv/bin/python -c 'import torch; assert torch.version.cuda == "13.0", torch.version.cuda'
STAGE="$(pwd)/stage"
rm -rf "$STAGE"
mkdir -p "$STAGE/opt/openai-whisper" "$STAGE/usr/bin" "$STAGE/DEBIAN" "$STAGE/usr/share/doc/openai-whisper-upstream"
cp -a .python/cpython-3.13.16-linux-x86_64-gnu "$STAGE/opt/openai-whisper/python"
mkdir -p "$STAGE/opt/openai-whisper/env/lib/python3.13" "$STAGE/opt/openai-whisper/env/bin"
cp -a .venv/lib/python3.13/site-packages "$STAGE/opt/openai-whisper/env/lib/python3.13/"
ln -s /opt/openai-whisper/python/bin/python3.13 "$STAGE/opt/openai-whisper/env/bin/python"
cat > "$STAGE/opt/openai-whisper/env/pyvenv.cfg" <<'CFG'
home = /opt/openai-whisper/python/bin
include-system-site-packages = false
version = 3.13.16
CFG
cat > "$STAGE/usr/bin/whisper" <<'SH'
#!/bin/sh
exec /opt/openai-whisper/env/bin/python -m whisper "$@"
SH
chmod 755 "$STAGE/usr/bin/whisper"
cat > "$STAGE/DEBIAN/control" <<EOF
Package: openai-whisper-upstream
Version: $VERSION
Section: sound
Priority: optional
Architecture: amd64
Maintainer: Local Package Builds <local@localhost>
Depends: ffmpeg, libc6
Description: OpenAI Whisper with bundled Python runtime and CUDA 13.0 PyTorch
 Source: https://github.com/thursdaybw/openai-whisper-upstream
EOF
cat > "$STAGE/usr/share/doc/openai-whisper-upstream/build-info.txt" <<EOF
Canonical source: https://github.com/thursdaybw/openai-whisper-upstream
Source commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)
CI run: ${GITHUB_SERVER_URL:-}/${GITHUB_REPOSITORY:-}/actions/runs/${GITHUB_RUN_ID:-}
Whisper version: 20250625
Python runtime: CPython 3.13.16 (standalone)
PyTorch: 2.14.1+cu130
Build command: ./build-package.sh
Model cache: ~/.cache/whisper (not packaged or modified)
Package build date: $(date -u +%Y-%m-%dT%H:%M:%SZ)
EOF
cp LICENSE THIRD_PARTY_LICENSES.md "$STAGE/usr/share/doc/openai-whisper-upstream/"
cp README.md "$STAGE/usr/share/doc/openai-whisper-upstream/README.build.md"
find "$STAGE" -type d -name __pycache__ -prune -exec rm -rf '{}' +
find "$STAGE" -type f -name '*.pyc' -delete
chmod -R go-w "$STAGE"
dpkg-deb --build --root-owner-group "$STAGE" "openai-whisper-upstream_${VERSION}_amd64.deb"
