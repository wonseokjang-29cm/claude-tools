#!/bin/bash
set -e

# Claude Code Notify 제거

HOOKS_DIR="$HOME/.claude/hooks"
SETTINGS="$HOME/.claude/settings.json"

echo "🔔 Claude Code Notify 제거"

# notify.sh 삭제
if [ -f "$HOOKS_DIR/notify.sh" ]; then
  rm -f "$HOOKS_DIR/notify.sh"
  echo "  ✅ notify.sh 삭제"
else
  echo "  ⏭️  notify.sh 없음"
fi

# settings.json에서 hook 제거
if [ -f "$SETTINGS" ]; then
  python3 -c "
import json
with open('$SETTINGS') as f: d = json.load(f)
if 'Notification' in d.get('hooks', {}):
    del d['hooks']['Notification']
    if not d['hooks']:
        del d['hooks']
    with open('$SETTINGS', 'w') as f: json.dump(d, f, indent=2, ensure_ascii=False)
    print('  ✅ settings.json에서 hook 제거')
else:
    print('  ⏭️  settings.json에 hook 없음')
" 2>/dev/null
fi

echo "🎉 제거 완료"
