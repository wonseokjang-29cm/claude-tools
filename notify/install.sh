#!/bin/bash
set -e

# Claude Code Notify 설치
# 의존성: terminal-notifier (brew), python3 (macOS 내장)

REPO_RAW="https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main"
HOOKS_DIR="$HOME/.claude/hooks"
SETTINGS="$HOME/.claude/settings.json"

echo "🔔 Claude Code Notify 설치"

# terminal-notifier 설치
if ! command -v terminal-notifier &>/dev/null; then
  echo "  terminal-notifier 설치 중..."
  if command -v brew &>/dev/null; then
    brew install terminal-notifier
  else
    echo "❌ Homebrew가 필요합니다: https://brew.sh"
    exit 1
  fi
fi
echo "  ✅ terminal-notifier"

# notify.sh 다운로드
mkdir -p "$HOOKS_DIR"
curl -fsSL "$REPO_RAW/notify/notify.sh" -o "$HOOKS_DIR/notify.sh"
chmod +x "$HOOKS_DIR/notify.sh"
echo "  ✅ notify.sh → $HOOKS_DIR/notify.sh"

# settings.json에 hook 등록
if [ ! -f "$SETTINGS" ]; then
  python3 -c "
import json
d = {'hooks': {'Notification': [{'matcher': '', 'hooks': [{'type': 'command', 'command': '$HOOKS_DIR/notify.sh'}]}]}}
with open('$SETTINGS', 'w') as f:
    json.dump(d, f, indent=2, ensure_ascii=False)
"
  echo "  ✅ settings.json 생성"
else
  python3 -c "
import json
with open('$SETTINGS') as f: d = json.load(f)
if not d.get('hooks', {}).get('Notification'):
    d.setdefault('hooks', {})['Notification'] = [{'matcher': '', 'hooks': [{'type': 'command', 'command': '$HOOKS_DIR/notify.sh'}]}]
    with open('$SETTINGS', 'w') as f: json.dump(d, f, indent=2, ensure_ascii=False)
    print('  ✅ settings.json 업데이트')
else:
    print('  ✅ settings.json (이미 설정됨)')
"
fi

# 테스트
printf '{"title":"Claude Code","transcript_path":""}' | "$HOOKS_DIR/notify.sh"
echo "🎉 완료! 알림이 왔는지 확인하세요."
