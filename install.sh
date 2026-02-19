#!/bin/bash
set -e

# Claude Tools 통합 설치
# 사용법: curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/install.sh | bash

REPO_RAW="https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main"

echo "🔧 Claude Tools 설치"
echo ""
echo "  [1] notify    - 작업 완료/입력 대기 macOS 알림"
echo "  [2] worktree  - Git worktree 관리 + Claude Code 연동"
echo "  [3] ccf       - fzf로 repo 선택 후 Claude Code 실행"
echo "  [a] 전체 설치"
echo "  [q] 취소"
echo ""

# 파이프 입력 시 전체 설치
if [ ! -t 0 ]; then
  CHOICE="a"
else
  printf "선택> "
  read -r CHOICE
fi

install_tool() {
  echo ""
  echo "--- $1 ---"
  bash <(curl -fsSL "$REPO_RAW/$1/install.sh")
}

case "$CHOICE" in
  1) install_tool "notify" ;;
  2) install_tool "worktree" ;;
  3) install_tool "ccf" ;;
  a|A)
    install_tool "notify"
    install_tool "worktree"
    install_tool "ccf"
    ;;
  q|Q) echo "취소"; exit 0 ;;
  *)   echo "❌ 잘못된 선택"; exit 1 ;;
esac

echo ""
echo "🎉 설치 완료!"
