#!/usr/bin/env bash
set -euo pipefail

echo "[dotfiles] Coder Workspace Bootstrap startet"

# Claude Code CLI (Max+5 OAuth)
if ! command -v claude &>/dev/null; then
  echo "[dotfiles] Installiere Claude Code CLI"
  curl -fsSL https://claude.ai/install.sh | bash 2>/dev/null || true
fi

# GitHub CLI
if ! command -v gh &>/dev/null; then
  echo "[dotfiles] Installiere GitHub CLI"
  (type -p wget >/dev/null || sudo apt-get update && sudo apt-get install wget -y) \
    && sudo mkdir -p -m 755 /etc/apt/keyrings \
    && out=$(mktemp) && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    && cat $out | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
    && sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
    && sudo apt-get update \
    && sudo apt-get install gh -y
fi

# Copilot CLI Extension
gh extension install github/gh-copilot 2>/dev/null || true

# code-server Settings
SETTINGS_DIR="$HOME/.local/share/code-server/User"
mkdir -p "$SETTINGS_DIR"
if [[ -f "$(dirname "$0")/.config/code-server/User/settings.json" ]]; then
  cp "$(dirname "$0")/.config/code-server/User/settings.json" "$SETTINGS_DIR/settings.json"
fi

# Git-Config (nur wenn noch nicht vorhanden)
if [[ ! -f "$HOME/.gitconfig" ]] && [[ -f "$(dirname "$0")/.gitconfig.template" ]]; then
  cp "$(dirname "$0")/.gitconfig.template" "$HOME/.gitconfig"
fi

echo "[dotfiles] Bootstrap abgeschlossen"
