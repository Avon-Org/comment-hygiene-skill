#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skill="$root/skill"

install_to() {
    destination="$1/comment-hygiene"
    mkdir -p "$destination/agents"
    cp "$skill/SKILL.md" "$destination/SKILL.md"
    cp "$skill/agents/openai.yaml" "$destination/agents/openai.yaml"
    printf 'Installed comment-hygiene in %s\n' "$destination"
}

case "${1:-all}" in
    claude)
        install_to "$HOME/.claude/skills"
        ;;
    codex)
        install_to "$HOME/.agents/skills"
        ;;
    all)
        install_to "$HOME/.claude/skills"
        install_to "$HOME/.agents/skills"
        ;;
    *)
        printf 'Usage: %s [claude|codex|all]\n' "$0" >&2
        exit 2
        ;;
esac
