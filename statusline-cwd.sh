#!/usr/bin/env bash
# statusline-cwd.sh — wraps claude-statusbar and appends the current working directory

CLAUDE_STATUSBAR="/Users/yuanqiaokeji/.local/share/uv/tools/claude-statusbar/bin/claude-statusbar"

# Read stdin once into a variable so we can pass it to both jq and claude-statusbar
input=$(cat)

# Extract cwd from the JSON payload; fall back to $PWD if absent
raw_cwd=$(echo "$input" | jq -r '.cwd // empty' 2>/dev/null)
if [ -z "$raw_cwd" ]; then
  raw_cwd="$PWD"
fi

# Shorten the path: replace $HOME with ~
short_cwd="${raw_cwd/#$HOME/~}"

# If still more than 2 path components after the leading ~ or /, keep only the last 2
# Count components (split on /)
component_count=$(echo "$short_cwd" | tr -cd '/' | wc -c | tr -d ' ')
if [ "$component_count" -gt 2 ]; then
  parent=$(echo "$short_cwd" | rev | cut -d'/' -f2 | rev)
  base=$(echo "$short_cwd" | rev | cut -d'/' -f1 | rev)
  short_cwd=".../$parent/$base"
fi

# Get claude-statusbar output, passing the same JSON payload and the --hide-pet flag
bar_output=$(echo "$input" | "$CLAUDE_STATUSBAR" --hide-pet 2>/dev/null)

# Print combined output
printf "%s | %s" "$bar_output" "$short_cwd"
