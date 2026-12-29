#!/usr/bin/env bash
set -euo pipefail
VENV=/tmp/ansible-ci-validate
REPO=/mnt/c/dev/_enterprise-2026-12-29/ansible
DEST=/tmp/ansible-ci-collections
rm -rf "$DEST"
mkdir -p "$DEST"
"$VENV/bin/ansible-galaxy" collection install -r "$REPO/requirements.yml" -p "$DEST" --force
echo GALAXY_OK
"$VENV/bin/ansible-galaxy" collection list -p "$DEST"
