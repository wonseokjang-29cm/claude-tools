# Claude Tools

Claude Code 작업 효율을 높이는 macOS 유틸리티 모음.

## 설치

```bash
# 전체 설치 (대화형 선택)
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/install.sh | bash

# 개별 설치
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/notify/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/worktree/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/ccf/install.sh | bash
```

## 제거

```bash
# 전체 제거
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/uninstall.sh | bash

# 개별 제거
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/notify/uninstall.sh | bash
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/worktree/uninstall.sh | bash
curl -fsSL https://raw.githubusercontent.com/wonseokjang-29cm/claude-tools/main/ccf/uninstall.sh | bash
```

## 도구

### notify

Claude Code 작업 완료/입력 대기 시 macOS 알림을 보냅니다.

- **의존성**: `terminal-notifier` (brew), `python3` (macOS 내장)
- **동작**: Claude Code hook으로 등록되어 자동 실행
- transcript에서 마지막 Q&A를 추출하여 알림 메시지에 표시

### worktree

Git worktree를 대화형으로 관리하는 Node.js CLI.

- **의존성**: `Node.js`
- **기능**: 워크트리 생성/목록/삭제, 에디터 열기, Claude Code 실행
- **실행**: `worktree`

### ccf

fzf로 git repo를 선택하고 iTerm2 새 탭에서 Claude Code를 실행합니다.

- **의존성**: `fzf` (brew), `claude` CLI, `iTerm2`
- **설정**: `~/.ccfrc`에서 검색 디렉토리 지정
- **실행**: `ccf`

```bash
# ~/.ccfrc
SEARCH_DIRS=(~/projects ~/work ~/Documents)
```

## 구조

```
claude-tools/
├── install.sh          # 통합 설치
├── uninstall.sh        # 통합 제거
├── notify/
│   ├── notify.sh       # 알림 스크립트
│   ├── install.sh
│   └── uninstall.sh
├── worktree/
│   ├── worktree        # Node.js CLI
│   ├── install.sh
│   └── uninstall.sh
└── ccf/
    ├── ccf             # fzf + iTerm2 launcher
    ├── install.sh
    └── uninstall.sh
```

## 요구사항

- macOS
- Homebrew
- python3 (macOS 내장)
- Node.js (worktree용)
- iTerm2 (ccf용)
