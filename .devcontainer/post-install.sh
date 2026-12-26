#!/bin/bash
set -e

# Install pre-commit hooks
if [ -f ".pre-commit-config.yaml" ]; then
  echo "=== Installing pre-commit hooks =="
  mkdir -p .git/hooks/scripts
  pre-commit autoupdate
  pre-commit install --install-hooks
  cp .devcontainer/seo_check.py .git/hooks/scripts/
  cp .devcontainer/style_check.py .git/hooks/scripts/
  # test if scripts are executable, if not make them executable
  if [ ! -x .git/hooks/scripts/seo_check.py ]; then
    chmod +x .git/hooks/scripts/seo_check.py
  fi
  if [ ! -x .git/hooks/scripts/style_check.py ]; then
    chmod +x .git/hooks/scripts/style_check.py
  fi
else
  echo "No .pre-commit-config.yaml found; skipping pre-commit install."
fi

# Add GPG_TTY to bashrc if it exists and gpg is installed
if [ -f ~/.bashrc ] && command -v gpg &> /dev/null; then
  echo -e '\nexport GPG_TTY=$(tty)' >> ~/.bashrc
fi
