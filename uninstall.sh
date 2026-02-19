#!/bin/bash
set -e

# Claude Tools 통합 제거
# 사용법: curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/uninstall.sh | bash

REPO_RAW="https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main"

echo "🔧 Claude Tools 제거"
echo ""
echo "  [1] notify"
echo "  [2] worktree"
echo "  [3] ccf"
echo "  [a] 전체 제거"
echo "  [q] 취소"
echo ""

if [ ! -t 0 ]; then
  CHOICE="a"
else
  printf "선택> "
  read -r CHOICE
fi

uninstall_tool() {
  echo ""
  echo "--- $1 ---"
  bash <(curl -fsSL "$REPO_RAW/$1/uninstall.sh")
}

case "$CHOICE" in
  1) uninstall_tool "notify" ;;
  2) uninstall_tool "worktree" ;;
  3) uninstall_tool "ccf" ;;
  a|A)
    uninstall_tool "notify"
    uninstall_tool "worktree"
    uninstall_tool "ccf"
    ;;
  q|Q) echo "취소"; exit 0 ;;
  *)   echo "❌ 잘못된 선택"; exit 1 ;;
esac

echo ""
echo "🎉 제거 완료!"
