# Kev Oh-My-Zsh Theme

A modern, informative zsh prompt theme featuring **powerline arrows** and **Jujutsu version control** integration.

![Kev Theme Example](example.png)

## ✨ What Makes It Special

- **Jujutsu-first**: Unlike most themes that only support git, this theme was built specifically for [Jujutsu (jj)](https://github.com/martinvonz/jj) - the next-generation version control system
- **Smart context display**: Only shows what matters - username appears when you're not the default user, hostname when you're not on localhost
- **Rich VCS information**: See at a glance:
  - Current change ID
  - Active bookmarks
  - Conflict status
  - Whether changes are staged
  - Missing descriptions
- **Automatic theme adaptation**: Uses named ANSI colors that seamlessly adapt to your terminal's color scheme - switch between light and dark modes without any configuration
- **Powerline aesthetics**: Clean, modern arrow separators between prompt segments

## 🎨 Color Scheme

The theme uses semantic colors that automatically adapt to your iTerm/terminal color palette:

| Segment | Background | Meaning |
|---------|-----------|---------|
| Username | Blue | Current user (when not default) |
| Hostname | Magenta | Current machine (when not localhost) |
| Directory | Cyan | Current working directory |
| JJ Clean | Green | Working copy is empty (no uncommitted changes) |
| JJ Dirty | Yellow | Working copy has uncommitted changes |
| JJ Conflict | Red | Working copy has unresolved conflicts |

## 📊 Status Indicators

- `●` - Has uncommitted changes (working copy not empty)
- `?` - No commit description
- `✖` - Has unresolved conflicts

## 🚀 Installation

### Prerequisites

- [oh-my-zsh](https://ohmyz.sh/)
- A terminal with [Powerline font](https://github.com/powerline/fonts) support (for arrow characters)
- [Jujutsu (jj)](https://github.com/martinvonz/jj) for version control features

### Install the theme

1. **Copy the theme file**:
   ```bash
   cp kev.zsh-theme ~/.oh-my-zsh/custom/themes/
   ```

   Or clone this repo:
   ```bash
   git clone https://github.com/yourusername/ohmyzsh-kev-theme.git
   cp ohmyzsh-kev-theme/kev.zsh-theme ~/.oh-my-zsh/custom/themes/
   ```

2. **Update your `~/.zshrc`**:
   ```bash
   ZSH_THEME="kev"
   ```

3. **Optional: Set your default user** to hide username when it matches:
   ```bash
   export DEFAULT_USER="kevin"  # or your username
   ```

4. **Reload your shell**:
   ```bash
   source ~/.zshrc
   ```

## 🎛️ Customization

### Using your terminal's color scheme (recommended)

The theme uses named ANSI colors that automatically adapt to your color scheme. Simply change your iTerm/terminal color preset, and the theme updates instantly - perfect for automatic light/dark mode switching!

### Customizing colors directly

Edit the color variables at the top of `kev.zsh-theme`:

```bash
# Use named colors (adapt to terminal color scheme)
COLOR_USER_BG=blue
COLOR_USER_FG=black

# Or use specific 256-color codes (fixed colors)
COLOR_USER_BG=33
COLOR_USER_FG=232
```

Available named colors: `black`, `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, `white`

## 🔍 Example Prompts

```
kevin@macbook ~/projects/myapp jj:kmr green ●
```
- User: kevin
- Host: macbook
- Directory: ~/projects/myapp
- JJ change: kmr (short change ID)
- Status: clean (green background), has uncommitted changes (●)

```
~/projects/myapp jj:abc main ? ✖
```
- Default user on localhost (username/hostname hidden)
- JJ change: abc
- Bookmark: main
- Status: no description (?), has conflict (✖)

## 🛠️ Development

This theme was created with [Claude Code](https://claude.com/claude-code) and uses:
- [Jujutsu (jj)](https://github.com/martinvonz/jj) for version control
- Git as the backing store for jj
- oh-my-zsh prompt framework

### Contributing

Contributions welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests
- Share your color schemes

## 📝 License

MIT License - feel free to use and modify as you wish!

## 🙏 Acknowledgments

- Inspired by the [agnoster](https://github.com/agnoster/agnoster-zsh-theme) theme
- Built for the [Jujutsu](https://github.com/martinvonz/jj) version control community
- Uses [Powerline](https://github.com/powerline/fonts) symbols for visual polish
