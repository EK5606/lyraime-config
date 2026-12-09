-- SPDX-FileCopyrightText: 2015 - 2024 Rime community
--
-- SPDX-License-Identifier: GPL-3.0-or-later

-- gnomon 主题
-- 亮色模式：Gnomon Dawn 暗色模式：Gnomon Dusk
-- 26 键 QWERTY 布局，覆盖 Lua 主题系统全部可配置项

local dawn = {
  bg           = "#f0f0f0", -- 主背景
  button       = "#ffffff", -- 按键
  well         = "#e2e2e2", -- 按键按下，凹槽
  well_pressed = "#9e9e9e", -- 凹槽按下
  ink          = "#242424", -- 主墨
  ink_muted    = "#666666", -- 次墨
  ink_faint    = "#aaaaaa", -- 装饰墨
  accent       = "#028afa", -- 强调
  shadow       = "#dce0e8"  -- 阴影
}

local dusk = {
  bg = "#e4e3e1",
  fg = "#181a1c",
}

local latte = {
  rosewater = "#dc8a78",
  flamingo = "#dd7878",
  pink = "#ea76cb",
  mauve = "#8839ef",
  red = "#d20f39",
  maroon = "#e64553",
  peach = "#fe640b",
  yellow = "#df8e1d",
  green = "#40a02b",
  teal = "#179299",
  sky = "#04a5e5",
  sapphire = "#209fb5",
  blue = "#1e66f5",
  lavender = "#7287fd",
  text = "#4c4f69",
  subtext1 = "#5c5f77",
  subtext0 = "#6c6f85",
  overlay2 = "#7c7f93",
  overlay1 = "#8c8fa1",
  overlay0 = "#9ca0b0",
  surface2 = "#acb0be",
  surface1 = "#bcc0cc",
  surface0 = "#ccd0da",
  base = "#eff1f5",
  mantle = "#e6e9ef",
  crust = "#dce0e8"
}

local mocha = {
  rosewater = "#f5e0dc",
  flamingo = "#f2cdcd",
  pink = "#f5c2e7",
  mauve = "#cba6f7",
  red = "#f38ba8",
  maroon = "#eba0ac",
  peach = "#fab387",
  yellow = "#f9e2af",
  green = "#a6e3a1",
  teal = "#94e2d5",
  sky = "#89dceb",
  sapphire = "#74c7ec",
  blue = "#89b4fa",
  lavender = "#b4befe",
  text = "#cdd6f4",
  subtext1 = "#bac2de",
  subtext0 = "#a6adc8",
  overlay2 = "#9399b2",
  overlay1 = "#7f849c",
  overlay0 = "#6c7086",
  surface2 = "#585b70",
  surface1 = "#45475a",
  surface0 = "#313244",
  base = "#1e1e2e",
  mantle = "#181825",
  crust = "#11111b"
}

-- 26 键 QWERTY 布局（共享，中文/英文模式复用）
local qwerty_rows = {
  -- 第 1 行：q w e r t  y u i o p
  row {
    keys = {
      key { click = "q", long_click = "1" },
      key { click = "w", long_click = "2" },
      key { click = "e", long_click = "3" },
      key { click = "r", long_click = "4" },
      key { click = "t", long_click = "5" },
      key { click = "y", long_click = "6" },
      key { click = "u", long_click = "7" },
      key { click = "i", long_click = "8" },
      key { click = "o", long_click = "9" },
      key { click = "p", long_click = "0" }
    }
  },
  -- 第 2 行：a s d f g  h j k l
  row {
    keys = {
      key { width = 0.05, click = "", spacer = true },
      key { click = "a", long_click = "@" },
      key { click = "s", long_click = "#" },
      key { click = "d", long_click = "$" },
      key { click = "f", long_click = "%" },
      key { click = "g", long_click = "!" },
      key { click = "h", long_click = "&" },
      key { click = "j", long_click = "*" },
      key { click = "k", long_click = "_" },
      key { click = "l", long_click = "=" },
      key { width = 0.05, click = "", spacer = true }
    }
  },
  -- 第 3 行：⇧ z x c v b  n m ⌫
  row {
    keys = {
      key { click = "Shift_L", width = 0.15 },
      key { click = "z", long_click = "`" },
      key { click = "x", long_click = "Cut" },
      key { click = "c", long_click = "Copy" },
      key { click = "v", long_click = "Paste" },
      key { click = "b", long_click = ";" },
      key { click = "n", long_click = ":" },
      key { click = "m", long_click = "?" },
      key { click = "BackSpace", width = 0.15 }
    }
  },
  -- 第 4 行：符 中/En ␣ ␣ ␣  ↩
  row {
    keys = {
      key { click = "Keyboard_symbols", long_click = "Keyboard_number", width = 0.12 },
      key { click = "Mode_switch", long_click = "Menu", width = 0.12 },
      key { click = ",", long_click = "<" },
      key {
        click = "space",
        width = 0.32,
        long_click = "liquid_keyboard_switch",
        swipe_left = "Left",
        swipe_right = "Right",
        swipe_up = "Up",
        swipe_down = "Down"
      },
      key { click = ".", long_click = ">" },
      key { click = "/", long_click = "?" },
      key { click = "Return", long_click = "Return", width = 0.15 }
    }
  }
}

local qinyuan_rows = {
  -- 第 1 行：WX LR0 TSh
  row {
    keys = {
      key { width = 0.15, spacer = true },
      key { click = "7", long_click = "1" },
      key { click = "8", long_click = "2" },
      key { click = "9", long_click = "3" },
      key { click = "q", long_click = "1" },
    }
  },
  -- 第 2 行：DJ MYCh HNZh
  row {
    keys = {
      key { width = 0.15, spacer = true },
      key { click = "4", long_click = "1" },
      key { click = "5", long_click = "2" },
      key { click = "6", long_click = "3" },
      key { click = "q", long_click = "1" },
    }
  },
  -- 第 3 行：BP FGQS CKZ
  row {
    keys = {
      key { width = 0.15, spacer = true },
      key { click = "1", long_click = "1" },
      key { click = "2", long_click = "2" },
      key { click = "3", long_click = "3" },
      key { click = "q", long_click = "1" },
    }
  },
}

local dovepelia_rows = {
  -- 第 1 行：BP FGQS CKZ
  row {
    keys = {
      key { click = "q", long_click = "1" },
      key { click = "w", long_click = "2" },
      key { click = "e", long_click = "3" },
    }
  },
  -- 第 2 行：DJ MYCh HNZh
  row {
    keys = {
      key { click = "q", long_click = "1" },
      key { click = "w", long_click = "2" },
      key { click = "e", long_click = "3" },
    }
  },
  -- 第 3 行：WX LR0 TSh
  row {
    keys = {
      key { click = "q", long_click = "1" },
      key { click = "w", long_click = "2" },
      key { click = "e", long_click = "3" },
    }
  },
}

-- 基础键盘定义（中文模式）
local base_keyboard = {
  name = "Gnomon",
  author = "LyraIME",
  ascii_mode = false,
  lock = true,
  rows = qwerty_rows
}

return theme {
  -- ========================================================================
  -- 元数据
  -- ========================================================================
  name = "Gnomon",
  version = "0.1",
  author = "me",

  -- ========================================================================
  -- 全局样式 (GeneralStyle)
  -- 每个属性后注释说明其类型和用途，可注释掉使用默认值
  -- ========================================================================
  style = style {
    -- ── 字体（统一定义在 fonts 子表中）──
    fonts = {
      font_list = { "symbol.ttf", "label.ttf", "latin.ttf", "comment.ttf", "han.ttf", "hanb.ttf" },
      key_size = 22,
      key_long_size = 14,
      label_size = 22,
      symbol_size = 10,
      hint_size = 12,
      candidate_size = 16,
      candidate_label_size = 14,
      comment_size = 8,
      popup_size = 0,
      clipboard_category_size = 13,
      clipboard_size = 14,
      sidebar_size = -1
    },

    -- 键盘
    keyboard_height = 240,      -- [int] 竖屏键盘高度 (px)
    keyboard_height_land = 200, -- [int] 横屏键盘高度 (px)
    horizontal_gap = 4,         -- [int] 键水平间距 (px)
    vertical_gap = 4,           -- [int] 键盘行距 (px)
    round_corner = 8,           -- [float] 按键圆角半径
    shadow_radius = 0.0,        -- [float] 按键阴影半径
    key_border = 0,             -- [int] 按键边框宽度

    -- 键盘边距（竖屏）
    keyboard_padding = 0,        -- [int] 左右与屏幕的距离
    keyboard_padding_bottom = 0, -- [int] 底部距离（避免触发全面屏手势）
    keyboard_padding_top = 0,    -- [int] 顶部距离

    -- 键盘边距（横屏）
    keyboard_padding_land = 40,       -- [int] 横屏左右距离
    keyboard_padding_land_bottom = 0, -- [int] 横屏底部距离

    -- 按键文本偏移（微调定位）
    key_text_offset_x = 0,   -- [float] X 偏移
    key_text_offset_y = 0,   -- [float] Y 偏移
    key_symbol_offset_x = 0, -- [float] 符号 X 偏移
    key_symbol_offset_y = 0, -- [float] 符号 Y 偏移
    key_hint_offset_x = 0,   -- [float] 提示 X 偏移
    key_hint_offset_y = 0,   -- [float] 提示 Y 偏移
    key_press_offset_x = 0,  -- [float] 按下时 X 偏移
    key_press_offset_y = 0,  -- [float] 按下时 Y 偏移

    -- 候选栏
    candidate_view_height = 28,         -- [int] 候选区高度
    candidate_padding = 4,              -- [int] 候选项内边距
    candidate_spacing = 0.0,            -- [float] 候选间距
    candidate_text_vertical_bias = 1.0, -- [float] 候选文本垂直偏移
    candidate_border = 0,               -- [int] 候选边框
    candidate_border_round = 4,         -- [float] 候选边框圆角
    candidate_corner_radius = 6,        -- [float] 候选项圆角半径

    -- 编码注释
    comment_height = 12,          -- [int] 编码提示区高度
    comment_vertical_bias = 0.0,  -- [float] 注释垂直偏移 (overlay 模式)
    comment_position = "OVERLAY", -- [CommentPosition] 位置: RIGHT | TOP | OVERLAY
    candidate_label = false,      -- [bool] 候選序號顯示

    -- 悬浮提示
    popup_bottom_margin = 0, -- [int] 底部边距
    popup_width = 0,         -- [int] 宽度
    popup_height = 0,        -- [int] 高度
    popup_key_height = 0,    -- [int] 键高度

    -- 剪贴板
    -- 字体/字号在 fonts 子表中

    -- 回车键文本
    enter_label_mode = 0, -- [int] ActionLabel 模式: 0=不使用 1=仅action 2=优先 3=fallback
    enter_labels = {      -- [EnterLabel] 回车键文本
      go = "前往",
      done = "完成",
      next = "下个",
      pre = "上个",
      search = "搜索",
      send = "发送",
      default = "Enter"
    },

    -- 侧栏
    sidebar_round_corner = -1, -- [float] 侧栏圆角 (-1 = 跟随 round_corner)

    -- 其他
    auto_caps = false,                       -- [bool] 自动句首大写
    background_folder = "backgrounds",       -- [string] 背景图存放子目录
    reset_ascii_mode_on_focus_change = false -- [bool] 焦点变更时重置 ascii 模式

    -- 字体变体
  },

  -- ========================================================================
  -- 预编辑区 (Preedit)
  -- ========================================================================
  preedit = preedit {
    horizontal_padding = 8, -- [int] 横向内边距
    top_end_radius = 4,     -- [float] 上端圆角
    alpha = 0.8,            -- [float] 透明度 (0.0～1.0)
    foreground = {          -- [Foreground] 前景样式
      font_size = 16        -- [float] 字号
    }
  },

  -- ========================================================================
  -- 悬浮同步输入框 (Sync Input)
  -- ========================================================================
  sync_input = sync_input {
    font_size = 16,         -- [float] 字号（未设置时沿用 preedit）
    alpha = 0.8,            -- [float] 背景透明度 (0.0～1.0)
    corner_radius = 8,      -- [float] 圆角 dp
    horizontal_padding = 8, -- [int] 左右内边距 dp
    vertical_padding = 6,   -- [int] 上下内边距 dp
    -- max_height 已废弃：同步输入框固定为单行，超出部分横向滚动
    -- button = btn {          -- [ToolBar.Button] 右侧按键，可配置任意键盘动作
    --   action = "Return",    -- 点击动作，未配置时默认 Return
    --   long_press_action = "Hide",
    --   size = { 40, -1 },    -- 宽度 dp；高度始终跟随单行输入框
    --   foreground = fg {
    --     style = "ic@keyboard_return",
    --     normal = "text_color",
    --     highlight = "hilited_text_color",
    --     font_size = 20,
    --     padding = 6,
    --   },
    --   background = bg {
    --     normal = "",
    --     highlight = "hilited_key_back_color",
    --     corner_radius = 8,
    --     horizontal_inset = 4,
    --     vertical_inset = 4,
    --   },
    -- },
  },

  -- ========================================================================
  -- 候选窗口 / 悬浮窗 (Window)
  -- ========================================================================
  window = window {
    insets = { vertical = 4, horizontal = 4 }, -- [Padding] 窗口内边距
    item_padding = { horizontal = 4 },         -- [Padding] 候选项内边距
    min_width = 0,                             -- [int] 最小宽度
    corner_radius = 8,                         -- [float] 窗口圆角
    border = 0,                                -- [int] 边框宽度
    shadow = 0.0,                              -- [float] 阴影半径
    alpha = 1.0,                               -- [float] 透明度 (0.0～1.0)
    foreground = {                             -- [Foreground] 前景样式
      label_font_size = 20,                    -- [float] 序号字号
      text_font_size = 20,                     -- [float] 文本字号
      comment_font_size = 16                   -- [float] 注释字号
    }
  },

  -- ========================================================================
  -- 工具栏 (ToolBar)
  -- ========================================================================
  tool_bar = toolbar {
    back_style = "ic@arrow-left", -- [string] 返回按钮图标
    -- primary_button = btn {

    -- }, -- 可自定义主按钮
    buttons = {
      -- 第 1 个按钮固定显示在最右（非工具栏状态也可见）
      btn {
        action = "Hide",
        size = { 40, -1 },
        foreground = fg {
          style = "ic@keyboard_close",
          normal = "candidate_text_color",
          highlight = "hilited_candidate_text_color",
          font_size = 20,
          padding = 6,
        },
        background = bg {
          normal = "",
          highlight = "hilited_candidate_button_color",
          corner_radius = 8,
          horizontal_inset = 4,
          vertical_inset = 4,
        },
      },
      btn {
        action = "Redo",
        long_press_action = "Undo",
        size = { 40, -1 },
        foreground = fg {
          style = "ic@redo",
          normal = "candidate_text_color",
          highlight = "hilited_candidate_text_color",
          font_size = 20,
          padding = 6,
        },
        background = bg {
          normal = "",
          highlight = "hilited_candidate_button_color",
          corner_radius = 8,
          horizontal_inset = 4,
          vertical_inset = 4,
        },
      },
      btn {
        action = "Undo",
        long_press_action = "Redo",
        size = { 40, -1 },
        foreground = fg {
          style = "ic@undo",
          normal = "candidate_text_color",
          highlight = "hilited_candidate_text_color",
          font_size = 20,
          padding = 6,
        },
        background = bg {
          normal = "",
          highlight = "hilited_candidate_button_color",
          corner_radius = 8,
          horizontal_inset = 4,
          vertical_inset = 4,
        },
      },
    }, -- 可添加更多按钮
  },

  -- ========================================================================
  -- 候选工具栏 (CandidatesTool)
  -- ========================================================================
  -- candidates_tool = { ... },             -- 可选，不配置时隐藏

  -- ========================================================================
  -- 液态键盘 (LiquidKeyboard)
  -- ========================================================================
  -- liquid_keyboard = liquid { ... },      -- 可选，不配置时使用默认值

  -- ========================================================================
  -- 回退颜色 (FallbackColors)
  -- 当配色方案中缺少某个颜色键时，按此表重定向到其他颜色键
  -- ========================================================================
  fallback_colors = fallback { candidate_text_color = "text_color" },

  -- ========================================================================
  -- 配色方案 (ColorScheme)
  -- ========================================================================
  preset_color_schemes = {
    -- 亮色模式（Gnomon Dawn）
    scheme("dawn", {
      -- 基础色
      text_color = dawn.ink,                -- 编码文字
      back_color = dawn.bg,                 -- 候选区背景
      border_color = dawn.bg,               -- 边框
      candidate_separator_color = dawn.ink, -- 候选分割线
      candidate_text_color = dawn.ink,      -- 候选文字
      comment_text_color = dawn.ink_muted,  -- 编码注释
      label_color = dawn.ink_muted,         -- 候选项序号

      -- 高亮色
      hilited_text_color = dawn.accent,            -- 标明的编码
      hilited_back_color = dawn.bg,                -- 标明的编码背景
      hilited_candidate_text_color = dawn.button,  -- 标明的候选文字
      hilited_candidate_back_color = dawn.accent,  -- 标明的候选背景
      hilited_comment_text_color = dawn.ink_muted, -- 标明的注释

      -- 按键色
      key_back_color = dawn.button,              -- 按键背景
      key_text_color = dawn.ink,                 -- 按键文字
      key_symbol_color = dawn.ink_faint,         -- 按键符号
      key_border_color = dawn.button,            -- 按键边框
      hilited_key_back_color = dawn.well,        -- 标明的按键背景
      hilited_key_text_color = dawn.ink,         -- 标明的按键文字
      hilited_key_symbol_color = dawn.ink_faint, -- 标明的按键符号

      -- 开关状态键
      off_key_back_color = dawn.well,                 -- 关闭状态背景
      off_key_text_color = dawn.ink_muted,            -- 关闭状态文字
      on_key_back_color = dawn.accent,                -- 打开状态背景
      on_key_text_color = dawn.button,                -- 打开状态文字
      hilited_off_key_back_color = dawn.well_pressed, -- 标明-关闭背景
      hilited_off_key_text_color = dawn.ink,          -- 标明-关闭文字
      hilited_on_key_back_color = dawn.accent,        -- 标明-打开背景
      hilited_on_key_text_color = dawn.ink,           -- 标明-打开文字

      -- 预览/阴影
      preview_back_color = dawn.button, -- 按键提示背景
      preview_text_color = dawn.ink,    -- 按键提示文字
      shadow_color = dawn.shadow,       -- 阴影

      -- 键盘/背景
      keyboard_back_color = dawn.bg, -- 键盘背景
      text_back_color = dawn.bg,     -- 编码区背景
      root_background = dawn.bg,     -- 全局背景

      -- 剪贴板
      long_text_back_color = dawn.button,     -- 长文本/剪贴板背景
      clipboard_checkbox_color = dawn.button, -- 剪贴板复选框

      -- 候选栏按钮
      hilited_candidate_button_color = dawn.accent,

      -- 侧栏
      sidebar_back_color = latte.mantle,
      sidebar_hilited_back_color = latte.surface0,
      sidebar_text_color = latte.text,
      sidebar_border_color = latte.crust,
      sidebar_spacing_color = latte.crust,

      -- 上下文
      light_scheme = "dawn", -- 亮色模式下标记自身
      dark_scheme = "dusk"   -- 暗色模式切换到 dusk
    }),

    -- 暗色模式（Gnomon Dusk）
    scheme("dusk", {
      -- 基础色
      text_color = latte.text,                 -- 编码文字
      back_color = latte.base,                 -- 候选区背景
      border_color = latte.crust,              -- 边框
      candidate_separator_color = latte.crust, -- 候选分割线
      candidate_text_color = latte.text,       -- 候选文字
      comment_text_color = latte.overlay0,     -- 编码注释
      label_color = latte.mauve,               -- 候选项序号

      -- 高亮色
      hilited_text_color = latte.blue,             -- 标明的编码
      hilited_back_color = latte.surface0,         -- 标明的编码背景
      hilited_candidate_text_color = latte.base,   -- 标明的候选文字
      hilited_candidate_back_color = latte.blue,   -- 标明的候选背景
      hilited_comment_text_color = latte.overlay0, -- 标明的注释

      -- 按键色
      key_back_color = latte.mantle,             -- 按键背景
      key_text_color = latte.text,               -- 按键文字
      key_symbol_color = latte.overlay0,         -- 按键符号
      key_border_color = latte.crust,            -- 按键边框
      hilited_key_back_color = latte.surface0,   -- 标明的按键背景
      hilited_key_text_color = latte.blue,       -- 标明的按键文字
      hilited_key_symbol_color = latte.overlay0, -- 标明的按键符号

      -- 开关状态键
      off_key_back_color = latte.surface0,         -- 关闭状态背景
      off_key_text_color = latte.text,             -- 关闭状态文字
      on_key_back_color = latte.blue,              -- 打开状态背景
      on_key_text_color = latte.base,              -- 打开状态文字
      hilited_off_key_back_color = latte.surface0, -- 标明-关闭背景
      hilited_off_key_text_color = latte.blue,     -- 标明-关闭文字
      hilited_on_key_back_color = latte.blue,      -- 标明-打开背景
      hilited_on_key_text_color = latte.base,      -- 标明-打开文字

      -- 预览/阴影
      preview_back_color = latte.surface0, -- 按键提示背景
      preview_text_color = latte.blue,     -- 按键提示文字
      shadow_color = latte.crust,          -- 阴影

      -- 键盘/背景
      keyboard_back_color = latte.base, -- 键盘背景
      text_back_color = latte.mantle,   -- 编码区背景
      root_background = latte.base,     -- 全局背景

      -- 剪贴板
      long_text_back_color = latte.mantle,    -- 长文本/剪贴板背景
      clipboard_checkbox_color = latte.mauve, -- 剪贴板复选框

      -- 候选栏按钮
      hilited_candidate_button_color = latte.overlay0,

      -- 侧栏
      sidebar_back_color = latte.mantle,
      sidebar_hilited_back_color = latte.surface0,
      sidebar_text_color = latte.text,
      sidebar_border_color = latte.crust,
      sidebar_spacing_color = latte.crust,

      -- 上下文
      dark_scheme = "dusk", -- 暗色模式切换到 mocha
      light_scheme = "dawn" -- 亮色模式下标记自身
    }),

    -- 亮色模式（Catppuccin Latte）
    scheme("latte", {
      -- 基础色
      text_color = latte.text,                 -- 编码文字
      back_color = latte.base,                 -- 候选区背景
      border_color = latte.crust,              -- 边框
      candidate_separator_color = latte.crust, -- 候选分割线
      candidate_text_color = latte.text,       -- 候选文字
      comment_text_color = latte.overlay0,     -- 编码注释
      label_color = latte.mauve,               -- 候选项序号

      -- 高亮色
      hilited_text_color = latte.blue,             -- 标明的编码
      hilited_back_color = latte.surface0,         -- 标明的编码背景
      hilited_candidate_text_color = latte.base,   -- 标明的候选文字
      hilited_candidate_back_color = latte.blue,   -- 标明的候选背景
      hilited_comment_text_color = latte.overlay0, -- 标明的注释

      -- 按键色
      key_back_color = latte.mantle,             -- 按键背景
      key_text_color = latte.text,               -- 按键文字
      key_symbol_color = latte.overlay0,         -- 按键符号
      key_border_color = latte.crust,            -- 按键边框
      hilited_key_back_color = latte.surface0,   -- 标明的按键背景
      hilited_key_text_color = latte.blue,       -- 标明的按键文字
      hilited_key_symbol_color = latte.overlay0, -- 标明的按键符号

      -- 开关状态键
      off_key_back_color = latte.surface0,         -- 关闭状态背景
      off_key_text_color = latte.text,             -- 关闭状态文字
      on_key_back_color = latte.blue,              -- 打开状态背景
      on_key_text_color = latte.base,              -- 打开状态文字
      hilited_off_key_back_color = latte.surface0, -- 标明-关闭背景
      hilited_off_key_text_color = latte.blue,     -- 标明-关闭文字
      hilited_on_key_back_color = latte.blue,      -- 标明-打开背景
      hilited_on_key_text_color = latte.base,      -- 标明-打开文字

      -- 预览/阴影
      preview_back_color = latte.surface0, -- 按键提示背景
      preview_text_color = latte.blue,     -- 按键提示文字
      shadow_color = latte.crust,          -- 阴影

      -- 键盘/背景
      keyboard_back_color = latte.base, -- 键盘背景
      text_back_color = latte.mantle,   -- 编码区背景
      root_background = latte.base,     -- 全局背景

      -- 剪贴板
      long_text_back_color = latte.mantle,    -- 长文本/剪贴板背景
      clipboard_checkbox_color = latte.mauve, -- 剪贴板复选框

      -- 候选栏按钮
      hilited_candidate_button_color = latte.overlay0,

      -- 侧栏
      sidebar_back_color = latte.mantle,
      sidebar_hilited_back_color = latte.surface0,
      sidebar_text_color = latte.text,
      sidebar_border_color = latte.crust,
      sidebar_spacing_color = latte.crust,

      -- 上下文
      light_scheme = "latte", -- 亮色模式下标记自身
      dark_scheme = "mocha"   -- 暗色模式切换到 mocha
    }),

    -- 暗色模式（Catppuccin Mocha）
    scheme("mocha", {
      text_color = mocha.text,
      back_color = mocha.base,
      border_color = mocha.crust,
      candidate_separator_color = mocha.crust,
      candidate_text_color = mocha.text,
      comment_text_color = mocha.overlay0,
      label_color = mocha.mauve,

      hilited_text_color = mocha.blue,
      hilited_back_color = mocha.surface0,
      hilited_candidate_text_color = mocha.base,
      hilited_candidate_back_color = mocha.blue,
      hilited_comment_text_color = mocha.overlay0,

      key_back_color = mocha.mantle,
      key_text_color = mocha.text,
      key_symbol_color = mocha.overlay0,
      key_border_color = mocha.crust,
      hilited_key_back_color = mocha.surface0,
      hilited_key_text_color = mocha.blue,
      hilited_key_symbol_color = mocha.overlay0,

      off_key_back_color = mocha.surface0,
      off_key_text_color = mocha.text,
      on_key_back_color = mocha.blue,
      on_key_text_color = mocha.base,
      hilited_off_key_back_color = mocha.surface0,
      hilited_off_key_text_color = mocha.blue,
      hilited_on_key_back_color = mocha.blue,
      hilited_on_key_text_color = mocha.base,

      preview_back_color = mocha.surface0,
      preview_text_color = mocha.blue,
      shadow_color = mocha.crust,

      keyboard_back_color = mocha.base,
      text_back_color = mocha.mantle,
      root_background = mocha.base,

      long_text_back_color = mocha.mantle,
      clipboard_checkbox_color = mocha.mauve,

      hilited_candidate_button_color = mocha.overlay0,

      sidebar_back_color = mocha.mantle,
      sidebar_hilited_back_color = mocha.surface0,
      sidebar_text_color = mocha.text,
      sidebar_border_color = mocha.crust,
      sidebar_spacing_color = mocha.crust,

      dark_scheme = "mocha",
      light_scheme = "latte"
    })
  },

  -- ========================================================================
  -- 预设按键 (PresetKey)
  -- 按键行为定义，键盘布局中通过 click 引用键名
  -- ========================================================================
  preset_keys = {
    -- 编辑键
    -- label 支持 LabelSpec 富文本：可写纯字符串，也可写分段样式表（color/align/bold/scale/valign）
    Shift_L = { label = { text = "⇧", scale = 0.9 }, send = "Shift_L", shift_lock = "ascii_long", functional = true },
    BackSpace = { label = { text = "⌫", color = "key_symbol_color" }, send = "BackSpace", repeatable = true, functional = true },
    Return = { label = "↩", send = "Return", functional = true },
    space = { label = "ic@keyboard_space", send = "space", repeatable = false, functional = true },
    Hide = { label = "∨", send = "BACK" },

    -- 键盘切换
    Keyboard_symbols = { label = "符", send = "Eisu_toggle", select = "symbols" },
    Keyboard_number = { label = "数", send = "Eisu_toggle", select = "number" },
    Keyboard_default = { label = "返", send = "Eisu_toggle", select = ".default" },

    -- 模式切换
    Mode_switch = { label = "中/En", toggle = "ascii_mode", send = "SWITCH_CHARSET", states = { "中文", "西文" } },
    Zenkaku_Hankaku = { toggle = "full_shape", send = "SWITCH_CHARSET", states = { "半角", "全角" } },

    -- 文本操作
    Left = { label = "←", send = "Left" },
    Right = { label = "→", send = "Right" },
    Up = { label = "↑", send = "Up" },
    Down = { label = "↓", send = "Down" },
    Home = { label = "⇱", send = "Home" },
    End = { label = "⇲", send = "End" },
    Cut = { label = "ic@content_copy", send = "Control+x" },
    Copy = { label = "ic@content_copy", send = "Control+c" },
    Paste = { label = "ic@content_paste", send = "Control+v" },
    select_all = { label = "全", send = "Control+a" },
    Undo = { label = "ic@undo", functional = false, send = "Control+z" },
    Redo = { label = "ic@redo", functional = false, send = "Control+Shift+z" },

    -- Rime 专用
    F4 = { label = "⚙", send = "F4" },
    Menu = { label = "☰", send = "MENU" },

    -- 液态键盘
    liquid_keyboard_switch = { label = "…", send = "FUNCTION", command = "liquid_keyboard", option = "更多" },
    liquid_keyboard_exit = { label = "返", send = "FUNCTION", command = "liquid_keyboard", option = "-1" }
  },

  -- ========================================================================
  -- 预设键盘布局 (TextKeyboard)
  -- 26 键 QWERTY 布局，含中文模式 (default) 与英文模式 (letter)
  -- 两组键盘复用同一套 rows 定义，仅 ascii_mode 等属性不同
  -- ========================================================================
  preset_keyboards = {
    default = keyboard(base_keyboard),

    -- 英文模式键盘（merge 基础定义 + 覆盖 ascii_mode/lock，等效 YAML __patch）
    --
    -- 更多 merge/insert 示例:
    --   添加一整行:       merge(base, { rows = insert(base.rows, 5, row { ... }) })
    --   插入一个按键:     merge(base, { rows = { [2] = { keys = insert(base.rows[2].keys, 3, key { ... }) } } })
    --   修改嵌套字段:     merge(base, { rows = { [3] = { keys = { [2] = { long_click = "x" } } } } })
    letter = keyboard(merge(base_keyboard, {
      name = "26键 (英文) · Catppuccin",
      ascii_mode = true,
      reset_ascii_mode = true,
      lock = false
    }))
  }
}
