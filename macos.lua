--- macos設定

local wezterm = require("wezterm")
local module = {}

function module.apply_to_config(config)
  -- キー割り当て
  local keys = {}

  -- macでバックスラッシュが入力できない問題の対策
  table.insert(keys, { key = '¥', mods = 'OPT', action = wezterm.action.SendKey { key = '\\', mods = 'NONE' }})

  config.keys = keys
end

return module
