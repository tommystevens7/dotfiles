# dotfiles

Config files for tmux and WezTerm.

## Contents

| File | Lives at |
|------|----------|
| `tmux/.tmux.conf` | `~/.tmux.conf` (WSL/Linux) |
| `wezterm/wezterm.lua` | `%USERPROFILE%\.config\wezterm\wezterm.lua` (Windows) |

---

## Fresh machine setup

### Step 1 — Install WSL + Ubuntu (Windows, if not already done)

Open PowerShell as Administrator:

```powershell
wsl --install
```

This installs WSL 2 and Ubuntu by default. Reboot if prompted. Then open Ubuntu and create your Linux user.

### Step 2 — Install WezTerm (Windows)

Download and run the installer from https://wezfurlong.org/wezterm/installation.html
or via winget:

```powershell
winget install wezterm
```

### Step 3 — Install JetBrains Mono font (Windows)

The WezTerm config uses JetBrains Mono. Install it via winget:

```powershell
winget install JetBrains.JetBrainsMono
```

Or download manually from https://www.jetbrains.com/lp/mono/ — unzip and install all `.ttf` files.
After installing, restart WezTerm so it picks up the new font.

### Step 4 — Install tmux (WSL/Linux)

```bash
sudo apt update && sudo apt install tmux -y
```

### Step 5 — Clone this repo (WSL/Linux)

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
```

### Step 6 — Run the setup script (WSL/Linux)

```bash
cd ~/dotfiles
./setup.sh
```

This symlinks `~/.tmux.conf` into the repo. Changes to the file in the repo take effect immediately.

Reload tmux if it's already running:

```bash
tmux source ~/.tmux.conf
```

### Step 7 — Link WezTerm config (Windows)

WezTerm is a Windows app, so its config must live on the Windows filesystem. You can symlink it to the WSL copy so edits in the repo are reflected instantly.

Open **PowerShell as Administrator**:

```powershell
# Create the wezterm config directory if it doesn't exist
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.config\wezterm"

# Remove any existing config file
Remove-Item "$env:USERPROFILE\.config\wezterm\wezterm.lua" -ErrorAction SilentlyContinue

# Symlink to the WSL copy (replace 'Ubuntu' with your distro name if different — run 'wsl -l' to check)
New-Item -ItemType SymbolicLink `
  -Path "$env:USERPROFILE\.config\wezterm\wezterm.lua" `
  -Target "\\wsl$\Ubuntu\home\tommy\dotfiles\wezterm\wezterm.lua"
```

WezTerm hot-reloads on save, so changes take effect immediately.

---

## Day-to-day

Edit files directly inside `~/dotfiles/` — symlinks mean changes take effect instantly.
Commit and push to keep the repo in sync across machines.

---

## Notes

- The WezTerm config targets WSL Ubuntu specifically (`default_prog = { 'wsl.exe', '-d', 'Ubuntu' }`). If your distro is named differently on another machine, update that line.
- The tmux config has no plugins — no plugin manager needed.
- Dracula color scheme in WezTerm is built-in — no separate install required.
