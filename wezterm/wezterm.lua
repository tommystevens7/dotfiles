local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- ── Shell ──────────────────────────────────────────────────────────────────
config.default_prog = { 'wsl.exe', '-d', 'Ubuntu' }

-- ── Font ───────────────────────────────────────────────────────────────────
config.font = wezterm.font('JetBrains Mono', { weight = 'Regular' })
config.font_size = 11.5
config.harfbuzz_features = { 'calt=1', 'clig=1', 'liga=1' }

-- ── Theme: Dracula ─────────────────────────────────────────────────────────
-- Dark charcoal bg with muted purple/pink accents; classic and widely tested.
config.color_scheme = 'Dracula (Official)'
config.colors = {
  selection_fg = 'none',
  selection_bg = '#44475a',
}

-- ── Background ─────────────────────────────────────────────────────────────
config.window_background_opacity = 0.91

-- ── Window chrome ──────────────────────────────────────────────────────────
config.window_decorations = 'TITLE | RESIZE'
config.window_padding = { left = 14, right = 14, top = 10, bottom = 6 }

-- ── Tab bar ────────────────────────────────────────────────────────────────
config.enable_tab_bar           = true
config.tab_bar_at_bottom        = true
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar        = false

-- ── Cursor ─────────────────────────────────────────────────────────────────
config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate    = 500

-- ── Scrollback ─────────────────────────────────────────────────────────────
config.scrollback_lines = 10000

-- ── Status bar ─────────────────────────────────────────────────────────────
wezterm.on('update-right-status', function(window, _)
  window:set_right_status(wezterm.format({
    { Text = wezterm.strftime(' %H:%M  ') },
  }))
end)

return config
