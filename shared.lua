--- 共通設定

local wezterm = require("wezterm")
local module = {}

function module.apply_to_config(config)
  -- ----------------------------------------------------------------------------
  -- ウィンドウ
  -- ----------------------------------------------------------------------------

  -- ウィンドウの装飾
  -- INTEGRATED_BUTTONS: タイトルバー無効、ボタンは表示
  -- RESIZE: タイトルバー無効、サイズ変更は可能
  config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"

  -- 透過
  -- config.window_background_opacity = 0.88

  -- 裏側の暈し
  -- config.macos_window_background_blur = 10

  -- ----------------------------------------------------------------------------
  -- タブ
  -- ----------------------------------------------------------------------------

  -- タブバーの見た目
  --   true: OS標準的、可変幅フォント
  --   false: レトロ、等幅フォント
  config.use_fancy_tab_bar = false

  -- タブが一つならタブバー非表示
  -- config.hide_tab_bar_if_only_one_tab = true

  -- 新規タブボタン表示
  config.show_new_tab_button_in_tab_bar = false

  -- ----------------------------------------------------------------------------
  -- フォント
  -- ----------------------------------------------------------------------------

  -- フォント
  config.font = wezterm.font_with_fallback({
    { family = "SauceCodePro Nerd Font", weight = "Regular" },
    { family = "JetBrains Mono", weight = "Regular" },
    { family = "BIZ UDGothic", weight = "Regular" },
  })

  -- フォントサイズ
  config.font_size = 18

  -- ----------------------------------------------------------------------------
  -- 雑多
  -- ----------------------------------------------------------------------------

  -- 色
  config.color_scheme = 'Kanagawa (Gogh)'

  -- 設定自動再読み込み
  config.automatically_reload_config = true

  -- IMEを使うか
  config.use_ime = true
end

return module
