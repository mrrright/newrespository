#!/bin/bash
# Reinstalls the catalog skills (skills-setup.sh) in Claude Code cloud sessions.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# Skip if the skills were already installed from this exact list.
# The hash file lives in the directory the install fills, so it goes away with the skills.
mkdir -p "$HOME/.claude/skills"
hashes="$HOME/.claude/skills/.session-start.sha256"
if ! sha256sum --check --status "$hashes" 2>/dev/null; then
  rm -f "$hashes"
  out=$(bash skills-setup.sh)
  [ -n "$out" ] && echo "$out" >&2
  # One repo (ericosiu/ai-marketing-skills) always reports a failure: two of its skills
  # have broken YAML upstream. More failures mean a real problem, so retry next session.
  if [ "$(printf '%s' "$out" | grep -c 'skill install failed' || true)" -le 1 ]; then
    sha256sum skills-setup.sh .claude/hooks/session-start.sh > "$hashes"
  fi
fi
