# Kev Theme
# A custom oh-my-zsh theme with jujutsu (jj) integration
# Based on agnoster's powerline-style arrows
# Uses iTerm/terminal color scheme colors for automatic light/dark mode support

# Powerline separator characters
SEGMENT_SEPARATOR=$'\ue0b0'
LEFT_SUBSEGMENT=$'\ue0b1'

# Color configuration using named ANSI colors
# These will adapt to your iTerm color scheme automatically
# Names: black, red, green, yellow, blue, magenta, cyan, white
COLOR_USER_BG=blue
COLOR_USER_FG=black

COLOR_HOST_BG=magenta
COLOR_HOST_FG=black

COLOR_DIR_BG=cyan
COLOR_DIR_FG=black

COLOR_JJ_CLEAN_BG=green
COLOR_JJ_CLEAN_FG=black

COLOR_JJ_DIRTY_BG=yellow
COLOR_JJ_DIRTY_FG=black

COLOR_JJ_CONFLICT_BG=red
COLOR_JJ_CONFLICT_FG=white

COLOR_JJ_PARENT_BG=blue
COLOR_JJ_PARENT_FG=black

# Default user to hide (set this in your .zshrc if needed)
# export DEFAULT_USER="yourusername"

# Current background color for separator transitions
CURRENT_BG='NONE'

# Format a change ID with bold unique prefix like jj does
# Usage: format_change_id full_id shortest_id
format_change_id() {
  local full_id="$1"
  local shortest_id="$2"
  local shortest_len=${#shortest_id}

  # Split into bold prefix and rest
  local prefix="${full_id:0:$shortest_len}"
  local rest="${full_id:$shortest_len:8-$shortest_len}"  # Show up to 8 chars total like jj

  # Return with bold formatting for the unique prefix
  echo "%B${prefix}%b${rest}"
}

# Begin a segment
# Usage: prompt_segment bg fg [content]
# Note: Arrow alignment depends on your terminal font. For best results, use a Powerline-patched
# font like "Meslo LG M for Powerline" or "Source Code Pro for Powerline"
prompt_segment() {
  local bg fg
  [[ -n $1 ]] && bg="%K{$1}" || bg="%k"
  [[ -n $2 ]] && fg="%F{$2}" || fg="%f"

  if [[ $CURRENT_BG != 'NONE' && $1 != $CURRENT_BG ]]; then
    # Add separator with previous segment's color as foreground
    echo -n " %{$bg%F{$CURRENT_BG}%}$SEGMENT_SEPARATOR%{$fg%} "
  else
    echo -n "%{$bg%}%{$fg%} "
  fi

  CURRENT_BG=$1
  [[ -n $3 ]] && echo -n $3
}

# End the prompt, closing any open segments
prompt_end() {
  if [[ -n $CURRENT_BG ]]; then
    echo -n " %{%k%F{$CURRENT_BG}%}$SEGMENT_SEPARATOR"
  else
    echo -n "%{%k%}"
  fi
  echo -n "%{%f%}"
  CURRENT_BG=''
}

# Username segment (only shown if not DEFAULT_USER)
prompt_user() {
  if [[ -n "${DEFAULT_USER}" && "${USER}" != "${DEFAULT_USER}" ]] || [[ -z "${DEFAULT_USER}" ]]; then
    prompt_segment $COLOR_USER_BG $COLOR_USER_FG "%n"
  fi
}

# Hostname segment (only shown if in SSH session)
prompt_host() {
  if [[ -n "$SSH_CONNECTION" ]] || [[ -n "$SSH_CLIENT" ]] || [[ -n "$SSH_TTY" ]]; then
    prompt_segment $COLOR_HOST_BG $COLOR_HOST_FG "%m"
  fi
}

# Directory segment
prompt_dir() {
  prompt_segment $COLOR_DIR_BG $COLOR_DIR_FG '%~'
}

# Git version control segment (fallback)
prompt_git() {
  # Check if we're in a git repository
  local git_dir=$(git rev-parse --git-dir 2>/dev/null)
  if [[ -z "$git_dir" ]]; then
    return
  fi

  # Get current branch/ref
  local ref=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)

  # Check for uncommitted changes (staged or unstaged)
  local has_changes=""
  if ! git diff --quiet 2>/dev/null || ! git diff --cached --quiet 2>/dev/null; then
    has_changes="✓"  # Option 1: check mark for changes
  fi

  # Check for untracked files
  local has_untracked=""
  if [[ -n $(git ls-files --others --exclude-standard 2>/dev/null) ]]; then
    has_untracked="❓"  # Option 2: question mark emoji
  fi

  # Check if ahead/behind remote
  local ahead_behind=""
  local upstream=$(git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null)
  if [[ -n "$upstream" ]]; then
    local ahead=$(git rev-list --count @{u}..HEAD 2>/dev/null)
    local behind=$(git rev-list --count HEAD..@{u} 2>/dev/null)

    if [[ "$ahead" -gt 0 ]] && [[ "$behind" -gt 0 ]]; then
      ahead_behind="⇵${ahead}/${behind}"  # Diverged
    elif [[ "$ahead" -gt 0 ]]; then
      ahead_behind="⬆️${ahead}"  # Ahead
    elif [[ "$behind" -gt 0 ]]; then
      ahead_behind="⬇️${behind}"  # Behind
    fi
  fi

  # Check for stashes
  local has_stash=""
  local stash_count=$(git stash list 2>/dev/null | wc -l | tr -d ' ')
  if [[ "$stash_count" -gt 0 ]]; then
    has_stash="±${stash_count}"
  fi

  # Determine color
  local bg_color fg_color
  if [[ -n "$has_changes" ]]; then
    bg_color=$COLOR_JJ_DIRTY_BG
    fg_color=$COLOR_JJ_DIRTY_FG
  else
    bg_color=$COLOR_JJ_CLEAN_BG
    fg_color=$COLOR_JJ_CLEAN_FG
  fi

  local display="git:${ref}"
  local indicators="${has_changes}${has_untracked}${ahead_behind}${has_stash}"
  if [[ -n "$indicators" ]]; then
    display="${display} ${indicators}"
  fi

  prompt_segment $bg_color $fg_color "$display"
}

# Jujutsu (jj) version control segment
# Shows parent ⏵ current in a single segment
prompt_jj() {
  # Check if we're in a jj repository
  if ! command -v jj &> /dev/null; then
    # Fall back to git if jj is not available
    prompt_git
    return
  fi

  # Try to get jj status (will fail if not in a jj repo)
  local jj_root=$(jj root 2>/dev/null)
  if [[ -z "$jj_root" ]]; then
    # Fall back to git if not in a jj repo
    prompt_git
    return
  fi

  # Get current commit info
  local change_id_full=$(jj log -r @ --no-graph -T 'change_id' 2>/dev/null | head -n1)
  local change_id_shortest=$(jj log -r @ --no-graph -T 'change_id.shortest()' 2>/dev/null | head -n1)
  local change_id=$(format_change_id "$change_id_full" "$change_id_shortest")
  local bookmarks=$(jj log -r @ --no-graph -T 'bookmarks' 2>/dev/null | head -n1)

  # Get parent commit info
  local parent_id_full=$(jj log -r '@-' --no-graph -T 'change_id' 2>/dev/null | head -n1)
  local parent_id_shortest=$(jj log -r '@-' --no-graph -T 'change_id.shortest()' 2>/dev/null | head -n1)
  local parent_id=$(format_change_id "$parent_id_full" "$parent_id_shortest")
  local parent_bookmarks=$(jj log -r '@-' --no-graph -T 'bookmarks' 2>/dev/null | head -n1)

  # Check various status conditions
  local has_conflict=$(jj log -r @ --no-graph -T 'if(conflict, "conflict", "")' 2>/dev/null | head -n1)
  local has_description=$(jj log -r @ --no-graph -T 'if(description, "desc", "")' 2>/dev/null | head -n1)
  local is_empty=$(jj log -r @ --no-graph -T 'if(empty, "empty", "")' 2>/dev/null | head -n1)
  local has_children=$(jj log -r 'children(@)' --no-graph -T 'change_id.shortest()' 2>/dev/null | head -n1)

  # Check if ahead of remote (for bookmarks that track remotes)
  local ahead_remote=""
  if [[ -n "$bookmarks" && "$bookmarks" != "" ]]; then
    # Count commits ahead of remote bookmark
    local remote_bookmark=$(echo "$bookmarks" | grep -o '[^@]*@[^@]*' | head -1)
    if [[ -n "$remote_bookmark" ]]; then
      local ahead_count=$(jj log -r "${bookmarks}..${remote_bookmark}" --no-graph -T 'change_id.shortest()' 2>/dev/null | wc -l | tr -d ' ')
      local behind_count=$(jj log -r "${remote_bookmark}..${bookmarks}" --no-graph -T 'change_id.shortest()' 2>/dev/null | wc -l | tr -d ' ')

      if [[ "$ahead_count" -gt 0 ]] && [[ "$behind_count" -gt 0 ]]; then
        ahead_remote="⇵${ahead_count}/${behind_count}"
      elif [[ "$ahead_count" -gt 0 ]]; then
        ahead_remote="⬆️${ahead_count}"
      elif [[ "$behind_count" -gt 0 ]]; then
        ahead_remote="⬇️${behind_count}"
      fi
    fi
  fi

  # Determine segment color based on current commit status
  local bg_color fg_color
  if [[ -n "$has_conflict" ]]; then
    bg_color=$COLOR_JJ_CONFLICT_BG
    fg_color=$COLOR_JJ_CONFLICT_FG
  elif [[ -z "$is_empty" ]]; then
    # Has changes
    bg_color=$COLOR_JJ_DIRTY_BG
    fg_color=$COLOR_JJ_DIRTY_FG
  else
    # Clean/empty
    bg_color=$COLOR_JJ_CLEAN_BG
    fg_color=$COLOR_JJ_CLEAN_FG
  fi

  # Build parent part
  local parent_display="${parent_id}"
  if [[ -n "$parent_bookmarks" && "$parent_bookmarks" != "" ]]; then
    parent_display="${parent_display} ${parent_bookmarks}"
  fi

  # Build current part
  local current_display="${change_id}"
  if [[ -n "$bookmarks" && "$bookmarks" != "" ]]; then
    current_display="${current_display} ${bookmarks}"
  fi

  # Add status indicators to current
  local indicators=""
  [[ -z "$is_empty" ]] && indicators="${indicators}✓"  # Option 1: has changes
  [[ -z "$has_description" ]] && indicators="${indicators}❓"  # Option 2: no description
  [[ -n "$has_conflict" ]] && indicators="${indicators}❌"  # Option 2: has conflict
  [[ -n "$has_children" ]] && indicators="${indicators}⬆️"  # Option 2: has children
  [[ -n "$ahead_remote" ]] && indicators="${indicators}${ahead_remote}"  # ahead/behind remote

  if [[ -n "$indicators" ]]; then
    current_display="${current_display} ${indicators}"
  fi

  # Combine with subsegment separator
  local display="${parent_display} ${LEFT_SUBSEGMENT} ${current_display}"

  prompt_segment $bg_color $fg_color "$display"
}

# Build the prompt
build_prompt() {
  RETVAL=$?
  prompt_user
  prompt_host
  prompt_dir
  prompt_jj
  prompt_end
}

# Separator line between commands
separator_line() {
  # Use perl to repeat the UTF-8 character properly
  # Use tput cols to get terminal width, fallback to COLUMNS or 80
  local term_width=$(tput cols 2>/dev/null || echo "${COLUMNS:-80}")
  [[ "$term_width" -le 0 ]] && term_width=80
  perl -E 'say "─" x '"$term_width"
}

# Set the prompts
# Use precmd to print separator before each prompt
precmd() {
  # Print separator in dim color
  print -P "%F{240}$(separator_line)%f"
}

# Main prompt
PROMPT='%{%f%b%k%}$(build_prompt) '
