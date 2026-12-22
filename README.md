# OpenAI Whisper local Debian package

Canonical source: https://github.com/thursdaybw/openai-whisper-upstream. This is an unofficial packaging project.

This package supplies the `whisper` command at `/usr/bin/whisper`, backed by a bundled CPython 3.13.16 interpreter, OpenAI Whisper 20250625, and CPU-only PyTorch 2.14.1. It does not rely on Ubuntu's system Python. It requires the system `ffmpeg` package.

## Why this package exists

OpenAI Whisper was not available as a Debian package in the configured Ubuntu repositories on the original build machine. This project packages unmodified upstream OpenAI Whisper and its Python runtime and dependencies so installation, upgrades and removal can be managed by APT and dpkg, without modifying system Python or relying on a global pip installation. It is not a fork of Whisper. Downloaded model weights remain outside the package in the user's model cache.

## Provenance and build

- CPython standalone runtime: `uv python install 3.13 --install-dir .python --no-bin` (resolved 3.13.16).
- Build environment: `.venv` created from that runtime.
- PyTorch: `uv pip install --python .venv/bin/python torch --index-url https://download.pytorch.org/whl/cpu`.
- Whisper: `uv pip install --python .venv/bin/python openai-whisper==20250625`.
- Packaging: `bash build-package.sh` creates `openai-whisper-upstream_20250625-1local1_amd64.deb`.
- Installed build provenance: `/usr/share/doc/openai-whisper-upstream/build-info.txt`.

## Build and install

Install uv and dpkg-deb, then run `bash prepare-build.sh` and `bash build-package.sh`. Install the resulting package using APT. Model weights are downloaded separately and remain in the user's Whisper cache.

The initial CI workflow builds the CPU baseline. CUDA support is planned. Binary uploads are disabled pending third-party redistribution review.

## Licensing

The packaging scripts and documentation are MIT licensed. See LICENSE and THIRD_PARTY_LICENSES.md for upstream licensing and outstanding binary redistribution requirements.
