#!/bin/bash

# Read JSON input from stdin
input=$(cat)

# Extract values from JSON
model=$(echo "$input" | jq -r '.model.display_name')
cwd=$(echo "$input" | jq -r '.workspace.current_dir')
total_input=$(echo "$input" | jq -r '.context_window.total_input_tokens')
total_output=$(echo "$input" | jq -r '.context_window.total_output_tokens')
context_size=$(echo "$input" | jq -r '.context_window.context_window_size')

# Calculate token usage
total_tokens=$((total_input + total_output))

# Get directory name
dir_name=$(basename "$cwd")

# Git branch
git_branch=""
if git -C "$cwd" rev-parse --git-dir > /dev/null 2>&1; then
  git_branch=$(git -C "$cwd" branch --show-current 2>/dev/null)
fi

# Build status line
printf "\033[36m%s\033[0m" "$dir_name"

if [ -n "$git_branch" ]; then
  printf " \033[90mon\033[0m \033[35m%s\033[0m" "$git_branch"
fi

printf " \033[90m|\033[0m \033[90m%s\033[0m" "$model"
printf " \033[90m|\033[0m \033[32m%dk/%dk\033[0m" "$((total_tokens / 1000))" "$((context_size / 1000))"
