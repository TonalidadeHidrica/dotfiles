#!/usr/bin/env bash
set -euo pipefail
umask 077

sbx=${1:?Usage: archive-codex.sh SANDBOX [DEST]}
dest=${2:-"$HOME/codex-archives/$sbx"}

remote=$(sbx exec "$sbx" sh -c 'echo "${CODEX_HOME:-$HOME/.codex}"')

tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir -p "$tmp"/{codex,supplementary}

files=$(sbx exec "$sbx" bash -c '
    cd "$1" || exit 1
    shopt -s nullglob
    for f in sessions archived_sessions session_index.jsonl history.jsonl \
        state_*.sqlite* thread_history_*.sqlite* goals_*.sqlite* \
        memories_*.sqlite* memories AGENTS.md rules
    do
        if [[ -e "$f" ]]; then
            printf "%s\n" "$f"
        fi
    done
' bash "$remote")

while IFS= read -r file; do
    case "$file" in
        "") continue ;;
        sessions|archived_sessions|session_index.jsonl|history.jsonl)
            group=codex ;;
        *)
            group=supplementary ;;
    esac

    sbx cp "$sbx:$remote/$file" "$tmp/$group/"
done <<< "$files"

sbx exec "$sbx" codex --version > "$tmp/supplementary/version.txt"

mkdir -p "$dest"/{codex,supplementary}
rsync -rtc --itemize-changes "$tmp/codex/" "$dest/codex/"
rsync -rtc --itemize-changes --delete \
    "$tmp/supplementary/" "$dest/supplementary/"

echo "Archived to $dest"
