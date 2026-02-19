#!/bin/bash
set -e

# ccf 설치 - Claude Code + fzf repo selector for iTerm2
# 의존성: fzf, claude CLI, iTerm2 (macOS 전용)

REPO_RAW="https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main"
BIN_DIR="$HOME/bin"

echo "⚡ ccf 설치"

# macOS 확인
if [[ "$(uname)" != "Darwin" ]]; then
  echo "❌ ccf는 macOS + iTerm2 전용입니다"
  exit 1
fi

# fzf 설치
if ! command -v fzf &>/dev/null; then
  echo "  fzf 설치 중..."
  if command -v brew &>/dev/null; then
    brew install fzf
  else
    echo "❌ Homebrew가 필요합니다: https://brew.sh"
    exit 1
  fi
fi
echo "  ✅ fzf"

# claude CLI 확인
if ! command -v claude &>/dev/null; then
  echo "  ⚠️  claude CLI 미설치: npm install -g @anthropic-ai/claude-code"
fi

# ccf 다운로드
mkdir -p "$BIN_DIR"
curl -fsSL "$REPO_RAW/ccf/ccf" -o "$BIN_DIR/ccf"
chmod +x "$BIN_DIR/ccf"
echo "  ✅ ccf → $BIN_DIR/ccf"

# PATH 확인
if ! echo "$PATH" | tr ':' '\n' | grep -q "$BIN_DIR"; then
  SHELL_RC="$HOME/.zshrc"
  [ -n "$BASH_VERSION" ] && SHELL_RC="$HOME/.bashrc"
  echo "export PATH=\"\$HOME/bin:\$PATH\"" >> "$SHELL_RC"
  echo "  ✅ PATH에 $BIN_DIR 추가 → $SHELL_RC"
  echo "  ⚠️  적용하려면: source $SHELL_RC"
else
  echo "  ✅ PATH 설정 완료"
fi

echo "🎉 완료! 실행: ccf"
