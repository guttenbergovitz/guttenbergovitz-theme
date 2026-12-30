local M = {}

-- Function to get color palette based on variant
local function get_colors(variant)
    variant = variant or vim.g.guttenbergovitz_variant or "dark"

    if variant == "light" then
        -- >>> variant: light
        return {
    -- Base colors (light theme)
    bg = "#f5f3f0",
    bg_dark = "#eae8e5",
    bg_light = "#ffffff",
    fg = "#5a4a3a",
    fg_dark = "#7a6a5a",
    fg_light = "#3a2a1a",

    -- Core colors (adjusted for light theme)
    red = "#8b4c4a",
    green = "#6b8860",
    yellow = "#9c7d3e",
    blue = "#5e7ea5",
    orange = "#b8784c",
    purple = "#956d7e",
    cyan = "#6b958f",

    -- UI colors
    selection = "#e8e6e3",
    comment = "#a19f9e",
    cursor = "#5a4a3a",
    border = "#d8d6d3",
    type_hint = "#a4a2a0",

    -- Status colors
    error = "#cc6666",
    warn = "#de935f",
    info = "#5e7ea5",
    hint = "#6b958f",
    ok = "#6b8860",

    -- Diff colors
    diff_add = "#e8f0e8",
    diff_delete = "#f0e8e8",
    diff_change = "#f0f0e8",
    diff_text = "#e8e8d8",

    -- Git colors
    git_add = "#6b8860",
    git_change = "#9c7d3e",
    git_delete = "#8b4c4a",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#3a2a1a",
        red = "#8b4c4a",
        green = "#6b8860",
        yellow = "#9c7d3e",
        blue = "#5e7ea5",
        magenta = "#956d7e",
        cyan = "#6b958f",
        white = "#7a6a5a",
        bright_black = "#5a4a3a",
        bright_red = "#cc6666",
        bright_green = "#8ba168",
        bright_yellow = "#d6b986",
        bright_blue = "#81a2be",
        bright_magenta = "#b294bb",
        bright_cyan = "#8abeb7",
        bright_white = "#f5f3f0",
    },
        }
        -- <<< variant: light
    elseif variant == "royal" then
        -- >>> variant: royal
        return {
    -- Base colors (dark theme)
    bg = "#32243f",
    bg_dark = "#281c34",
    bg_light = "#3b2b4a",
    fg = "#e2d2bc",
    fg_dark = "#b4a2ad",
    fg_light = "#f0e0c8",

    -- Core colors
    red = "#c47f8a",
    green = "#9cb583",
    yellow = "#dcbe8c",
    blue = "#9aa2d0",
    orange = "#d29a72",
    purple = "#c79bcd",
    cyan = "#93b8b0",

    -- UI colors
    selection = "#473656",
    comment = "#6f6178",
    cursor = "#e2d2bc",
    border = "#473656",
    type_hint = "#4a3d56",

    -- Status colors
    error = "#d87b87",
    warn = "#e3a874",
    info = "#8fa8d8",
    hint = "#9cc8c0",
    ok = "#b9c98b",

    -- Diff colors
    diff_add = "#2f3d37",
    diff_delete = "#482c3c",
    diff_change = "#443a2e",
    diff_text = "#54462f",

    -- Git colors
    git_add = "#9cb583",
    git_change = "#dcbe8c",
    git_delete = "#c47f8a",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#281c34",
        red = "#c47f8a",
        green = "#9cb583",
        yellow = "#dcbe8c",
        blue = "#9aa2d0",
        magenta = "#c79bcd",
        cyan = "#93b8b0",
        white = "#e2d2bc",
        bright_black = "#b4a2ad",
        bright_red = "#c47f8a",
        bright_green = "#9cb583",
        bright_yellow = "#dcbe8c",
        bright_blue = "#9aa2d0",
        bright_magenta = "#c79bcd",
        bright_cyan = "#93b8b0",
        bright_white = "#f0e0c8",
    },
        }
        -- <<< variant: royal
    elseif variant == "como" then
        -- >>> variant: como
        return {
    -- Base colors (dark theme)
    bg = "#0e2e34",
    bg_dark = "#092226",
    bg_light = "#163c42",
    fg = "#d6c4a4",
    fg_dark = "#a9aca0",
    fg_light = "#e6d6b4",

    -- Core colors
    red = "#c27268",
    green = "#93ad7e",
    yellow = "#d4b575",
    blue = "#7fa3c4",
    orange = "#d39362",
    purple = "#b58cb3",
    cyan = "#82b7b0",

    -- UI colors
    selection = "#1b444b",
    comment = "#596c6f",
    cursor = "#d6c4a4",
    border = "#1b444b",
    type_hint = "#3b4f52",

    -- Status colors
    error = "#d47a72",
    warn = "#d9a56f",
    info = "#86a8c8",
    hint = "#91c2bb",
    ok = "#a8bd7e",

    -- Diff colors
    diff_add = "#263d36",
    diff_delete = "#402f31",
    diff_change = "#3e3a2b",
    diff_text = "#4e4930",

    -- Git colors
    git_add = "#93ad7e",
    git_change = "#d4b575",
    git_delete = "#c27268",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#092226",
        red = "#c27268",
        green = "#93ad7e",
        yellow = "#d4b575",
        blue = "#d39362",
        magenta = "#c27268",
        cyan = "#93ad7e",
        white = "#d6c4a4",
        bright_black = "#7c8c8b",
        bright_red = "#c27268",
        bright_green = "#93ad7e",
        bright_yellow = "#d4b575",
        bright_blue = "#d39362",
        bright_magenta = "#c27268",
        bright_cyan = "#93ad7e",
        bright_white = "#d6c4a4",
    },
        }
        -- <<< variant: como
    elseif variant == "monochrome" then
        -- >>> variant: monochrome
        return {
    -- Base colors
    bg = "#232326",
    bg_dark = "#1d1d20",
    bg_light = "#2a2a2d",
    fg = "#c3c3d0",
    fg_dark = "#9d9da8",
    fg_light = "#d2d2e3",

    -- Core colors
    red = "#7e7e93",
    green = "#9d9cae",
    yellow = "#b5b5ca",
    blue = "#8a8aa0",
    orange = "#a8a8c0",
    purple = "#908fa9",
    cyan = "#a3a2b6",

    -- UI colors
    selection = "#3a3a3f",
    comment = "#606067",
    cursor = "#c3c3d0",
    border = "#3a3a3f",
    type_hint = "#44444b",

    -- Status colors
    error = "#8685a7",
    warn = "#a5a4c3",
    info = "#9999b1",
    hint = "#bbbbd1",
    ok = "#b1b1cd",

    -- Diff colors
    diff_add = "#37363f",
    diff_delete = "#313137",
    diff_change = "#3a3a41",
    diff_text = "#494952",

    -- Git colors
    git_add = "#9d9cae",
    git_change = "#b5b5ca",
    git_delete = "#7e7e93",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#1d1d20",
        red = "#7e7e93",
        green = "#9d9cae",
        yellow = "#b5b5ca",
        blue = "#aaaac2",
        magenta = "#908fa9",
        cyan = "#a3a2b6",
        white = "#c3c3d0",
        bright_black = "#6e6e76",
        bright_red = "#8d8ca5",
        bright_green = "#adadc2",
        bright_yellow = "#cccce0",
        bright_blue = "#bbbbd3",
        bright_magenta = "#9c9bb7",
        bright_cyan = "#afafc4",
        bright_white = "#d2d2e3",
    },
        }
        -- <<< variant: monochrome
    elseif variant == "light-monochrome" then
        -- >>> variant: light-monochrome
        return {
    -- Base colors
    bg = "#f5f3f0",
    bg_dark = "#eae8e5",
    bg_light = "#ffffff",
    fg = "#534c41",
    fg_dark = "#746e63",
    fg_light = "#342d21",

    -- Core colors
    red = "#6b5f4c",
    green = "#877c6b",
    yellow = "#8f816d",
    blue = "#7d6f5b",
    orange = "#958772",
    purple = "#837560",
    cyan = "#968a7a",

    -- UI colors
    selection = "#e9e6e2",
    comment = "#a29e98",
    cursor = "#534c41",
    border = "#d9d6d2",
    type_hint = "#a7a49f",

    -- Status colors
    error = "#7f6b4d",
    warn = "#b7a588",
    info = "#867863",
    hint = "#968a78",
    ok = "#897b65",

    -- Diff colors
    diff_add = "#f0ede8",
    diff_delete = "#edeae4",
    diff_change = "#f2efea",
    diff_text = "#ebe6e0",

    -- Git colors
    git_add = "#877c6b",
    git_change = "#8f816d",
    git_delete = "#6b5f4c",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#342d21",
        red = "#6b5f4c",
        green = "#877c6b",
        yellow = "#8f816d",
        blue = "#7d6f5b",
        magenta = "#837560",
        cyan = "#968a7a",
        white = "#746e63",
        bright_black = "#534c41",
        bright_red = "#98866b",
        bright_green = "#9d907d",
        bright_yellow = "#bcab92",
        bright_blue = "#9c8d76",
        bright_magenta = "#94846b",
        bright_cyan = "#a99d8a",
        bright_white = "#f5f3f0",
    },
        }
        -- <<< variant: light-monochrome
    elseif variant == "royal-monochrome" then
        -- >>> variant: royal-monochrome
        return {
    -- Base colors
    bg = "#32243f",
    bg_dark = "#281c34",
    bg_light = "#3b2b4a",
    fg = "#d7d1de",
    fg_dark = "#aaa5b0",
    fg_light = "#e5deed",

    -- Core colors
    red = "#9b90a6",
    green = "#b3aabc",
    yellow = "#c6bcd1",
    blue = "#aa9fb7",
    orange = "#b1a5bd",
    purple = "#bbaec9",
    cyan = "#bcb3c7",

    -- UI colors
    selection = "#403d43",
    comment = "#6b676f",
    cursor = "#d7d1de",
    border = "#403d43",
    type_hint = "#4a4550",

    -- Status colors
    error = "#a494b4",
    warn = "#bfb0ce",
    info = "#ada2b9",
    hint = "#c3b9cd",
    ok = "#c8bbd6",

    -- Diff colors
    diff_add = "#3c3742",
    diff_delete = "#39343e",
    diff_change = "#3e3943",
    diff_text = "#4b4552",

    -- Git colors
    git_add = "#b3aabc",
    git_change = "#c6bcd1",
    git_delete = "#9b90a6",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#281c34",
        red = "#9b90a6",
        green = "#b3aabc",
        yellow = "#c6bcd1",
        blue = "#b1a5bd",
        magenta = "#bbaec9",
        cyan = "#bcb3c7",
        white = "#d7d1de",
        bright_black = "#97939c",
        bright_red = "#ab9fb8",
        bright_green = "#c3b9ce",
        bright_yellow = "#ddd3e7",
        bright_blue = "#cdc2da",
        bright_magenta = "#b8abc6",
        bright_cyan = "#c9bfd5",
        bright_white = "#e5deed",
    },
        }
        -- <<< variant: royal-monochrome
    elseif variant == "como-monochrome" then
        -- >>> variant: como-monochrome
        return {
    -- Base colors (dark theme)
    bg = "#0e2e34",
    bg_dark = "#092226",
    bg_light = "#163c42",
    fg = "#c9d6d8",
    fg_dark = "#9fa8aa",
    fg_light = "#d3e3e7",

    -- Core colors
    red = "#83979c",
    green = "#a0b0b4",
    yellow = "#aec3c8",
    blue = "#90a7ac",
    orange = "#96aeb2",
    purple = "#9cb8bd",
    cyan = "#a6babe",

    -- UI colors
    selection = "#3b3f40",
    comment = "#63696b",
    cursor = "#c9d6d8",
    border = "#3b3f40",
    type_hint = "#40484a",

    -- Status colors
    error = "#80a0a6",
    warn = "#9cbbc2",
    info = "#94aaaf",
    hint = "#adc0c4",
    ok = "#a8c5cb",

    -- Diff colors
    diff_add = "#323b3c",
    diff_delete = "#303839",
    diff_change = "#353c3e",
    diff_text = "#3f494b",

    -- Git colors
    git_add = "#a0b0b4",
    git_change = "#aec3c8",
    git_delete = "#83979c",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#092226",
        red = "#83979c",
        green = "#a0b0b4",
        yellow = "#aec3c8",
        blue = "#96aeb2",
        magenta = "#9cb8bd",
        cyan = "#a6babe",
        white = "#c9d6d8",
        bright_black = "#8f9698",
        bright_red = "#90a8ad",
        bright_green = "#acc0c5",
        bright_yellow = "#c4dbdf",
        bright_blue = "#b1cad0",
        bright_magenta = "#99b5ba",
        bright_cyan = "#b0c7cb",
        bright_white = "#d3e3e7",
    },
        }
        -- <<< variant: como-monochrome
    else

    -- >>> variant: dark
    return {
    -- Base colors (dark theme)
    bg = "#232326",
    bg_dark = "#1d1d20",
    bg_light = "#2a2a2d",
    fg = "#d4be98",
    fg_dark = "#a69a88",
    fg_light = "#e0d2a6",

    -- Core colors
    red = "#a96b69",
    green = "#89a87d",
    yellow = "#d6b986",
    blue = "#7a9ec2",
    orange = "#d79969",
    purple = "#b194a3",
    cyan = "#89b4ac",

    -- UI colors
    selection = "#3a3a3d",
    comment = "#5e5e62",
    cursor = "#d4be98",
    border = "#3a3a3d",
    type_hint = "#44444b",

    -- Status colors
    error = "#cc6666",
    warn = "#de935f",
    info = "#81a2be",
    hint = "#9cc5c0",
    ok = "#b5bd68",

    -- Diff colors
    diff_add = "#2d3c2d",
    diff_delete = "#3c2d2d",
    diff_change = "#3c3c2d",
    diff_text = "#4c4c2d",

    -- Git colors
    git_add = "#89a87d",
    git_change = "#d6b986",
    git_delete = "#a96b69",

    -- Terminal colors (16 ANSI colors)
    terminal = {
        black = "#1d1d20",
        red = "#a96b69",
        green = "#89a87d",
        yellow = "#d6b986",
        blue = "#7a9ec2",
        magenta = "#b194a3",
        cyan = "#89b4ac",
        white = "#d4be98",
        bright_black = "#a69a88",
        bright_red = "#a96b69",
        bright_green = "#89a87d",
        bright_yellow = "#d6b986",
        bright_blue = "#7a9ec2",
        bright_magenta = "#b194a3",
        bright_cyan = "#89b4ac",
        bright_white = "#e0d2a6",
    },
    }
    -- <<< variant: dark
    end
end

-- Function to get highlight groups based on colors
local function get_groups(colors)
    -- Check if italics should be enabled (default is false)
    local use_italics = vim.g.guttenbergovitz_italics == true

    return {
    -- Editor
    Normal = { fg = colors.fg, bg = colors.bg },
    NormalFloat = { fg = colors.fg, bg = colors.bg_dark },
    LineNr = { fg = colors.fg_dark },
    CursorLine = { bg = colors.selection },
    CursorLineNr = { fg = colors.fg },
    Visual = { bg = colors.selection },
    IncSearch = { fg = colors.bg, bg = colors.orange },
    Search = { fg = colors.bg, bg = colors.yellow },

    -- Syntax
    Comment = { fg = colors.comment, italic = use_italics },
    Constant = { fg = colors.yellow },
    String = { fg = colors.green },
    Identifier = { fg = colors.fg },
    Function = { fg = colors.orange },
    Statement = { fg = colors.red },
    Keyword = { fg = colors.red },
    Type = { fg = colors.yellow },
    Special = { fg = colors.orange },

    -- Extra comment groups for fallback
    CommentLine = { fg = colors.comment, italic = use_italics },
    CommentBlock = { fg = colors.comment, italic = use_italics },

    -- Interface
    StatusLine = { fg = colors.fg, bg = colors.bg_dark },
    StatusLineNC = { fg = colors.fg_dark, bg = colors.bg_dark },
    VertSplit = { fg = colors.selection },
    TabLine = { fg = colors.fg_dark, bg = colors.bg_dark },
    TabLineFill = { bg = colors.bg_dark },
    TabLineSel = { fg = colors.fg, bg = colors.bg },

    -- Plugin Support: vim-airline
    airline_a = { fg = colors.bg, bg = colors.orange, bold = true },
    airline_b = { fg = colors.fg, bg = colors.bg_dark },
    airline_c = { fg = colors.fg_dark, bg = colors.bg },
    airline_x = { fg = colors.fg_dark, bg = colors.bg },
    airline_y = { fg = colors.fg, bg = colors.bg_dark },
    airline_z = { fg = colors.bg, bg = colors.green, bold = true },
    airline_error = { fg = colors.red },
    airline_warning = { fg = colors.yellow },

    -- Plugin Support: lualine.nvim
    LualineA = { fg = colors.bg, bg = colors.orange },
    LualineB = { fg = colors.fg, bg = colors.bg_dark },
    LualineC = { fg = colors.fg_dark, bg = colors.bg },
    LualineX = { fg = colors.fg_dark, bg = colors.bg },
    LualineY = { fg = colors.fg, bg = colors.bg_dark },
    LualineZ = { fg = colors.bg, bg = colors.green },

    -- Plugin Support: bufferline.nvim
    BufferLineFill = { bg = colors.bg_dark },
    BufferLineBackground = { fg = colors.fg_dark, bg = colors.bg_dark },
    BufferLineSelected = { fg = colors.fg, bg = colors.bg, bold = true },
    BufferLineIndicatorSelected = { fg = colors.orange, bg = colors.bg },

    -- Plugin Support: nvim-tree
    NvimTreeNormal = { fg = colors.fg, bg = colors.bg_dark },
    NvimTreeFolderName = { fg = colors.fg },
    NvimTreeFolderIcon = { fg = colors.yellow },
    NvimTreeOpenedFolderName = { fg = colors.orange },
    NvimTreeGitDirty = { fg = colors.red },
    NvimTreeGitNew = { fg = colors.green },
    NvimTreeGitDeleted = { fg = colors.red },

    -- Plugin Support: gitsigns.nvim
    GitSignsAdd = { fg = colors.green },
    GitSignsChange = { fg = colors.blue },
    GitSignsDelete = { fg = colors.red },

    -- Plugin Support: indent-blankline.nvim
    IndentBlanklineChar = { fg = colors.selection },
    IndentBlanklineContextChar = { fg = colors.fg_dark },
    IblIndent = { fg = colors.selection },
    IblScope = { fg = colors.fg_dark },

    -- TreeSitter highlight groups
    ["@comment"] = { fg = colors.comment, italic = use_italics },
    ["@comment.documentation"] = { fg = colors.comment, italic = use_italics },
    ["@comment.error"] = { fg = colors.error, italic = use_italics },
    ["@comment.warning"] = { fg = colors.warn, italic = use_italics },
    ["@comment.todo"] = { fg = colors.info, italic = use_italics },
    ["@comment.note"] = { fg = colors.hint, italic = use_italics },

    -- Additional comment groups for better coverage
    ["@comment.line"] = { fg = colors.comment, italic = use_italics },
    ["@comment.block"] = { fg = colors.comment, italic = use_italics },
    ["@error"] = { fg = colors.error },
    ["@none"] = { fg = colors.fg },
    ["@preproc"] = { fg = colors.purple },
    ["@define"] = { fg = colors.purple },
    ["@operator"] = { fg = colors.red },

    -- Literals
    ["@string"] = { fg = colors.green },
    ["@string.documentation"] = { fg = colors.comment, italic = use_italics },
    ["@string.regex"] = { fg = colors.cyan },
    ["@string.regexp"] = { fg = colors.cyan },
    ["@string.escape"] = { fg = colors.orange },
    ["@string.special"] = { fg = colors.orange },
    ["@character"] = { fg = colors.green },
    ["@character.special"] = { fg = colors.orange },
    ["@boolean"] = { fg = colors.purple },
    ["@number"] = { fg = colors.yellow },
    ["@number.float"] = { fg = colors.yellow },
    ["@float"] = { fg = colors.yellow },

    -- Functions
    ["@function"] = { fg = colors.orange },
    ["@function.call"] = { fg = colors.orange },
    ["@function.builtin"] = { fg = colors.orange },
    ["@function.macro"] = { fg = colors.cyan },
    ["@function.method"] = { fg = colors.orange },
    ["@function.method.call"] = { fg = colors.orange },
    ["@method"] = { fg = colors.orange },
    ["@method.call"] = { fg = colors.orange },
    ["@constructor"] = { fg = colors.yellow },
    ["@parameter"] = { fg = colors.fg },
    ["@variable.parameter"] = { fg = colors.fg },

    -- Keywords
    ["@keyword"] = { fg = colors.red },
    ["@keyword.coroutine"] = { fg = colors.red },
    ["@keyword.function"] = { fg = colors.red },
    ["@keyword.operator"] = { fg = colors.red },
    ["@keyword.return"] = { fg = colors.red },
    ["@keyword.conditional"] = { fg = colors.red },
    ["@keyword.repeat"] = { fg = colors.red },
    ["@keyword.exception"] = { fg = colors.red },
    ["@keyword.import"] = { fg = colors.red },
    ["@keyword.modifier"] = { fg = colors.red },
    ["@keyword.type"] = { fg = colors.red },
    ["@conditional"] = { fg = colors.red },
    ["@conditional.ternary"] = { fg = colors.red },
    ["@repeat"] = { fg = colors.red },
    ["@debug"] = { fg = colors.red },
    ["@label"] = { fg = colors.yellow },
    ["@include"] = { fg = colors.red },
    ["@exception"] = { fg = colors.red },

    -- Types
    ["@type"] = { fg = colors.yellow },
    ["@type.builtin"] = { fg = colors.yellow },
    ["@type.definition"] = { fg = colors.yellow },
    ["@type.qualifier"] = { fg = colors.red },
    ["@storageclass"] = { fg = colors.red },
    ["@attribute"] = { fg = colors.purple },
    ["@attribute.builtin"] = { fg = colors.purple },
    ["@field"] = { fg = colors.fg },
    ["@variable.member"] = { fg = colors.fg },
    ["@property"] = { fg = colors.fg },

    -- Identifiers
    ["@variable"] = { fg = colors.fg },
    ["@variable.builtin"] = { fg = colors.red },
    ["@constant"] = { fg = colors.yellow },
    ["@constant.builtin"] = { fg = colors.purple },
    ["@constant.macro"] = { fg = colors.cyan },
    ["@module"] = { fg = colors.yellow },
    ["@namespace"] = { fg = colors.yellow },
    ["@symbol"] = { fg = colors.fg },

    -- Text
    ["@text"] = { fg = colors.fg },
    ["@text.strong"] = { fg = colors.fg, bold = true },
    ["@text.emphasis"] = { fg = colors.fg, italic = use_italics },
    ["@text.underline"] = { fg = colors.fg, underline = true },
    ["@text.strike"] = { fg = colors.fg, strikethrough = true },
    ["@text.title"] = { fg = colors.orange, bold = true },
    ["@text.literal"] = { fg = colors.green },
    ["@text.uri"] = { fg = colors.cyan, underline = true },
    ["@text.math"] = { fg = colors.yellow },
    ["@text.environment"] = { fg = colors.purple },
    ["@text.environment.name"] = { fg = colors.yellow },
    ["@text.reference"] = { fg = colors.cyan },
    ["@text.todo"] = { fg = colors.bg, bg = colors.info },
    ["@text.note"] = { fg = colors.bg, bg = colors.hint },
    ["@text.warning"] = { fg = colors.bg, bg = colors.warn },
    ["@text.danger"] = { fg = colors.bg, bg = colors.error },

    -- Tags
    ["@tag"] = { fg = colors.red },
    ["@tag.attribute"] = { fg = colors.yellow },
    ["@tag.delimiter"] = { fg = colors.fg_dark },

    -- Punctuation
    ["@punctuation"] = { fg = colors.fg },
    ["@punctuation.delimiter"] = { fg = colors.fg },
    ["@punctuation.bracket"] = { fg = colors.fg },
    ["@punctuation.special"] = { fg = colors.orange },

    -- Conceal
    ["@conceal"] = { fg = colors.fg_dark },

    -- Spell
    ["@spell"] = { fg = colors.fg },
    ["@nospell"] = { fg = colors.fg },

    -- LSP Diagnostic
    DiagnosticError = { fg = colors.error },
    DiagnosticWarn = { fg = colors.warn },
    DiagnosticInfo = { fg = colors.info },
    DiagnosticHint = { fg = colors.hint },
    DiagnosticOk = { fg = colors.ok },

    -- LSP Diagnostic Virtual Text
    DiagnosticVirtualTextError = { fg = colors.error, bg = colors.bg },
    DiagnosticVirtualTextWarn = { fg = colors.warn, bg = colors.bg },
    DiagnosticVirtualTextInfo = { fg = colors.info, bg = colors.bg },
    DiagnosticVirtualTextHint = { fg = colors.hint, bg = colors.bg },
    DiagnosticVirtualTextOk = { fg = colors.ok, bg = colors.bg },

    -- LSP Diagnostic Underline
    DiagnosticUnderlineError = { sp = colors.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = colors.warn, undercurl = true },
    DiagnosticUnderlineInfo = { sp = colors.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = colors.hint, undercurl = true },
    DiagnosticUnderlineOk = { sp = colors.ok, undercurl = true },

    -- LSP Diagnostic Floating Window
    DiagnosticFloatingError = { fg = colors.error, bg = colors.bg_dark },
    DiagnosticFloatingWarn = { fg = colors.warn, bg = colors.bg_dark },
    DiagnosticFloatingInfo = { fg = colors.info, bg = colors.bg_dark },
    DiagnosticFloatingHint = { fg = colors.hint, bg = colors.bg_dark },
    DiagnosticFloatingOk = { fg = colors.ok, bg = colors.bg_dark },

    -- LSP Diagnostic Signs
    DiagnosticSignError = { fg = colors.error, bg = colors.bg },
    DiagnosticSignWarn = { fg = colors.warn, bg = colors.bg },
    DiagnosticSignInfo = { fg = colors.info, bg = colors.bg },
    DiagnosticSignHint = { fg = colors.hint, bg = colors.bg },
    DiagnosticSignOk = { fg = colors.ok, bg = colors.bg },

    -- LSP Semantic Token Groups
    ["@lsp.type.class"] = { fg = colors.yellow },
    ["@lsp.type.decorator"] = { fg = colors.purple },
    ["@lsp.type.enum"] = { fg = colors.yellow },
    ["@lsp.type.enumMember"] = { fg = colors.yellow },
    ["@lsp.type.function"] = { fg = colors.orange },
    ["@lsp.type.interface"] = { fg = colors.yellow },
    ["@lsp.type.macro"] = { fg = colors.cyan },
    ["@lsp.type.method"] = { fg = colors.orange },
    ["@lsp.type.namespace"] = { fg = colors.yellow },
    ["@lsp.type.parameter"] = { fg = colors.fg },
    ["@lsp.type.property"] = { fg = colors.fg },
    ["@lsp.type.struct"] = { fg = colors.yellow },
    ["@lsp.type.type"] = { fg = colors.yellow },
    ["@lsp.type.typeParameter"] = { fg = colors.yellow },
    ["@lsp.type.variable"] = { fg = colors.fg },
    ["@lsp.type.builtinType"] = { fg = colors.yellow },
    ["@lsp.type.selfKeyword"] = { fg = colors.red },
    ["@lsp.type.selfTypeKeyword"] = { fg = colors.yellow },
    ["@lsp.type.lifetime"] = { fg = colors.purple },
    ["@lsp.type.formatSpecifier"] = { fg = colors.cyan },
    ["@lsp.type.escapeSequence"] = { fg = colors.orange },
    ["@lsp.type.boolean"] = { fg = colors.purple },
    ["@lsp.mod.mutable"] = { underline = true },
    ["@lsp.mod.static"] = { bold = true },

    -- TypeScript specific highlighting
    ["@type.typescript"] = { fg = colors.yellow },
    ["@type.builtin.typescript"] = { fg = colors.yellow },
    ["@keyword.type.typescript"] = { fg = colors.red },
    ["@keyword.modifier.typescript"] = { fg = colors.red },
    ["@keyword.operator.type.typescript"] = { fg = colors.red },
    ["@punctuation.bracket.typescript"] = { fg = colors.fg },
    ["@punctuation.delimiter.typescript"] = { fg = colors.fg },
    ["@operator.typescript"] = { fg = colors.red },

    -- JavaScript/TypeScript specific tokens
    ["@variable.builtin.javascript"] = { fg = colors.purple },
    ["@variable.builtin.typescript"] = { fg = colors.purple },
    ["@type.definition.typescript"] = { fg = colors.yellow },
    ["@function.call.typescript"] = { fg = colors.orange },
    ["@method.call.typescript"] = { fg = colors.orange },
    ["@constructor.typescript"] = { fg = colors.yellow },

    -- Python specific highlighting
    ["@function.call.python"] = { fg = colors.orange },
    ["@method.call.python"] = { fg = colors.orange },
    ["@function.builtin.python"] = { fg = colors.orange },
    ["@decorator.python"] = { fg = colors.purple },
    ["@keyword.import.python"] = { fg = colors.red },
    ["@keyword.conditional.python"] = { fg = colors.red },
    ["@keyword.repeat.python"] = { fg = colors.red },
    ["@keyword.exception.python"] = { fg = colors.red },
    ["@type.builtin.python"] = { fg = colors.yellow },
    ["@string.special.python"] = { fg = colors.green },
    ["@variable.builtin.python"] = { fg = colors.red },
    ["@variable.parameter.builtin.python"] = { fg = colors.red },
    ["@comment.python"] = { fg = colors.comment, italic = use_italics },

    -- Go specific highlighting
    ["@function.call.go"] = { fg = colors.orange },
    ["@method.call.go"] = { fg = colors.orange },
    ["@function.builtin.go"] = { fg = colors.orange },
    ["@keyword.import.go"] = { fg = colors.red },
    ["@type.builtin.go"] = { fg = colors.yellow },
    ["@type.definition.go"] = { fg = colors.yellow },
    ["@keyword.go"] = { fg = colors.red },
    ["@string.go"] = { fg = colors.green },
    ["@number.go"] = { fg = colors.yellow },
    ["@variable.builtin.go"] = { fg = colors.purple },
    ["@variable.parameter.go"] = { fg = colors.fg },
    ["@comment.go"] = { fg = colors.comment, italic = use_italics },
    ["@operator.go"] = { fg = colors.red },

    -- Rust specific highlighting
    ["@attribute.rust"] = { fg = colors.purple },
    ["@function.macro.rust"] = { fg = colors.cyan },
    ["@storageclass.lifetime.rust"] = { fg = colors.purple },
    ["@type.qualifier.rust"] = { fg = colors.red },
    ["@punctuation.special.rust"] = { fg = colors.cyan },
    ["@constant.builtin.rust"] = { fg = colors.purple },
    ["@variable.builtin.rust"] = { fg = colors.red },

    -- Ruby specific highlighting
    ["@symbol.ruby"] = { fg = colors.cyan },
    ["@variable.member.ruby"] = { fg = colors.cyan },
    ["@string.special.symbol.ruby"] = { fg = colors.cyan },
    ["@function.method.ruby"] = { fg = colors.orange },
    ["@keyword.modifier.ruby"] = { fg = colors.red },

    -- PHP specific highlighting
    ["@variable.php"] = { fg = colors.fg },
    ["@type.php"] = { fg = colors.yellow },
    ["@attribute.php"] = { fg = colors.purple },
    ["@namespace.php"] = { fg = colors.yellow },

    -- Java specific highlighting
    ["@attribute.java"] = { fg = colors.purple },
    ["@keyword.import.java"] = { fg = colors.comment },
    ["@type.java"] = { fg = colors.yellow },

    -- Kotlin specific highlighting
    ["@attribute.kotlin"] = { fg = colors.purple },
    ["@label.kotlin"] = { fg = colors.yellow },

    -- C / C++ specific highlighting
    ["@keyword.directive.c"] = { fg = colors.purple },
    ["@keyword.directive.cpp"] = { fg = colors.purple },
    ["@keyword.import.c"] = { fg = colors.purple },
    ["@keyword.import.cpp"] = { fg = colors.purple },
    ["@constant.macro.c"] = { fg = colors.cyan },
    ["@constant.macro.cpp"] = { fg = colors.cyan },
    ["@function.macro.c"] = { fg = colors.cyan },
    ["@function.macro.cpp"] = { fg = colors.cyan },
    ["@type.builtin.c"] = { fg = colors.yellow },
    ["@type.builtin.cpp"] = { fg = colors.yellow },

    -- C# specific highlighting
    ["@attribute.c_sharp"] = { fg = colors.purple },
    ["@namespace.c_sharp"] = { fg = colors.purple },
    ["@preproc.c_sharp"] = { fg = colors.comment },

    -- Lua specific highlighting
    ["@variable.builtin.lua"] = { fg = colors.purple },
    ["@function.builtin.lua"] = { fg = colors.purple },

    -- Shell/Bash specific highlighting
    ["@variable.bash"] = { fg = colors.cyan },
    ["@variable.parameter.bash"] = { fg = colors.cyan },
    ["@function.builtin.bash"] = { fg = colors.orange },
    ["@punctuation.special.bash"] = { fg = colors.cyan },

    -- YAML specific highlighting
    ["@property.yaml"] = { fg = colors.red },
    ["@string.yaml"] = { fg = colors.green },
    ["@punctuation.special.yaml"] = { fg = colors.purple },

    -- JSON specific highlighting
    ["@property.json"] = { fg = colors.red },
    ["@string.json"] = { fg = colors.green },

    -- TOML specific highlighting
    ["@property.toml"] = { fg = colors.red },
    ["@type.toml"] = { fg = colors.red },
    ["@string.toml"] = { fg = colors.green },

    -- CSS specific highlighting
    ["@property.css"] = { fg = colors.yellow },
    ["@string.css"] = { fg = colors.green },
    ["@type.css"] = { fg = colors.yellow },
    ["@tag.css"] = { fg = colors.red },
    ["@constant.css"] = { fg = colors.green },
    ["@number.css"] = { fg = colors.green },

    -- Regex specific highlighting
    ["@string.regex"] = { fg = colors.cyan },
    ["@punctuation.bracket.regex"] = { fg = colors.cyan },
    ["@operator.regex"] = { fg = colors.cyan },

    -- JavaScript/TypeScript comments (language-specific variants)
    ["@comment.javascript"] = { fg = colors.comment, italic = use_italics },
    ["@comment.typescript"] = { fg = colors.comment, italic = use_italics },
    ["@comment.tsx"] = { fg = colors.comment, italic = use_italics },
    ["@comment.jsx"] = { fg = colors.comment, italic = use_italics },

    -- Documentation comments (language-specific variants)
    ["@comment.documentation.javascript"] = { fg = colors.comment, italic = use_italics },
    ["@comment.documentation.typescript"] = { fg = colors.comment, italic = use_italics },
    ["@comment.documentation.tsx"] = { fg = colors.comment, italic = use_italics },
    ["@comment.documentation.jsx"] = { fg = colors.comment, italic = use_italics },

    -- Standard Vim syntax groups for JavaScript/TypeScript
    javascriptComment = { fg = colors.comment, italic = use_italics },
    javascriptLineComment = { fg = colors.comment, italic = use_italics },
    typescriptComment = { fg = colors.comment, italic = use_italics },
    typescriptLineComment = { fg = colors.comment, italic = use_italics },
    typescriptreactComment = { fg = colors.comment, italic = use_italics },
    typescriptreactLineComment = { fg = colors.comment, italic = use_italics },
    javascriptreactComment = { fg = colors.comment, italic = use_italics },
    javascriptreactLineComment = { fg = colors.comment, italic = use_italics },

    -- Additional TypeScript/JavaScript groups
    ["@keyword.import"] = { fg = colors.red },
    ["@keyword.export"] = { fg = colors.red },
    ["@module"] = { fg = colors.fg },
    ["@string.special.url"] = { fg = colors.cyan },
    ["@string.special.path"] = { fg = colors.cyan },
    ["@variable.parameter.builtin"] = { fg = colors.purple },
    ["@variable.member"] = { fg = colors.fg },
    ["@property"] = { fg = colors.fg },
    ["@lsp.type.selfKeyword"] = { fg = colors.purple },
    ["@lsp.type.builtinType"] = { fg = colors.yellow },
    ["@lsp.mod.declaration"] = { fg = colors.fg },
    ["@lsp.mod.readonly"] = { fg = colors.fg },
    ["@lsp.mod.static"] = { fg = colors.red },

    -- LSP References
    LspReferenceText = { bg = colors.selection },
    LspReferenceRead = { bg = colors.selection },
    LspReferenceWrite = { bg = colors.selection },

    -- LSP Signature Help
    LspSignatureActiveParameter = { bg = colors.selection, bold = true },

    -- LSP Inlay Hints (type hints)
    LspInlayHint = { fg = colors.type_hint, bg = colors.bg },

    -- Modern UI Elements
    -- Floating windows
    NormalFloat = { fg = colors.fg, bg = colors.bg_dark },
    FloatBorder = { fg = colors.border, bg = colors.bg_dark },
    FloatTitle = { fg = colors.orange, bg = colors.bg_dark, bold = true },

    -- Popups
    Pmenu = { fg = colors.fg, bg = colors.bg_dark },
    PmenuSel = { fg = colors.fg, bg = colors.selection },
    PmenuSbar = { bg = colors.bg_light },
    PmenuThumb = { bg = colors.fg_dark },
    PmenuKind = { fg = colors.yellow, bg = colors.bg_dark },
    PmenuKindSel = { fg = colors.yellow, bg = colors.selection },
    PmenuExtra = { fg = colors.fg_dark, bg = colors.bg_dark },
    PmenuExtraSel = { fg = colors.fg_dark, bg = colors.selection },

    -- Wild menu
    WildMenu = { fg = colors.fg, bg = colors.selection },

    -- Cursor
    Cursor = { fg = colors.bg, bg = colors.cursor },
    CursorIM = { fg = colors.bg, bg = colors.cursor },

    -- Folding
    Folded = { fg = colors.fg_dark, bg = colors.bg_light },
    FoldColumn = { fg = colors.fg_dark, bg = colors.bg },

    -- Spell checking
    SpellBad = { sp = colors.error, undercurl = true },
    SpellCap = { sp = colors.warn, undercurl = true },
    SpellLocal = { sp = colors.info, undercurl = true },
    SpellRare = { sp = colors.hint, undercurl = true },

    -- Diff
    DiffAdd = { fg = colors.git_add, bg = colors.diff_add },
    DiffChange = { fg = colors.blue, bg = colors.diff_change },
    DiffDelete = { fg = colors.git_delete, bg = colors.diff_delete },
    DiffText = { fg = colors.blue, bg = colors.diff_text },

    -- Messages
    MsgArea = { fg = colors.fg, bg = colors.bg },
    MsgSeparator = { fg = colors.border, bg = colors.bg },

    -- Question
    Question = { fg = colors.green },

    -- QuickFix
    QuickFixLine = { bg = colors.selection },

    -- Error messages
    ErrorMsg = { fg = colors.error },
    WarningMsg = { fg = colors.warn },

    -- More prompt
    MoreMsg = { fg = colors.green },

    -- Mode messages
    ModeMsg = { fg = colors.fg },

    -- Directory
    Directory = { fg = colors.yellow },

    -- Title
    Title = { fg = colors.orange, bold = true },

    -- Substitute
    Substitute = { fg = colors.bg, bg = colors.orange },

    -- Whitespace
    Whitespace = { fg = colors.bg_light },
    NonText = { fg = colors.bg_light },
    SpecialKey = { fg = colors.bg_light },

    -- Concealed
    Conceal = { fg = colors.fg_dark },

    -- Color column
    ColorColumn = { bg = colors.bg_light },

    -- Sign column
    SignColumn = { fg = colors.fg_dark, bg = colors.bg },

    -- Matching
    MatchParen = { fg = colors.orange, bold = true },

    -- Plugin Support: Telescope
    TelescopeNormal = { fg = colors.fg, bg = colors.bg_dark },
    TelescopeBorder = { fg = colors.border, bg = colors.bg_dark },
    TelescopePromptBorder = { fg = colors.border, bg = colors.bg_dark },
    TelescopeResultsBorder = { fg = colors.border, bg = colors.bg_dark },
    TelescopePreviewBorder = { fg = colors.border, bg = colors.bg_dark },
    TelescopeSelection = { fg = colors.fg, bg = colors.selection },
    TelescopeSelectionCaret = { fg = colors.orange, bg = colors.selection },
    TelescopeMultiSelection = { fg = colors.purple, bg = colors.selection },
    TelescopeMatching = { fg = colors.orange, bold = true },
    TelescopePromptPrefix = { fg = colors.orange },
    TelescopePromptCounter = { fg = colors.fg_dark },
    TelescopeTitle = { fg = colors.orange, bold = true },
    TelescopePreviewTitle = { fg = colors.green, bold = true },
    TelescopeResultsTitle = { fg = colors.blue, bold = true },
    TelescopePromptTitle = { fg = colors.orange, bold = true },

    -- Plugin Support: nvim-cmp
    CmpItemAbbr = { fg = colors.fg },
    CmpItemAbbrDeprecated = { fg = colors.fg_dark, strikethrough = true },
    CmpItemAbbrMatch = { fg = colors.orange, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = colors.orange, bold = true },
    CmpItemKind = { fg = colors.yellow },
    CmpItemKindDefault = { fg = colors.yellow },
    CmpItemMenu = { fg = colors.fg_dark },
    CmpItemKindText = { fg = colors.fg },
    CmpItemKindMethod = { fg = colors.orange },
    CmpItemKindFunction = { fg = colors.orange },
    CmpItemKindConstructor = { fg = colors.yellow },
    CmpItemKindField = { fg = colors.fg },
    CmpItemKindVariable = { fg = colors.fg },
    CmpItemKindClass = { fg = colors.yellow },
    CmpItemKindInterface = { fg = colors.yellow },
    CmpItemKindModule = { fg = colors.blue },
    CmpItemKindProperty = { fg = colors.fg },
    CmpItemKindUnit = { fg = colors.yellow },
    CmpItemKindValue = { fg = colors.yellow },
    CmpItemKindEnum = { fg = colors.yellow },
    CmpItemKindKeyword = { fg = colors.red },
    CmpItemKindSnippet = { fg = colors.green },
    CmpItemKindColor = { fg = colors.purple },
    CmpItemKindFile = { fg = colors.blue },
    CmpItemKindReference = { fg = colors.cyan },
    CmpItemKindFolder = { fg = colors.yellow },
    CmpItemKindEnumMember = { fg = colors.purple },
    CmpItemKindConstant = { fg = colors.yellow },
    CmpItemKindStruct = { fg = colors.yellow },
    CmpItemKindEvent = { fg = colors.orange },
    CmpItemKindOperator = { fg = colors.fg },
    CmpItemKindTypeParameter = { fg = colors.yellow },

    -- Plugin Support: Which-key
    WhichKey = { fg = colors.orange, bold = true },
    WhichKeyGroup = { fg = colors.blue },
    WhichKeyDesc = { fg = colors.fg },
    WhichKeySeperator = { fg = colors.fg_dark },
    WhichKeyFloat = { bg = colors.bg_dark },
    WhichKeyBorder = { fg = colors.border, bg = colors.bg_dark },
    WhichKeyValue = { fg = colors.green },

    -- Plugin Support: Neo-tree
    NeoTreeNormal = { fg = colors.fg, bg = colors.bg_dark },
    NeoTreeNormalNC = { fg = colors.fg, bg = colors.bg_dark },
    NeoTreeDirectoryName = { fg = colors.fg },
    NeoTreeDirectoryIcon = { fg = colors.yellow },
    NeoTreeRootName = { fg = colors.orange, bold = true },
    NeoTreeFileName = { fg = colors.fg },
    NeoTreeFileIcon = { fg = colors.fg },
    NeoTreeFileNameOpened = { fg = colors.orange },
    NeoTreeIndentMarker = { fg = colors.fg_dark },
    NeoTreeExpander = { fg = colors.fg_dark },
    NeoTreeDotfile = { fg = colors.fg_dark },
    NeoTreeGitAdded = { fg = colors.git_add },
    NeoTreeGitDeleted = { fg = colors.git_delete },
    NeoTreeGitModified = { fg = colors.blue },
    NeoTreeGitConflict = { fg = colors.error },
    NeoTreeGitUntracked = { fg = colors.hint },
    NeoTreeGitIgnored = { fg = colors.fg_dark },
    NeoTreeGitStaged = { fg = colors.git_add },
    NeoTreeFloatBorder = { fg = colors.border, bg = colors.bg_dark },
    NeoTreeFloatTitle = { fg = colors.orange, bg = colors.bg_dark, bold = true },
    NeoTreeTitleBar = { fg = colors.fg, bg = colors.bg_light },

    -- Plugin Support: DAP (Debug Adapter Protocol)
    DapBreakpoint = { fg = colors.error },
    DapBreakpointCondition = { fg = colors.warn },
    DapBreakpointRejected = { fg = colors.fg_dark },
    DapLogPoint = { fg = colors.info },
    DapStopped = { fg = colors.ok },
    DapUIVariable = { fg = colors.fg },
    DapUIScope = { fg = colors.cyan },
    DapUIType = { fg = colors.purple },
    DapUIValue = { fg = colors.fg },
    DapUIModifiedValue = { fg = colors.warn, bold = true },
    DapUIDecoration = { fg = colors.cyan },
    DapUIThread = { fg = colors.green },
    DapUIStoppedThread = { fg = colors.cyan },
    DapUIFrameName = { fg = colors.fg },
    DapUISource = { fg = colors.purple },
    DapUILineNumber = { fg = colors.cyan },
    DapUIFloatBorder = { fg = colors.border },
    DapUIWatchesEmpty = { fg = colors.error },
    DapUIWatchesValue = { fg = colors.green },
    DapUIWatchesError = { fg = colors.error },
    DapUIBreakpointsPath = { fg = colors.cyan },
    DapUIBreakpointsInfo = { fg = colors.green },
    DapUIBreakpointsCurrentLine = { fg = colors.green, bold = true },
    DapUIBreakpointsLine = { fg = colors.cyan },
    DapUIBreakpointsDisabledLine = { fg = colors.fg_dark },
    DapUICurrentFrameName = { fg = colors.green, bold = true },
    DapUIStepOver = { fg = colors.cyan },
    DapUIStepInto = { fg = colors.cyan },
    DapUIStepBack = { fg = colors.cyan },
    DapUIStepOut = { fg = colors.cyan },
    DapUIStop = { fg = colors.error },
    DapUIPlayPause = { fg = colors.green },
    DapUIRestart = { fg = colors.green },
    DapUIUnavailable = { fg = colors.fg_dark },
    }
end

-- Initialize theme
M.variant = vim.g.guttenbergovitz_variant or "dark"
M.colors = get_colors(M.variant)
M.groups = get_groups(M.colors)

function M.setup()
    -- Version compatibility check
    local nvim_version = vim.version()
    if nvim_version.major == 0 and nvim_version.minor < 7 then
        vim.notify(
            "guttenbergovitz.nvim: requires Neovim >= 0.7.0",
            vim.log.levels.ERROR
        )
        return
    end

    -- Refresh variant and colors
    M.variant = vim.g.guttenbergovitz_variant or "dark"
    M.colors = get_colors(M.variant)
    M.groups = get_groups(M.colors)

    -- Neovim settings
    vim.cmd('hi clear')
    if vim.fn.exists('syntax_on') then
        vim.cmd('syntax reset')
    end
    vim.o.termguicolors = true
    vim.g.colors_name = M.variant == "dark" and "guttenbergovitz"
        or "guttenbergovitz-" .. M.variant

    -- Apply highlight groups with error handling
    local function safe_set_hl(group, settings)
        local ok, err = pcall(vim.api.nvim_set_hl, 0, group, settings)
        if not ok then
            vim.notify(
                string.format("guttenbergovitz.nvim: Failed to set highlight %s: %s", group, err),
                vim.log.levels.WARN
            )
        end
    end

    for group, settings in pairs(M.groups) do
        safe_set_hl(group, settings)
    end

    -- Set terminal colors with version check
    if nvim_version.major > 0 or nvim_version.minor >= 7 then
        vim.g.terminal_color_0 = M.colors.terminal.black
        vim.g.terminal_color_1 = M.colors.terminal.red
        vim.g.terminal_color_2 = M.colors.terminal.green
        vim.g.terminal_color_3 = M.colors.terminal.yellow
        vim.g.terminal_color_4 = M.colors.terminal.blue
        vim.g.terminal_color_5 = M.colors.terminal.magenta
        vim.g.terminal_color_6 = M.colors.terminal.cyan
        vim.g.terminal_color_7 = M.colors.terminal.white
        vim.g.terminal_color_8 = M.colors.terminal.bright_black
        vim.g.terminal_color_9 = M.colors.terminal.bright_red
        vim.g.terminal_color_10 = M.colors.terminal.bright_green
        vim.g.terminal_color_11 = M.colors.terminal.bright_yellow
        vim.g.terminal_color_12 = M.colors.terminal.bright_blue
        vim.g.terminal_color_13 = M.colors.terminal.bright_magenta
        vim.g.terminal_color_14 = M.colors.terminal.bright_cyan
        vim.g.terminal_color_15 = M.colors.terminal.bright_white
    end
end

-- Function to switch between light and dark themes
function M.toggle()
    local current_variant = vim.g.guttenbergovitz_variant or "dark"
    if current_variant == "light" then
        vim.g.guttenbergovitz_variant = "dark"
    elseif current_variant == "light-monochrome" then
        vim.g.guttenbergovitz_variant = "monochrome"
    elseif current_variant == "monochrome" or current_variant == "royal-monochrome" or current_variant == "como-monochrome" then
        vim.g.guttenbergovitz_variant = "light-monochrome"
    else
        vim.g.guttenbergovitz_variant = "light"
    end
    M.setup()
end

-- Function to set specific variant
function M.set_variant(variant)
    local allowed = {
        light = true,
        dark = true,
        royal = true,
        como = true,
        ["como-monochrome"] = true,
        monochrome = true,
        ["light-monochrome"] = true,
        ["royal-monochrome"] = true,
    }
    if allowed[variant] then
        vim.g.guttenbergovitz_variant = variant
        M.setup()
    else
        vim.notify(
            "guttenbergovitz.nvim: Invalid variant. Use 'light', 'dark', 'royal', 'como', 'como-monochrome', 'monochrome', 'light-monochrome' or 'royal-monochrome'",
            vim.log.levels.ERROR
        )
    end
end

return M
