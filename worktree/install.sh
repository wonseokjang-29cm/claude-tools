#!/bin/bash
set -e

# Claude Code Worktree 설치
# Git worktree 관리 + Claude Code 연동 CLI

REPO_RAW="https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main"
BIN_DIR="$HOME/.local/bin"

echo "🌳 Claude Code Worktree 설치"

# Node.js 확인
if ! command -v node &>/dev/null; then
  echo "❌ Node.js가 필요합니다"
  exit 1
fi
echo "  ✅ Node.js $(node -v)"

# 설치
mkdir -p "$BIN_DIR"
curl -fsSL "$REPO_RAW/worktree/worktree" -o "$BIN_DIR/worktree"
chmod +x "$BIN_DIR/worktree"
echo "  ✅ worktree → $BIN_DIR/worktree"

# PATH 확인
if ! echo "$PATH" | tr ':' '\n' | grep -q "$BIN_DIR"; then
  SHELL_RC="$HOME/.zshrc"
  [ -n "$BASH_VERSION" ] && SHELL_RC="$HOME/.bashrc"
  echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$SHELL_RC"
  echo "  ✅ PATH에 $BIN_DIR 추가 → $SHELL_RC"
  echo "  ⚠️  적용하려면: source $SHELL_RC"
else
  echo "  ✅ PATH 설정 완료"
fi

echo "🎉 완료! 실행: worktree"
