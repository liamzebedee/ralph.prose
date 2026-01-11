#!/bin/bash
# Tail and format Claude stream-json output
# Usage: ./tail-claude.sh [logfile]
#   or pipe: ./loop.sh build 2>&1 | ./tail-claude.sh

set -euo pipefail

# Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
GRAY='\033[0;90m'
BOLD='\033[1m'
RESET='\033[0m'

format_line() {
  local line="$1"

  # Skip empty lines
  [[ -z "$line" ]] && return

  # Check if it's valid JSON
  if ! echo "$line" | jq -e . >/dev/null 2>&1; then
    # Not JSON, print as-is (loop status messages, etc.)
    echo "$line"
    return
  fi

  local msg_type=$(echo "$line" | jq -r '.type // empty')

  case "$msg_type" in
    assistant)
      # Extract content array
      local content=$(echo "$line" | jq -r '.message.content[]?' 2>/dev/null)

      # Check for text content
      local text=$(echo "$line" | jq -r '.message.content[]? | select(.type == "text") | .text // empty' 2>/dev/null)
      if [[ -n "$text" ]]; then
        echo -e "\n${GREEN}${text}${RESET}\n"
      fi

      # Check for tool use
      local tool_name=$(echo "$line" | jq -r '.message.content[]? | select(.type == "tool_use") | .name // empty' 2>/dev/null)
      if [[ -n "$tool_name" ]]; then
        local tool_input=$(echo "$line" | jq -r '.message.content[]? | select(.type == "tool_use") | .input | to_entries | map("\(.key): \(.value | if type == "string" then (if (. | length) > 80 then .[0:80] + "..." else . end) else . end)") | join(", ")' 2>/dev/null)
        echo -e "${CYAN}▶ ${tool_name}${RESET} ${GRAY}${tool_input}${RESET}"
      fi
      ;;

    user)
      # Tool results - show abbreviated
      local tool_id=$(echo "$line" | jq -r '.message.content[]? | select(.type == "tool_result") | .tool_use_id // empty' 2>/dev/null | head -1)
      if [[ -n "$tool_id" ]]; then
        local result_preview=$(echo "$line" | jq -r '.message.content[]? | select(.type == "tool_result") | .content // empty' 2>/dev/null | head -3 | tr '\n' ' ' | cut -c1-100)
        if [[ -n "$result_preview" ]]; then
          echo -e "${GRAY}  ← ${result_preview}...${RESET}"
        fi
      fi
      ;;

    result)
      # Final result
      local result_text=$(echo "$line" | jq -r '.result // empty' 2>/dev/null)
      if [[ -n "$result_text" ]]; then
        echo -e "\n${BOLD}${GREEN}═══ RESULT ═══${RESET}"
        echo -e "${GREEN}${result_text}${RESET}"
      fi
      ;;

    error)
      local error_msg=$(echo "$line" | jq -r '.error.message // .error // empty' 2>/dev/null)
      echo -e "${YELLOW}ERROR: ${error_msg}${RESET}"
      ;;
  esac
}

# Main: read from file or stdin
if [[ $# -gt 0 && -f "$1" ]]; then
  tail -f "$1" | while IFS= read -r line; do
    format_line "$line"
  done
else
  while IFS= read -r line; do
    format_line "$line"
  done
fi
