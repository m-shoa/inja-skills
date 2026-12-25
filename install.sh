#!/bin/sh
# Link every skill in this repo into ~/.claude/skills, so edits here take effect at once.
set -e
src="$(cd "$(dirname "$0")" && pwd)/skills"
dst="$HOME/.claude/skills"
mkdir -p "$dst"
for dir in "$src"/*/; do
    name="$(basename "$dir")"
    target="$dst/$name"
    if [ -L "$target" ]; then
        rm "$target"
    elif [ -e "$target" ]; then
        echo "skip $name: $target exists and is not a link"
        continue
    fi
    ln -s "${dir%/}" "$target"
    echo "linked $name"
done

# Copy the empty language file once; the skills save the user's answers in it.
lang="$HOME/.config/inja-skills/inja-language.md"
if [ ! -e "$lang" ]; then
    mkdir -p "$(dirname "$lang")"
    cp "$src/inja-language.md" "$lang"
    echo "created $lang"
fi
