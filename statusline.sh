#!/bin/bash

# Read JSON input from stdin
input=$(cat)

# ANSI color codes
RESET='\033[0m'
BOLD='\033[1m'

# Foreground colors
GREEN='\033[32m'
YELLOW='\033[33m'
BRIGHT_RED='\033[91m'
CYAN='\033[36m'
MAGENTA='\033[35m'
ORANGE='\033[38;5;214m'

# Extract values
current_dir=$(echo "$input" | jq -r '.workspace.current_dir')
# Model family only, when the name has the expected shape:
# "Opus 5.5 (1M context)" -> "Opus", "Claude Sonnet 4" -> "Sonnet", "Claude 3.5 Haiku" -> "Haiku".
# Any other name is shown in full.
model_name=$(echo "$input" | jq -r '.model.display_name // .model.id // empty')
model=$(echo "$model_name" | sed -nE \
    -e 's/^(Claude )?([A-Z][a-z]+)( [0-9][0-9.]*)?( \([^)]*\))?$/\2/p' \
    -e 's/^Claude [0-9][0-9.]* ([A-Z][a-z]+)( \([^)]*\))?$/\1/p')
[ -z "$model" ] || [ "$model" = "Claude" ] && model="$model_name"

# Get directory name
dir_name=$(basename "$current_dir")

# Get git branch (skip optional locks to avoid blocking)
git_info=""
if [ -d "$current_dir/.git" ] || git -C "$current_dir" rev-parse --git-dir > /dev/null 2>&1; then
    git_dir=$(git -C "$current_dir" -c core.fsmonitor=false rev-parse --absolute-git-dir 2>/dev/null)

    branch=$(git -C "$current_dir" -c core.fsmonitor=false branch --show-current 2>/dev/null)
    if [ -z "$branch" ]; then
        # A rebase detaches HEAD; recover the branch being rebased from its state file
        for head_name_file in "$git_dir/rebase-merge/head-name" "$git_dir/rebase-apply/head-name"; do
            if [ -f "$head_name_file" ]; then
                branch=$(sed 's|^refs/heads/||' "$head_name_file" 2>/dev/null)
                break
            fi
        done
    fi
    if [ -z "$branch" ]; then
        detached_sha=$(git -C "$current_dir" -c core.fsmonitor=false rev-parse --short HEAD 2>/dev/null)
        [ -n "$detached_sha" ] && branch="detached@${detached_sha}"
    fi
    if [ -n "$branch" ]; then
        # Extract JIRA ticket if present (e.g., GPT-1234, ABC-123)
        jira_ticket=$(echo "$branch" | grep -oE '[A-Z]+-[0-9]+' | head -1)
        if [ -n "$jira_ticket" ]; then
            display_branch="$jira_ticket"
        else
            display_branch="$branch"
            if [ "${#display_branch}" -gt 20 ]; then
                display_branch="${display_branch:0:19}…"
            fi
        fi

        git_info="$(printf '%b' "$YELLOW")@${display_branch}$(printf '%b' "$RESET")"
    fi
fi

# Color for a token count, on a fixed 200k scale whatever the model's window:
# four even bands up to 200k (cyan, green, yellow, orange), bright red beyond it.
token_count_color() {
    local count="$1"
    if   [ "$count" -lt 50000 ];  then printf '%s' "$CYAN"
    elif [ "$count" -lt 100000 ]; then printf '%s' "$GREEN"
    elif [ "$count" -lt 150000 ]; then printf '%s' "$YELLOW"
    elif [ "$count" -le 200000 ]; then printf '%s' "$ORANGE"
    else                               printf '%s' "$BRIGHT_RED"
    fi
}

# Compact token count: 950, 12.3k, 456k, 1.2M
format_token_count() {
    awk -v count="$1" 'BEGIN {
        if (count >= 1000000) printf "%.1fM", count / 1000000
        else if (count >= 100000) printf "%.0fk", count / 1000
        else if (count >= 1000) printf "%.1fk", count / 1000
        else printf "%d", count
    }'
}

# Tokens currently in the context window: the last request's input, cache writes, and cache reads
ctx_tokens=$(echo "$input" | jq -r '.context_window.current_usage // empty | (.input_tokens // 0) + (.cache_creation_input_tokens // 0) + (.cache_read_input_tokens // 0)')
ctx_segment=""
if [ -n "$ctx_tokens" ]; then
    ctx_segment=" $(printf '%b%s%b' "$(token_count_color "$ctx_tokens")" "$(format_token_count "$ctx_tokens")" "$RESET")"
fi

# Output
# Format: / dir@branch model 12.3k
output=$(printf '%b%s%b%s %b%s%b' \
    "$CYAN$BOLD" "/ $dir_name" "$RESET" \
    "$git_info" \
    "$MAGENTA" "$model" "$RESET")

output="${output}${ctx_segment}"

printf '%s%b\n' "$output" "$RESET"
