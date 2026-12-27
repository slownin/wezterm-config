--- Windows設定

local wezterm = require("wezterm")
local module = {}

-- タブの題を簡易に変換
-- 例1 C:\WINDOWS\system32\cmd.exe - nvim -> nvim
-- 例2 C:\WINDOWS\system32\cmd.exe -> cmd.exe
-- @param tab_title string WezTermから取得した元のタブタイトル
-- @return string 簡易に変換したタブの題
local function simplify_tab_title(tab_title)
  if tab_title:find(" - ") then
    tab_title = tab_title:gsub("^.* %- ", "")
  end

  tab_title = tab_title:gsub("(.*[/\\])(.*)", "%2")

  return tab_title
end

function module.apply_to_config(config)
  -- フォント
  config.font = wezterm.font_with_fallback({
    { family = "JetBrains Mono", weight = "Regular" },
    { family = "BIZ UDGothic", weight = "Regular" },
    { family = "Segoe UI Emoji", weight = "Regular" },
  })

  -- タブのテキストを簡易に
  wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local title = simplify_tab_title(tab.active_pane.title)

    local index = tab.tab_index + 1

    local display_title = string.format(" %d: %s ", index, title)

    return {
      { Text = display_title },
    }
  end)
end

return module
