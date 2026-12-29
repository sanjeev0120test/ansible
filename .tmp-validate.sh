#!/usr/bin/env bash
set -euo pipefail
VENV=/tmp/ansible-ci-validate
REPO=/mnt/c/dev/_enterprise-2026-12-29/ansible
echo "python: $($VENV/bin/python -c 'import sys; print(sys.executable)')"
"$VENV/bin/python" -c 'import ansible,sys; print("ansible", ansible.__version__)'
"$VENV/bin/python" -c 'import ansiblelint; print("ansiblelint", ansiblelint.__file__)'
"$VENV/bin/python" -c 'import markupsafe; print("markupsafe ok")'
"$VENV/bin/python" -m pip show ansible-core ansible-lint markupsafe | awk '/^Name:|^Version:|^Location:/'
echo "--- lint ---"
cd "$REPO"
CREATED_USERS=0
CREATED_INV=0
if [ ! -f vars/managed_users.yml ]; then
  cp vars/managed_users.example.yml vars/managed_users.yml
  CREATED_USERS=1
fi
if [ ! -f inventory/hosts.autogen.yml ]; then
  cp inventory/hosts.SAMPLE.yml inventory/hosts.autogen.yml
  CREATED_INV=1
fi
cleanup() {
  if [ "$CREATED_USERS" = 1 ]; then rm -f vars/managed_users.yml; fi
  if [ "$CREATED_INV" = 1 ]; then rm -f inventory/hosts.autogen.yml; fi
}
trap cleanup EXIT
export ANSIBLE_CONFIG="$REPO/ansible.cfg"
"$VENV/bin/ansible-lint"
echo LINT_OK
