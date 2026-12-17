-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually specify your configuration options
config.enable_scroll_bar = false
config.enable_tab_bar = false
config.enable_wayland = true
--config.front_end = "WebGpu"
--webgpu_force_fallback_adapter = true
config.window_background_opacity = 0.75

-- Fonts
config.font = wezterm.font_with_fallback({
  -- /usr/share/fonts/TTF/DejaVuSansMono.ttf, FontConfigMatch("monospace")
  {family="DejaVu Sans Mono", weight="Book"},

  -- /usr/share/fonts/noto-emoji/NotoColorEmoji.ttf, FontConfig
  -- Assumed to have Emoji Presentation
  -- Pixel sizes: [128]
  "Noto Color Emoji",

  -- /usr/share/fonts/NerdFonts/ttf/symbols/SymbolsNerdFontMono-Regular.ttf, FontConfig
  "Symbols Nerd Font Mono",

})

-- and finally, return the configuration to wezterm
return config
