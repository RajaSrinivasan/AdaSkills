#!/usr/bin/env bash
# Initialize the toolkit submodule for a GitHub checkout of this GitLab project.
#
# .gitmodules records an absolute GitLab URL, so GitHub does not need the
# origin rewrite that relative submodule URLs require. The pinned commit is
# also present on https://github.com/RajaSrinivasan/toolkit.git; this script
# still clones the URL recorded in .gitmodules so the GitHub job matches
# GitLab CI's recursive submodule checkout.
set -euo pipefail

if [[ ! -f .gitmodules ]]; then
  echo "No .gitmodules; skipping submodule initialization"
  exit 0
fi

if ! command -v git >/dev/null 2>&1; then
  echo "git is required to initialize submodules" >&2
  exit 1
fi

# The workspace is often owned by the runner user while this script runs as root.
git config --global --add safe.directory "${GITHUB_WORKSPACE:-$(pwd)}" || true
git config --global --add safe.directory '*' || true

git submodule update --init --recursive
echo "Submodule initialization finished"
git submodule status
