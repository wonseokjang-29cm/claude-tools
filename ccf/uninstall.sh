#!/bin/bash
set -e

# ccf 제거

echo "⚡ ccf 제거"

if [ -f "$HOME/bin/ccf" ]; then
  rm -f "$HOME/bin/ccf"
  echo "  ✅ ccf 삭제"
else
  echo "  ⏭️  ccf 없음"
fi

if [ -f "$HOME/.ccfrc" ]; then
  rm -f "$HOME/.ccfrc"
  echo "  ✅ .ccfrc 삭제"
else
  echo "  ⏭️  .ccfrc 없음"
fi

echo "🎉 제거 완료"
