#!/bin/sh
# Shared builder for pure-python constructs (pipx and its dependency
# chain): the system pip installs the extracted sdist into the stage.
# Build isolation stays on because every one of these sdists uses a
# non-setuptools backend (hatchling, flit_core, python_sbom_backend)
# that is not installed here; pip fetches the backend for the duration
# of the build. --no-deps because each runtime dependency is declared
# as its own construct in the manifest, and --break-system-packages
# matches what nacelle's pip generator does (PEP 668).
set -e

PIP_DISABLE_PIP_VERSION_CHECK=1 python3 -m pip install \
  --root="$DESTDIR" \
  --prefix=/usr \
  --no-deps \
  --break-system-packages \
  .
