#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export UV_PYTHON_INSTALL_DIR="$PWD/.python"
uv python install 3.13.16 --no-bin
uv venv --python 3.13.16 .venv
uv pip install --python .venv/bin/python 'torch==2.14.1+cu130' --index-url https://download.pytorch.org/whl/cu130
uv pip install --python .venv/bin/python 'openai-whisper==20250625'
