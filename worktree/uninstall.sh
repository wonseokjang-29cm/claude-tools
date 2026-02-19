#!/bin/bash
set -e

# Claude Code Worktree 제거

BIN_DIR="$HOME/.local/bin"

echo "🌳 Claude Code Worktree 제거"

if [ -f "$BIN_DIR/worktree" ]; then
  rm -f "$BIN_DIR/worktree"
  echo "  ✅ worktree 삭제"
else
  echo "  ⏭️  worktree 없음"
fi

echo "🎉 제거 완료"
