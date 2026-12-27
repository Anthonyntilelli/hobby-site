#!/bin/bash
set -e

# Install pre-commit hooks
if [ -f ".pre-commit-config.yaml" ]; then
  echo "=== Installing pre-commit hooks =="
  mkdir -p .git/hooks/scripts
  pre-commit autoupdate
  pre-commit install --install-hooks
else
  echo "No .pre-commit-config.yaml found; skipping pre-commit install."
fi

# Add GPG_TTY to bashrc if it exists and gpg is installed
if [ -f ~/.bashrc ] && command -v gpg &> /dev/null; then
  echo -e '\nexport GPG_TTY=$(tty)' >> ~/.bashrc
fi
