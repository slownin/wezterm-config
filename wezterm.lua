--- WezTermの設定

local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- 共通設定
require("shared").apply_to_config(config)

-- 環境別設定
local target = wezterm.target_triple
if target:find("darwin") then
  require("macos").apply_to_config(config)
elseif target:find("windows") then
  require("windows").apply_to_config(config)
end

-- ローカルファイル読み込み
local ok, local_config = pcall(require, 'local')
if ok and type(local_config) == 'table' then
  for k, v in pairs(local_config) do
    config[k] = v
  end
elseif ok and type(local_config) == 'function' then
  local_config(config)
end

return config
