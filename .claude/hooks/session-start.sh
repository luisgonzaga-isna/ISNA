#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install dependencies when manifests are present
if [ -f "$CLAUDE_PROJECT_DIR/package.json" ]; then
  echo "Installing Node.js dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  npm install
fi

if [ -f "$CLAUDE_PROJECT_DIR/requirements.txt" ]; then
  echo "Installing Python dependencies..."
  pip install -r "$CLAUDE_PROJECT_DIR/requirements.txt"
fi

if [ -f "$CLAUDE_PROJECT_DIR/pyproject.toml" ]; then
  echo "Installing Python project (pyproject.toml)..."
  cd "$CLAUDE_PROJECT_DIR"
  pip install -e .
fi

if [ -f "$CLAUDE_PROJECT_DIR/Gemfile" ]; then
  echo "Installing Ruby gems..."
  cd "$CLAUDE_PROJECT_DIR"
  bundle install
fi

if [ -f "$CLAUDE_PROJECT_DIR/go.mod" ]; then
  echo "Downloading Go modules..."
  cd "$CLAUDE_PROJECT_DIR"
  go mod download
fi

if [ -f "$CLAUDE_PROJECT_DIR/Cargo.toml" ]; then
  echo "Fetching Rust dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  cargo fetch
fi

# Instagram skills: keep ~/.claude/instagram (voice, plan, swipe, log) inside the repo
mkdir -p "$HOME/.claude"
if [ ! -e "$HOME/.claude/instagram" ]; then
  ln -s "$CLAUDE_PROJECT_DIR/.claude/instagram" "$HOME/.claude/instagram"
fi

echo "Session start hook completed."
