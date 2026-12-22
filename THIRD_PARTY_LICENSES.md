# Third-party licensing

The MIT license in this repository covers the original packaging scripts and documentation only. This is an unofficial packaging project, not affiliated with OpenAI.

Upstream components retain their own terms:

- OpenAI Whisper: MIT — https://github.com/openai/whisper/blob/main/LICENSE
- PyTorch: BSD-style license and third-party notices — https://github.com/pytorch/pytorch/blob/main/LICENSE
- CPython: PSF and bundled third-party licenses — https://docs.python.org/3/license.html
- NVIDIA CUDA libraries: component-specific redistribution terms — https://docs.nvidia.com/cuda/eula/
- FFmpeg is a system dependency, not bundled.

This list is preliminary, not a complete binary redistribution audit. Transitive Python dependencies and standalone Python runtime components must be inventoried from the exact build, and their applicable notices preserved. Public binary distribution is not authorized by this document. Verify NVIDIA redistribution rights for each bundled component before publishing CUDA packages. Model weights are not bundled.
