-- ============================================================
--  custom.lua — personal overrides
--  Location: ~/.config/nvim/lua/custom.lua
--  Edit freely. init.lua loads this at the end.
--  init.lua will never touch this file.
-- ============================================================


-- =====================
-- THEME PICKER — <Space>t
-- Opens a menu, pick a theme, persists after restart.
-- =====================

vim.keymap.set("n", "<Space>t", function()
  local themes = {
    "batman",
    "ironman",
    "tokyonight-night",
    "tokyonight-storm",
    "tokyonight-moon",
    "tokyonight-day",
    "catppuccin-mocha",
    "catppuccin-macchiato",
    "catppuccin-frappe",
    "catppuccin-latte",
    "rose-pine",
    "rose-pine-moon",
    "rose-pine-dawn",
    "kanagawa-wave",
    "kanagawa-dragon",
    "kanagawa-lotus",
    "nightfox",
    "dayfox",
    "dawnfox",
    "duskfox",
    "nordfox",
    "terafox",
    "carbonfox",
  }

  vim.ui.select(themes, { prompt = "Select theme:" }, function(choice)
    if not choice then return end

    local ok, err = pcall(vim.cmd.colorscheme, choice)
    if not ok then
      vim.notify("Theme not installed: " .. choice .. "\nRun :PackerSync first.", vim.log.levels.WARN)
      return
    end

    -- Persist selection across restarts
    local theme_file = vim.fn.stdpath("config") .. "/lua/theme.lua"
    local f = io.open(theme_file, "w")
    if f then
      f:write('vim.cmd.colorscheme("' .. choice .. '")\n')
      f:close()
    end
  end)
end, { silent = true, desc = "Pick theme" })

-- HUD layer (Batman / Iron Man). Must run before the saved theme loads.
local hud_ok, hud = pcall(require, "hud")
if hud_ok then hud.setup() end

-- Load last selected theme
pcall(dofile, vim.fn.stdpath("config") .. "/lua/theme.lua")


-- =====================
-- TRANSPARENCY
-- Toggle with <Space>tt. Persists across restarts. Works on top of any theme.
-- =====================

local tr_file = vim.fn.stdpath("data") .. "/transparent"
local transparent = false

do
  local f = io.open(tr_file, "r")
  if f then
    transparent = f:read("*a"):match("1") ~= nil
    f:close()
  end
end

local exact = {
  Normal = true, NormalNC = true, NormalFloat = true, FloatBorder = true,
  FloatTitle = true, SignColumn = true, EndOfBuffer = true, LineNr = true,
  FoldColumn = true, WinSeparator = true, VertSplit = true,
  StatusLine = true, StatusLineNC = true, TabLine = true, TabLineFill = true,
  MsgArea = true, WinBar = true, WinBarNC = true,
}

local prefixes = {
  "NvimTree", "lualine_", "BufferLine", "Telescope",
  "Barbecue", "barbecue_", "Alpha", "Noice", "WhichKey",
}

local function clear_bg()
  for name in pairs(vim.api.nvim_get_hl(0, {})) do
    local hit = exact[name]
    if not hit then
      for _, p in ipairs(prefixes) do
        if name:sub(1, #p) == p then hit = true break end
      end
    end
    if hit and not name:find("Selection") then
      local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
      hl.bg = nil
      hl.ctermbg = nil
      vim.api.nvim_set_hl(0, name, hl)
    end
  end
end

-- Re-apply after every colorscheme load (scheduled so it runs after the HUD layer)
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    if transparent then vim.schedule(clear_bg) end
  end,
})

if transparent then vim.schedule(clear_bg) end

vim.keymap.set("n", "<Space>tt", function()
  transparent = not transparent

  local f = io.open(tr_file, "w")
  if f then
    f:write(transparent and "1" or "0")
    f:close()
  end

  if transparent then
    clear_bg()
  else
    pcall(vim.cmd.colorscheme, vim.g.colors_name)
  end

  local ok, lualine = pcall(require, "lualine")
  if ok then lualine.refresh() end

  vim.notify("Transparency: " .. (transparent and "ON" or "OFF"))
end, { silent = true, desc = "Toggle transparency" })

-- =====================
-- YOUR STUFF BELOW
-- =====================

-- Example: change tab size
-- vim.opt.tabstop    = 2
-- vim.opt.shiftwidth = 2

-- Example: add a keymap
-- vim.keymap.set("n", "<leader>q", ":q<CR>", { silent = true })

-- Example: open terminal
-- vim.keymap.set("n", "<leader>t", ":terminal<CR>", { silent = true })

-- Example: disable git blame
-- require('gitsigns').setup({ current_line_blame = false })

-- Example: set colorcolumn
-- vim.opt.colorcolumn = "100"


-- =====================
-- NOTIFICATION DISMISS + HISTORY
-- Instantly cut a notification, or browse past ones in a split.
-- =====================

-- Dismiss whatever notification is currently on screen
vim.keymap.set("n", "<leader>nx", function()
  local ok, notify = pcall(require, "notify")
  if ok then
    notify.dismiss({ silent = true, pending = true })
  end
end, { silent = true, desc = "Dismiss notification(s)" })

-- Open notification history in a split (acts as your sidebar)
vim.keymap.set("n", "<leader>nh", function()
  vim.cmd("Noice history")
end, { silent = true, desc = "Notification history" })


-- =====================
-- FLOATING TERMINAL (toggleterm)
-- One key opens/closes a floating terminal, centered like a VSCode panel.
-- =====================

local tt_ok, toggleterm = pcall(require, "toggleterm")
if tt_ok then
  toggleterm.setup({
    direction  = "float",
    float_opts = { border = "curved" },
  })
end

vim.keymap.set("n", "<C-\\>", "<cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal" })
vim.keymap.set("t", "<C-\\>", "<C-\\><C-n><cmd>ToggleTerm<CR>", { desc = "Toggle floating terminal" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })


-- =====================
-- VSCODE-STYLE KEYMAPS
-- =====================

vim.keymap.set("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Quick open" })
vim.keymap.set("n", "<C-S-f>", "<cmd>Telescope live_grep<CR>", { desc = "Search in files" })
vim.keymap.set("n", "<C-b>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle sidebar" })
vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>w<CR>", { desc = "Save file" })

-- Auto-open file explorer on startup, unless a file was passed on the command line
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    if vim.fn.argc() == 0 then
      local nt_ok, nt_api = pcall(require, "nvim-tree.api")
      if nt_ok then
        nt_api.tree.open()
      end
    end
  end,
})


local surround_ok, surround = pcall(require, "nvim-surround")
if surround_ok then
  surround.setup({})
end
-- ys{motion}{char} add surround   e.g. ysiw" wraps word in quotes
-- cs{old}{new}     change surround e.g. cs"' quotes -> single quotes
-- ds{char}         delete surround e.g. ds"

local spectre_ok, spectre = pcall(require, "spectre")
if spectre_ok then
  spectre.setup({})
  vim.keymap.set("n", "<leader>sr", function() spectre.open() end,
    { desc = "Search & replace (project-wide)" })
  vim.keymap.set("n", "<leader>sw", function() spectre.open_visual({ select_word = true }) end,
    { desc = "Search & replace word under cursor" })
end


local persist_ok, persistence = pcall(require, "persistence")
if persist_ok then
  persistence.setup({})
  vim.keymap.set("n", "<leader>qs", function() persistence.load() end,
    { desc = "Restore session for this dir" })
  vim.keymap.set("n", "<leader>ql", function() persistence.load({ last = true }) end,
    { desc = "Restore last session" })
  vim.keymap.set("n", "<leader>qd", function() persistence.stop() end,
    { desc = "Don't save session on exit" })
end



-- Sharper diagnostic gutter signs
local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

-- Real minimap
local cw_ok, codewindow = pcall(require, "codewindow")
if cw_ok then
  codewindow.setup({ minimap_width = 10, auto_enable = false })
  vim.keymap.set("n", "<leader>mm", codewindow.toggle_minimap, { desc = "Toggle minimap" })
end




-- =====================
-- WEB LSP: HTML, CSS, JAVASCRIPT/TYPESCRIPT (new vim.lsp.config API)
-- =====================

local cmp_ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")

if cmp_ok then
  local capabilities = cmp_lsp.default_capabilities()

  local on_attach = function(client, bufnr)
    local o = { buffer = bufnr, silent = true }
    vim.keymap.set("n", "K",          vim.lsp.buf.hover,          o)
    vim.keymap.set("n", "gd",         vim.lsp.buf.definition,     o)
    vim.keymap.set("n", "gr",         vim.lsp.buf.references,     o)
    vim.keymap.set("n", "gi",         vim.lsp.buf.implementation, o)
    vim.keymap.set("n", "<C-k>",      vim.lsp.buf.signature_help, o)
    vim.keymap.set("i", "<C-k>",      vim.lsp.buf.signature_help, o)
    vim.keymap.set("n", "<F2>",       vim.lsp.buf.rename,         o)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action,    o)
    vim.keymap.set("n", "[d",         vim.diagnostic.goto_prev,   o)
    vim.keymap.set("n", "]d",         vim.diagnostic.goto_next,   o)
  end

  vim.lsp.config("html", {
    capabilities = capabilities,
    on_attach    = on_attach,
    filetypes    = { "html" },
  })
  vim.lsp.enable("html")

  vim.lsp.config("cssls", {
    capabilities = capabilities,
    on_attach    = on_attach,
    filetypes    = { "css", "scss", "less" },
  })
  vim.lsp.enable("cssls")

  vim.lsp.config("ts_ls", {
    capabilities = capabilities,
    on_attach    = on_attach,
    filetypes    = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
  })
  vim.lsp.enable("ts_ls")

  -- Ruby: requires `gem install ruby-lsp`
  vim.lsp.config("ruby_lsp", {
    capabilities = capabilities,
    on_attach    = on_attach,
    filetypes    = { "ruby" },
    root_markers = { "Gemfile", ".git" },
  })
  vim.lsp.enable("ruby_lsp")
end



-- Reposition notifications to bottom-right
local notify_pos_ok, notify_mod = pcall(require, "notify")
if notify_pos_ok then
  notify_mod.setup({
    background_colour = "#000000",
    top_down = false,
  })
end


-- =====================
-- RUBY / RAILS
-- Requires: gem install ruby-lsp   (and :PackerSync, :TSInstall ruby embedded_template)
-- =====================

-- Ruby convention is 2 spaces
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "ruby", "eruby", "yaml" },
  callback = function()
    vim.opt_local.tabstop     = 2
    vim.opt_local.shiftwidth  = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- ERB files use the embedded_template treesitter parser
pcall(vim.treesitter.language.register, "embedded_template", "eruby")

-- Treesitter indent is unreliable for Ruby; use Vim's built-in Ruby indent instead
local ts_cfg_ok, ts_cfg = pcall(require, "nvim-treesitter.configs")
if ts_cfg_ok then
  ts_cfg.setup({
    indent    = { enable = true, disable = { "ruby" } },
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = { "ruby" },
    },
  })
end

-- Run things in the floating terminal
local function term_exec(cmd)
  local ok, tt = pcall(require, "toggleterm")
  if ok then tt.exec(cmd) end
end

vim.keymap.set("n", "<leader>rr", function()
  term_exec("ruby " .. vim.fn.shellescape(vim.fn.expand("%:p")))
end, { desc = "Run current Ruby file" })

vim.keymap.set("n", "<leader>rs", function() term_exec("bin/rails server") end,
  { desc = "Rails server" })
vim.keymap.set("n", "<leader>rc", function() term_exec("bin/rails console") end,
  { desc = "Rails console" })
vim.keymap.set("n", "<leader>rt", function() term_exec("bin/rails test") end,
  { desc = "Rails test" })


-- =====================
-- RANDOM ASCII ART DASHBOARD
-- Art lives in ~/.config/nvim/ascii/*.txt (one file = one art).
-- Add, delete or edit files there; no code changes needed.
-- Loader: ~/.config/nvim/lua/ascii_header.lua
-- =====================

pcall(function() require("ascii_header").apply() end)
