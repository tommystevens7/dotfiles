# dotfiles

Config files for tmux and WezTerm.

## Contents

| File | Lives at |
|------|----------|
| `tmux/.tmux.conf` | `~/.tmux.conf` (WSL/Linux) |
| `wezterm/wezterm.lua` | `%USERPROFILE%\.config\wezterm\wezterm.lua` (Windows) |

## Setup on a new machine

### 1. Clone

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
```

### 2. Linux / tmux

```bash
cd ~/dotfiles
./setup.sh
```

This symlinks `~/.tmux.conf` to the repo. Reload tmux if it's already running:

```bash
tmux source ~/.tmux.conf
```

### 3. Windows / WezTerm

WezTerm is a Windows app, so its config needs to live on the Windows filesystem.
The repo lives in WSL, but Windows can read WSL files via the `\\wsl$` network path.

Open **PowerShell as Administrator** and run:

```powershell
# Remove the existing file (back it up first if needed)
Remove-Item "$env:USERPROFILE\.config\wezterm\wezterm.lua"

# Create a symlink pointing at the WSL copy
# Replace 'Ubuntu' with your distro name if different (run 'wsl -l' to check)
New-Item -ItemType SymbolicLink `
  -Path "$env:USERPROFILE\.config\wezterm\wezterm.lua" `
  -Target "\\wsl$\Ubuntu\home\tommy\dotfiles\wezterm\wezterm.lua"
```

After that, editing `wezterm/wezterm.lua` in the repo will be picked up by WezTerm immediately (it hot-reloads).

## Day-to-day

Edit files directly inside `~/dotfiles/` — the symlinks mean changes take effect instantly.
Then commit and push as normal to keep the repo up to date.
