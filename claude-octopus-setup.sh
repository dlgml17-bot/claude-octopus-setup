#!/bin/bash
# Claude Octopus Setup Script
# 다른 PC에서 이 스크립트를 실행하면 동일한 환경이 구성됩니다.
# 사전 요구사항: Node.js, npm, Claude Code CLI

set -e

echo "=== Claude Octopus 셋업 시작 ==="

# 1. Codex CLI 설치
echo "[1/4] Codex CLI 설치..."
if command -v codex &> /dev/null; then
    echo "  ✓ Codex 이미 설치됨"
else
    npm install -g @openai/codex
    echo "  ✓ Codex 설치 완료"
fi

# 2. Gemini CLI 설치
echo "[2/4] Gemini CLI 설치..."
if command -v gemini &> /dev/null; then
    echo "  ✓ Gemini 이미 설치됨"
else
    npm install -g @google/gemini-cli
    echo "  ✓ Gemini 설치 완료"
fi

# 3. settings.json 설정
echo "[3/4] Claude settings.json 구성..."
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR"

SETTINGS_FILE="$CLAUDE_DIR/settings.json"
if [ -f "$SETTINGS_FILE" ]; then
    echo "  ⚠ settings.json 이미 존재 — 백업 후 덮어씁니다"
    cp "$SETTINGS_FILE" "$SETTINGS_FILE.bak"
fi

cat > "$SETTINGS_FILE" << 'SETTINGS'
{
  "enabledPlugins": {
    "superpowers@claude-plugins-official": true,
    "octo@nyldn-plugins": true
  },
  "extraKnownMarketplaces": {
    "nyldn-plugins": {
      "source": {
        "source": "git",
        "url": "https://github.com/nyldn/claude-octopus.git"
      }
    }
  }
}
SETTINGS
echo "  ✓ settings.json 구성 완료"

# 4. 안내
echo "[4/4] 수동 설정 필요 항목:"
echo ""
echo "  Claude Code에서 다음 명령어를 실행하세요:"
echo "    /plugin marketplace add https://github.com/nyldn/claude-octopus.git"
echo "    /plugin install octo@nyldn-plugins"
echo ""
echo "  인증 (각 PC에서 별도로 필요):"
echo "    codex login          # OpenAI OAuth 인증"
echo "    gemini               # Google OAuth 인증 (브라우저 열림)"
echo ""
echo "=== 셋업 완료 ==="
echo "Claude Code를 재시작한 후 /octo:setup 으로 확인하세요."
