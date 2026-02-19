#!/bin/bash

INPUT=$(cat)

# python3(macOS 내장)으로 JSON 파싱
TITLE=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('title','Claude Code'))" 2>/dev/null)
TRANSCRIPT=$(echo "$INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('transcript_path',''))" 2>/dev/null)

# transcript에서 마지막 질문(human)과 답변(assistant) 추출
MESSAGE=""
if [ -n "$TRANSCRIPT" ] && [ -f "$TRANSCRIPT" ]; then
  MESSAGE=$(tail -100 "$TRANSCRIPT" \
    | python3 -c "
import sys, json
last_question = ''
last_answer = ''
for line in sys.stdin:
    try:
        d = json.loads(line)
        if d.get('type') == 'user':
            content = d.get('message',{}).get('content', '')
            if isinstance(content, list):
                for c in content:
                    if c.get('type') == 'text':
                        q = c['text'].strip().split('\n')[0][:100]
                        if q:
                            last_question = q
                        break
            elif isinstance(content, str) and content.strip():
                last_question = content.strip().split('\n')[0][:100]
        elif d.get('type') == 'assistant':
            for c in d.get('message',{}).get('content',[]):
                if c.get('type') == 'text':
                    lines = [l for l in c['text'].strip().split('\n') if l.strip()]
                    a = lines[0][:200] if lines else ''
                    if a:
                        last_answer = a
    except:
        pass
parts = []
if last_question:
    parts.append('Q: ' + last_question)
if last_answer:
    parts.append('A: ' + last_answer)
print('\n'.join(parts) if parts else '')
" 2>/dev/null)
fi

[ -z "$MESSAGE" ] && MESSAGE="작업이 완료되었습니다"
[ -z "$TITLE" ] && TITLE="Claude Code"

# 터미널 윈도우 타이틀 가져오기
BUNDLE="${__CFBundleIdentifier:-}"
if [ -z "$BUNDLE" ]; then
  case "${TERM_PROGRAM:-}" in
    iTerm.app)       BUNDLE="com.googlecode.iterm2" ;;
    Apple_Terminal)  BUNDLE="com.apple.Terminal" ;;
    ghostty)         BUNDLE="com.mitchellh.ghostty" ;;
    WarpTerminal)    BUNDLE="dev.warp.Warp-Stable" ;;
  esac
fi

WIN_TITLE=""
if [ -n "$BUNDLE" ]; then
  WIN_TITLE=$(osascript -e "tell application \"System Events\" to get name of window 1 of (first process whose bundle identifier is \"$BUNDLE\")" 2>/dev/null)
fi

if [ -n "$WIN_TITLE" ]; then
  TITLE="$TITLE - $WIN_TITLE"
elif [ -n "${PWD:-}" ]; then
  TITLE="$TITLE - $(basename "$PWD")"
fi

# --- 알림 전송 ---
terminal-notifier \
  -title "$TITLE" \
  -message "$MESSAGE" \
  -sound default \
  -group "claude-code" &>/dev/null &

exit 0
