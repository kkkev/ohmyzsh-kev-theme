# Kev Theme - Status Markers Reference

## Emoji Indicators

### Jujutsu (jj) Status
- `✓` - Has uncommitted changes (not empty)
- `❓` - No description set
- `❌` - Has conflicts
- `⬆️` - Has children commits
- `⬆️n` - Ahead of remote by n commits
- `⬇️n` - Behind remote by n commits
- `⇵n/m` - Diverged: ahead by n, behind by m

### Git Status
- `✓` - Has uncommitted changes (staged or unstaged)
- `❓` - Untracked files present
- `⬆️n` - Ahead of remote by n commits
- `⬇️n` - Behind remote by n commits
- `⇵n/m` - Diverged: ahead by n, behind by m
- `±n` - Has n stashed changes

## Display Format

### Jujutsu
```
parent_id [bookmarks]  current_id [bookmarks] [indicators]
```

Example:
```
kmrnpv7w  nrwvyx main ✓❓
```

### Git
```
git:branch [indicators]
```

Example:
```
git:main ✓⬆️2±1
```

## Colors

- **Green** - Clean working directory (no changes)
- **Yellow** - Dirty working directory (has changes)
- **Red** - Conflicts present (jj only)

## Additional Features

- Bold prefix on commit IDs shows the unique portion (like jj does)
- Hostname only shown in SSH sessions
- Username only shown when different from `$DEFAULT_USER`
- Powerline arrows between segments
- UTF-8 separator lines (using Perl for compatibility)

## Plugins Installed

### Local & Remote
- `git` - Git aliases and completion
- `kubectl` - Kubernetes kubectl aliases and completion
- `ssh-agent` - Auto-start ssh-agent
- `docker` - Docker aliases and completion
- `docker-compose` - Docker Compose completion

### Local Only
- `gradle` - Gradle completion
- `vscode` - VS Code integration
- `npm` - NPM completion
- `node` - Node.js completion
