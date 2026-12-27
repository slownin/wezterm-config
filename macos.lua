--- macos設定

local wezterm = require("wezterm")
local module = {}

function module.apply_to_config(config)
  -- フォントサイズ
  config.font_size = 18

  -- フォント
  config.font = wezterm.font_with_fallback({
    { family = "SauceCodePro Nerd Font", weight = "Regular" },
    { family = "Hiragino Sans", weight = "Regular", scale = 1.0 }
  })

  -- キー割り当て
  local keys = {}

  -- macでバックスラッシュが入力できない問題の対策
  table.insert(keys, { key = '¥', mods = 'OPT', action = wezterm.action.SendKey { key = '\\', mods = 'NONE' }})

  config.keys = keys
end

return module
