# Kev Oh-My-Zsh Theme

A custom oh-my-zsh theme with powerline-style arrows and jujutsu (jj) version control integration.

## Features

- **Powerline arrows**: Clean, modern prompt with arrow separators between segments
- **Conditional segments**: Shows username (if not default user), hostname (if not localhost), and current directory
- **Jujutsu integration**: Displays:
  - Change ID (abbreviated)
  - Current bookmark(s) if any
  - Status indicators:
    - `●` - Has uncommitted changes (not empty)
    - `?` - No description
    - `✖` - Has conflicts
- **Automatic theme adaptation**: Uses named ANSI colors that adapt to your iTerm/terminal color scheme, automatically supporting both light and dark modes
- **Smart coloring**:
  - Conflict = red background
  - Dirty/has changes = yellow background
  - Clean/empty = green background
  - Username = blue background
  - Hostname = magenta background
  - Directory = cyan background

## Installation

1. Copy `kev.zsh-theme` to your oh-my-zsh custom themes directory:
   ```bash
   cp kev.zsh-theme ~/.oh-my-zsh/custom/themes/
   ```

2. Update your `~/.zshrc` to use the theme:
   ```bash
   ZSH_THEME="kev"
   ```

3. (Optional) Set your default user to hide username when it matches:
   ```bash
   export DEFAULT_USER="yourusername"
   ```

4. Reload your shell:
   ```bash
   source ~/.zshrc
   ```

## Requirements

- oh-my-zsh
- A terminal with Powerline font support (for arrow characters)
- jj (jujutsu) for version control features

## Customization

The theme uses named ANSI colors (black, red, green, yellow, blue, magenta, cyan, white) which automatically adapt to your terminal's color scheme. To customize:

1. **Via iTerm color scheme**: Simply change your iTerm color preset, and the theme will automatically use the new colors
2. **Via theme file**: Edit the color variables at the top of `kev.zsh-theme`:
   - `COLOR_USER_BG/FG` - Username segment colors
   - `COLOR_HOST_BG/FG` - Hostname segment colors
   - `COLOR_DIR_BG/FG` - Directory segment colors
   - `COLOR_JJ_*` - Jujutsu status colors

   You can use any of the named colors or specific 256-color codes (0-255) if you want fixed colors that don't adapt to your color scheme.

## Development

This theme was created with Claude Code and uses:
- Jujutsu (jj) for version control
- Git as the backing store for jj

To contribute or modify, simply edit the `kev.zsh-theme` file and test by sourcing your zshrc.
