-- ============================================================
--  hud.lua — Batman / Iron Man visual layer
--  Location: ~/.config/nvim/lua/hud.lua
--  Used by: colors/batman.lua, colors/ironman.lua, custom.lua
--  Needs no new plugins. Only restyles what init.lua installed.
-- ============================================================

local M = {}

-- =====================
-- PALETTES
-- =====================

local P = {
  batman = {
    bg = "#0a0b0d", bg_alt = "#101215", bg_hl = "#15181c", bg_sel = "#252a33",
    border = "#2a2f38", fg = "#c9ccd1", dim = "#6b7380", comment = "#4f5663",
    accent = "#f5c518", accent_dim = "#5c4a0b", accent2 = "#8a95a5",
    err = "#d64545", warn = "#e0902a", info = "#6f8fb0", hint = "#7a8696", ok = "#7fae7f",
    kw = "#f5c518", fn = "#aab7c8", str = "#7fa3a8", num = "#e0902a",
    typ = "#d8c27a", const = "#e0902a", op = "#8a95a5",
    modes = { normal = "#f5c518", insert = "#6f8fb0", visual = "#e0902a", replace = "#d64545", command = "#aab7c8" },
  },
  ironman = {
    bg = "#0c0809", bg_alt = "#130d0e", bg_hl = "#1a1112", bg_sel = "#35191c",
    border = "#3a2426", fg = "#e6dccc", dim = "#8a7a72", comment = "#5c4a46",
    accent = "#e23b3b", accent_dim = "#5e1b1e", accent2 = "#f2b632",
    err = "#ff5c5c", warn = "#ff9f45", info = "#4fd1ff", hint = "#b58a6a", ok = "#8fbf7f",
    kw = "#e23b3b", fn = "#f2b632", str = "#c9a77c", num = "#4fd1ff",
    typ = "#d98c5f", const = "#4fd1ff", op = "#b26a63",
    modes = { normal = "#e23b3b", insert = "#f2b632", visual = "#4fd1ff", replace = "#ff9f45", command = "#d98c5f" },
  },
}

local function hl(name, spec)
  vim.api.nvim_set_hl(0, name, spec)
end

-- =====================
-- COLORSCHEME (called by colors/*.lua)
-- =====================

function M.load(name)
  local c = P[name]
  if not c then return end

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = name

  local g = {
    -- Editor
    Normal       = { fg = c.fg, bg = c.bg },
    NormalNC     = { fg = c.fg, bg = c.bg },
    NormalFloat  = { fg = c.fg, bg = c.bg_alt },
    FloatBorder  = { fg = c.border, bg = c.bg_alt },
    FloatTitle   = { fg = c.accent, bg = c.bg_alt, bold = true },
    CursorLine   = { bg = c.bg_hl },
    CursorLineNr = { fg = c.accent, bold = true },
    LineNr       = { fg = c.comment },
    SignColumn   = { bg = c.bg },
    FoldColumn   = { fg = c.comment, bg = c.bg },
    Folded       = { fg = c.dim, bg = c.bg_hl },
    ColorColumn  = { bg = c.bg_hl },
    Visual       = { bg = c.bg_sel },
    VisualNOS    = { bg = c.bg_sel },
    Search       = { fg = c.fg, bg = c.accent_dim },
    IncSearch    = { fg = c.bg, bg = c.accent, bold = true },
    CurSearch    = { fg = c.bg, bg = c.accent, bold = true },
    MatchParen   = { fg = c.accent, bg = c.bg_sel, bold = true },
    WinSeparator = { fg = c.border, bg = c.bg },
    VertSplit    = { fg = c.border, bg = c.bg },
    StatusLine   = { fg = c.fg, bg = c.bg_alt },
    StatusLineNC = { fg = c.dim, bg = c.bg_alt },
    WinBar       = { fg = c.dim, bg = c.bg },
    WinBarNC     = { fg = c.comment, bg = c.bg },
    Pmenu        = { fg = c.fg, bg = c.bg_alt },
    PmenuSel     = { fg = c.fg, bg = c.bg_sel, bold = true },
    PmenuSbar    = { bg = c.bg_alt },
    PmenuThumb   = { bg = c.border },
    Directory    = { fg = c.accent2 },
    Title        = { fg = c.accent, bold = true },
    NonText      = { fg = c.border },
    EndOfBuffer  = { fg = c.bg, bg = c.bg },
    Whitespace   = { fg = c.border },
    SpecialKey   = { fg = c.border },
    ErrorMsg     = { fg = c.err, bold = true },
    WarningMsg   = { fg = c.warn },
    MoreMsg      = { fg = c.accent },
    ModeMsg      = { fg = c.accent, bold = true },
    Question     = { fg = c.accent },
    QuickFixLine = { bg = c.bg_sel },
    WildMenu     = { fg = c.bg, bg = c.accent },

    -- Diagnostics
    DiagnosticError = { fg = c.err },
    DiagnosticWarn  = { fg = c.warn },
    DiagnosticInfo  = { fg = c.info },
    DiagnosticHint  = { fg = c.hint },
    DiagnosticOk    = { fg = c.ok },
    DiagnosticVirtualTextError = { fg = c.err },
    DiagnosticVirtualTextWarn  = { fg = c.warn },
    DiagnosticVirtualTextInfo  = { fg = c.info },
    DiagnosticVirtualTextHint  = { fg = c.hint },
    DiagnosticUnderlineError = { undercurl = true, sp = c.err },
    DiagnosticUnderlineWarn  = { undercurl = true, sp = c.warn },
    DiagnosticUnderlineInfo  = { undercurl = true, sp = c.info },
    DiagnosticUnderlineHint  = { undercurl = true, sp = c.hint },
    LspReferenceText  = { bg = c.bg_sel },
    LspReferenceRead  = { bg = c.bg_sel },
    LspReferenceWrite = { bg = c.bg_sel },

    -- Diff / git
    DiffAdd    = { bg = "#0f2016" },
    DiffDelete = { bg = "#2a1214" },
    DiffChange = { bg = "#121c28" },
    DiffText   = { bg = "#1f3047" },
    Added   = { fg = c.ok },
    Changed = { fg = c.info },
    Removed = { fg = c.err },
    GitSignsAdd    = { fg = c.ok },
    GitSignsChange = { fg = c.info },
    GitSignsDelete = { fg = c.err },
    GitSignsCurrentLineBlame = { fg = c.comment, italic = true },

    -- Syntax
    Comment    = { fg = c.comment, italic = true },
    Constant   = { fg = c.const },
    String     = { fg = c.str },
    Character  = { fg = c.str },
    Number     = { fg = c.num },
    Boolean    = { fg = c.num },
    Float      = { fg = c.num },
    Identifier = { fg = c.fg },
    Function   = { fg = c.fn },
    Statement  = { fg = c.kw },
    Conditional = { fg = c.kw },
    Repeat     = { fg = c.kw },
    Label      = { fg = c.kw },
    Operator   = { fg = c.op },
    Keyword    = { fg = c.kw },
    Exception  = { fg = c.kw },
    PreProc    = { fg = c.accent2 },
    Include    = { fg = c.accent2 },
    Define     = { fg = c.accent2 },
    Macro      = { fg = c.accent2 },
    Type       = { fg = c.typ },
    StorageClass = { fg = c.kw },
    Structure  = { fg = c.typ },
    Typedef    = { fg = c.typ },
    Special    = { fg = c.accent2 },
    Delimiter  = { fg = c.dim },
    Underlined = { underline = true },
    Error      = { fg = c.err },
    Todo       = { fg = c.bg, bg = c.accent, bold = true },

    ["@variable"]                = { fg = c.fg },
    ["@variable.builtin"]        = { fg = c.accent2, italic = true },
    ["@variable.parameter"]      = { fg = c.fg, italic = true },
    ["@parameter"]               = { fg = c.fg, italic = true },
    ["@property"]                = { fg = c.fg },
    ["@punctuation.delimiter"]   = { fg = c.dim },
    ["@punctuation.bracket"]     = { fg = c.dim },
    ["@string.special.symbol"]   = { fg = c.const },
    ["@symbol"]                  = { fg = c.const },
    ["@tag"]                     = { fg = c.kw },
    ["@tag.attribute"]           = { fg = c.typ },
    ["@tag.delimiter"]           = { fg = c.dim },

    -- Completion
    CmpItemAbbr           = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.comment, strikethrough = true },
    CmpItemAbbrMatch      = { fg = c.accent, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.accent, bold = true },
    CmpItemKind           = { fg = c.accent2 },
    CmpItemMenu           = { fg = c.dim, italic = true },

    -- Telescope (command palette, pickers)
    TelescopeNormal         = { fg = c.fg, bg = c.bg_alt },
    TelescopeBorder         = { fg = c.border, bg = c.bg_alt },
    TelescopePromptNormal   = { fg = c.fg, bg = c.bg_hl },
    TelescopePromptBorder   = { fg = c.accent, bg = c.bg_hl },
    TelescopePromptTitle    = { fg = c.bg, bg = c.accent, bold = true },
    TelescopePromptPrefix   = { fg = c.accent },
    TelescopePromptCounter  = { fg = c.dim },
    TelescopeResultsTitle   = { fg = c.bg, bg = c.accent2, bold = true },
    TelescopePreviewTitle   = { fg = c.bg, bg = c.accent2, bold = true },
    TelescopeResultsBorder  = { fg = c.border, bg = c.bg_alt },
    TelescopePreviewBorder  = { fg = c.border, bg = c.bg_alt },
    TelescopeSelection      = { fg = c.fg, bg = c.bg_sel, bold = true },
    TelescopeSelectionCaret = { fg = c.accent, bg = c.bg_sel },
    TelescopeMatching       = { fg = c.accent, bold = true },
    TelescopeMultiSelection = { fg = c.accent2 },

    -- Which-key
    WhichKey          = { fg = c.accent },
    WhichKeyGroup     = { fg = c.accent2 },
    WhichKeyDesc      = { fg = c.fg },
    WhichKeySeparator = { fg = c.comment },
    WhichKeyValue     = { fg = c.dim },
    WhichKeyNormal    = { fg = c.fg, bg = c.bg_alt },
    WhichKeyFloat     = { fg = c.fg, bg = c.bg_alt },
    WhichKeyBorder    = { fg = c.border, bg = c.bg_alt },
    WhichKeyTitle     = { fg = c.accent, bg = c.bg_alt, bold = true },
    WhichKeyIcon      = { fg = c.accent2 },

    -- Noice (cmdline popup / messages)
    NoiceCmdlinePopup             = { fg = c.fg, bg = c.bg_alt },
    NoiceCmdlinePopupBorder       = { fg = c.accent, bg = c.bg_alt },
    NoiceCmdlinePopupTitle        = { fg = c.accent, bg = c.bg_alt, bold = true },
    NoiceCmdlineIcon              = { fg = c.accent },
    NoiceCmdlinePopupBorderSearch = { fg = c.accent2, bg = c.bg_alt },
    NoiceCmdlineIconSearch        = { fg = c.accent2 },
    NoicePopup                    = { fg = c.fg, bg = c.bg_alt },
    NoicePopupBorder              = { fg = c.border, bg = c.bg_alt },
    NoiceConfirm                  = { fg = c.fg, bg = c.bg_alt },
    NoiceConfirmBorder            = { fg = c.accent, bg = c.bg_alt },
    NoiceMini                     = { fg = c.dim, bg = c.bg_alt },

    -- Notify
    NotifyBackground = { bg = c.bg_alt },

    -- Indent guides: dim lines, bright active scope
    IblIndent     = { fg = c.bg_sel },
    IblWhitespace = { fg = c.bg_sel },
    IblScope      = { fg = c.accent, bold = true },

    -- File tree
    NvimTreeNormal            = { fg = c.fg, bg = c.bg_alt },
    NvimTreeNormalNC          = { fg = c.fg, bg = c.bg_alt },
    NvimTreeEndOfBuffer       = { fg = c.bg_alt, bg = c.bg_alt },
    NvimTreeWinSeparator      = { fg = c.border, bg = c.bg_alt },
    NvimTreeCursorLine        = { bg = c.bg_hl },
    NvimTreeRootFolder        = { fg = c.accent, bold = true },
    NvimTreeFolderName        = { fg = c.fg },
    NvimTreeOpenedFolderName  = { fg = c.accent2, bold = true },
    NvimTreeEmptyFolderName   = { fg = c.dim },
    NvimTreeFolderIcon        = { fg = c.accent2 },
    NvimTreeIndentMarker      = { fg = c.border },
    NvimTreeGitDirty          = { fg = c.warn },
    NvimTreeGitNew            = { fg = c.ok },
    NvimTreeGitDeleted        = { fg = c.err },

    -- Scrollbar
    SatelliteBar = { bg = c.bg_sel },
  }

  for group, spec in pairs(g) do hl(group, spec) end

  -- Notify level colors
  local levels = {
    ERROR = c.err, WARN = c.warn, INFO = c.info, DEBUG = c.dim, TRACE = c.accent2,
  }
  for level, color in pairs(levels) do
    hl("Notify" .. level .. "Border", { fg = color })
    hl("Notify" .. level .. "Icon",   { fg = color })
    hl("Notify" .. level .. "Title",  { fg = color })
  end

  -- Floating terminal palette
  local term = {
    c.bg_sel, c.err, c.ok, c.accent, c.info, c.accent2, c.info, c.fg,
    c.comment, c.err, c.ok, c.accent, c.info, c.accent2, c.info, c.fg,
  }
  for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

-- =====================
-- LUALINE + BUFFERLINE (re-applied on every colorscheme change)
-- =====================

local function lualine_theme(c)
  local function mode(bg)
    return {
      a = { fg = c.bg,  bg = bg,       gui = "bold" },
      b = { fg = c.fg,  bg = c.bg_sel },
      c = { fg = c.dim, bg = c.bg_alt },
    }
  end
  local t = {
    normal  = mode(c.modes.normal),
    insert  = mode(c.modes.insert),
    visual  = mode(c.modes.visual),
    replace = mode(c.modes.replace),
    command = mode(c.modes.command),
  }
  t.inactive = {
    a = { fg = c.dim, bg = c.bg_alt },
    b = { fg = c.dim, bg = c.bg_alt },
    c = { fg = c.dim, bg = c.bg_alt },
  }
  return t
end

local function setup_lualine(theme)
  local ok, lualine = pcall(require, "lualine")
  if not ok then return end
  lualine.setup({
    options = {
      theme                = theme or "auto",
      component_separators = { left = "", right = "" },
      section_separators   = { left = vim.fn.nr2char(0xe0b0), right = vim.fn.nr2char(0xe0b2) },
      globalstatus         = true,
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff" },
      lualine_c = {
        { "filename", path = 1, symbols = { modified = " ●", readonly = " [RO]", unnamed = "[No Name]" } },
      },
      lualine_x = { "diagnostics", "filetype" },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
    inactive_sections = {
      lualine_c = { "filename" },
      lualine_x = { "location" },
    },
  })
end

local function setup_bufferline(c)
  local ok, bufferline = pcall(require, "bufferline")
  if not ok then return end

  local highlights = {}
  if c then
    local dim_bar = { fg = c.dim, bg = c.bg_alt }
    local sel_bar = { fg = c.fg,  bg = c.bg, bold = true, italic = false }
    highlights = {
      fill                = { bg = c.bg_alt },
      background          = dim_bar,
      buffer_visible      = dim_bar,
      buffer_selected     = sel_bar,
      numbers             = dim_bar,
      numbers_visible     = dim_bar,
      numbers_selected    = sel_bar,
      separator           = { fg = c.border, bg = c.bg_alt },
      separator_visible   = { fg = c.border, bg = c.bg_alt },
      separator_selected  = { fg = c.border, bg = c.bg },
      indicator_visible   = { fg = c.bg_alt, bg = c.bg_alt },
      indicator_selected  = { fg = c.accent, bg = c.bg },
      close_button        = dim_bar,
      close_button_visible = dim_bar,
      close_button_selected = { fg = c.accent, bg = c.bg },
      modified            = { fg = c.warn, bg = c.bg_alt },
      modified_visible    = { fg = c.warn, bg = c.bg_alt },
      modified_selected   = { fg = c.warn, bg = c.bg },
      tab                 = dim_bar,
      tab_selected        = { fg = c.accent, bg = c.bg },
      tab_close           = dim_bar,
      offset_separator    = { fg = c.border, bg = c.bg_alt },
    }
  end

  bufferline.setup({
    options = {
      mode                   = "buffers",
      numbers                = "ordinal",
      diagnostics            = "nvim_lsp",
      diagnostics_indicator  = function(count, level)
        local icon = level:match("error") and vim.fn.nr2char(0xf057) or vim.fn.nr2char(0xf071)
        return " " .. icon .. " " .. count
      end,
      show_buffer_close_icons = true,
      show_close_icon         = false,
      separator_style         = "thin",
      always_show_bufferline  = true,
      offsets = {
        { filetype = "NvimTree", text = "EXPLORER", highlight = "Directory", text_align = "left" },
      },
    },
    highlights = highlights,
  })
end

function M.reconfigure(c)
  setup_lualine(c and lualine_theme(c) or "auto")
  setup_bufferline(c)
end

-- =====================
-- FLOATING UI: telescope, cmp, which-key, indent guides
-- =====================

local function setup_telescope()
  local ok, telescope = pcall(require, "telescope")
  if not ok then return end
  telescope.setup({
    defaults = {
      sorting_strategy       = "ascending",
      selection_caret        = "▎ ",
      entry_prefix           = "  ",
      dynamic_preview_title  = true,
      results_title          = false,
      layout_config          = { prompt_position = "top", horizontal = { preview_width = 0.55 } },
      borderchars            = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
    },
  })
end

local function setup_cmp()
  local ok, cmp = pcall(require, "cmp")
  if not ok then return end
  cmp.setup({
    window = {
      completion = cmp.config.window.bordered({
        border       = "rounded",
        winhighlight = "Normal:Pmenu,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
      }),
      documentation = cmp.config.window.bordered({
        border       = "rounded",
        winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,Search:None",
      }),
    },
  })
end

local function setup_ibl()
  local ok, ibl = pcall(require, "ibl")
  if not ok then return end
  ibl.setup({
    indent = { char = "│" },
    scope  = { enabled = true, char = "┃", show_start = false, show_end = false },
    exclude = {
      filetypes = {
        "alpha", "NvimTree", "help", "toggleterm", "noice", "notify",
        "packer", "lazy", "Trouble", "spectre_panel",
      },
    },
  })
end

local function setup_whichkey()
  local ok, wk = pcall(require, "which-key")
  if not ok then return end

  if type(wk.add) == "function" then
    -- which-key v3
    wk.setup({
      preset = "modern",
      win    = { border = "rounded" },
      icons  = { mappings = false },
    })
    wk.add({
      { "<leader>h", group = "HUD" },
      { "<leader>p", group = "Palette" },
      { "<leader>n", group = "Notifications" },
      { "<leader>r", group = "Ruby / Rails" },
      { "<leader>s", group = "Split / Replace" },
      { "<leader>q", group = "Session" },
      { "<leader>f", group = "Find" },
    })
  else
    -- which-key v2
    wk.setup({ window = { border = "rounded" } })
    wk.register({
      ["<leader>h"] = { name = "HUD" },
      ["<leader>p"] = { name = "Palette" },
      ["<leader>n"] = { name = "Notifications" },
      ["<leader>r"] = { name = "Ruby / Rails" },
      ["<leader>s"] = { name = "Split / Replace" },
      ["<leader>q"] = { name = "Session" },
      ["<leader>f"] = { name = "Find" },
    })
  end
end

-- =====================
-- KEYMAPS
-- =====================

local function set_scheme(name)
  local ok = pcall(vim.cmd.colorscheme, name)
  if not ok then
    vim.notify("HUD: colorscheme missing: " .. name .. "\nCheck colors/" .. name .. ".lua", vim.log.levels.WARN)
    return
  end
  local f = io.open(vim.fn.stdpath("config") .. "/lua/theme.lua", "w")
  if f then
    f:write('vim.cmd.colorscheme("' .. name .. '")\n')
    f:close()
  end
end

local function setup_keymaps()
  vim.keymap.set("n", "<leader>hh", function()
    set_scheme(vim.g.colors_name == "batman" and "ironman" or "batman")
  end, { silent = true, desc = "Toggle Batman / Iron Man" })
  vim.keymap.set("n", "<leader>hb", function() set_scheme("batman") end,  { silent = true, desc = "Batman" })
  vim.keymap.set("n", "<leader>hi", function() set_scheme("ironman") end, { silent = true, desc = "Iron Man" })

  local function palette()
    local ok, builtin = pcall(require, "telescope.builtin")
    local ok2, themes = pcall(require, "telescope.themes")
    if ok and ok2 then
      builtin.commands(themes.get_dropdown({ previewer = false, prompt_title = "Command Palette" }))
    end
  end
  vim.keymap.set("n", "<leader>pp", palette, { desc = "Command palette" })
  vim.keymap.set("n", "<C-S-p>",    palette, { desc = "Command palette" })

  vim.keymap.set("n", "<leader>pk", function()
    local ok, builtin = pcall(require, "telescope.builtin")
    local ok2, themes = pcall(require, "telescope.themes")
    if ok and ok2 then
      builtin.keymaps(themes.get_dropdown({ previewer = false, prompt_title = "Keymaps" }))
    end
  end, { desc = "Search keymaps" })

  vim.keymap.set("n", "<leader>pc", function()
    local ok, builtin = pcall(require, "telescope.builtin")
    if ok then builtin.colorscheme({ enable_preview = true }) end
  end, { desc = "Colorscheme preview" })
end

-- =====================
-- ENTRY POINT
-- =====================

function M.setup()
  vim.o.pumblend = 8
  vim.opt.fillchars:append({
    eob = " ", vert = "│", horiz = "─",
    foldopen = "▾", foldclose = "▸", foldsep = " ",
  })

  setup_telescope()
  setup_cmp()
  setup_ibl()
  setup_whichkey()
  setup_keymaps()

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("HudColors", { clear = true }),
    callback = function()
      vim.schedule(function() M.reconfigure(P[vim.g.colors_name]) end)
    end,
  })
end

return M
