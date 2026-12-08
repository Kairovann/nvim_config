-- ============================================================
--  NEOVIM CONFIG
--  Languages: C, C++, Python, Ruby (Rails)
--  Drop this in: ~/.config/nvim/init.lua
--  Personal overrides: ~/.config/nvim/lua/custom.lua
-- ============================================================


-- =====================
-- BASIC SETTINGS
-- =====================

vim.g.mapleader = " "
vim.o.number         = true
vim.o.relativenumber = true
vim.o.cursorline     = true
vim.o.wrap           = false
vim.o.scrolloff      = 8
vim.o.sidescrolloff  = 8
vim.o.signcolumn     = "yes"
vim.o.termguicolors  = true
vim.o.updatetime     = 250
vim.o.timeoutlen     = 300
vim.o.splitbelow     = true
vim.o.splitright     = true
vim.o.mouse          = "a"

vim.opt.guicursor    = ""
vim.opt.tabstop      = 4
vim.opt.shiftwidth   = 4
vim.opt.expandtab    = true
vim.opt.smartindent  = true
vim.opt.undofile     = true
vim.opt.ignorecase   = true
vim.opt.smartcase    = true
vim.opt.hlsearch     = true
vim.opt.incsearch    = true
vim.opt.clipboard    = "unnamedplus"

pcall(function() vim.o.winborder = "rounded" end)

vim.o.foldcolumn     = "1"
vim.o.foldlevel      = 99
vim.o.foldlevelstart = 99
vim.o.foldenable     = true


-- =====================
-- PACKER BOOTSTRAP
-- =====================

local packer_ok, packer = pcall(require, 'packer')
if not packer_ok then
  vim.notify("Packer not found. Run: git clone --depth 1 https://github.com/wbthomason/packer.nvim ~/.local/share/nvim/site/pack/packer/start/packer.nvim", vim.log.levels.ERROR)
  return
end


-- =====================
-- PLUGINS
-- =====================

packer.startup(function(use)
-- ── Better folding ────────────────────────────────────────
  use 'kevinhwang91/promise-async'
  use 'kevinhwang91/nvim-ufo'

  -- ── your new plugins ──────────────────────────────────────
  use 'mg979/vim-visual-multi'
  use 'kylechui/nvim-surround'
  use 'nvim-pack/nvim-spectre'
  use 'folke/persistence.nvim'
  use 'gorbit99/codewindow.nvim'

  -- ── opencode.nvim ──────────────────────────────────────────
  use 'folke/snacks.nvim'
  use {
    'NickvanDyke/opencode.nvim',
    requires = { 'folke/snacks.nvim' },
    config = function()
      require('snacks').setup({ input = {}, picker = {}, terminal = {} })

      vim.g.opencode_opts = {}
      vim.o.autoread = true
      vim.keymap.set({ "n", "x" }, "<C-a>", function()
        require("opencode").ask("@this: ", { submit = true })
      end, { desc = "Ask opencode" })
    end,
  }

  use 'wbthomason/packer.nvim'
  use 'nvim-lua/plenary.nvim'
  use 'stevearc/dressing.nvim'

  -- ── Themes ───────────────────────────────────────────────
  use 'folke/tokyonight.nvim'
  use 'catppuccin/nvim'
  use 'rose-pine/neovim'
  use 'rebelot/kanagawa.nvim'
  use 'EdenEast/nightfox.nvim'

  -- ── LSP ─────────────────────────────────────────────────
  use 'neovim/nvim-lspconfig'

  -- ── Autocomplete & Snippets ──────────────────────────────
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-nvim-lsp'
  use 'hrsh7th/cmp-buffer'
  use 'hrsh7th/cmp-path'
  use 'hrsh7th/cmp-cmdline'
  use 'L3MON4D3/LuaSnip'
  use 'saadparwaiz1/cmp_luasnip'
  use 'rafamadriz/friendly-snippets'

  -- ── Autopairs ───────────────────────────────────────────
  use 'windwp/nvim-autopairs'

  -- ── Treesitter ───────────────────────────────────────────
  use { 'nvim-treesitter/nvim-treesitter', run = ':TSUpdate' }

  -- ── File Explorer ────────────────────────────────────────
  use { 'kyazdani42/nvim-tree.lua', requires = 'kyazdani42/nvim-web-devicons' }

  -- ── Bufferline ───────────────────────────────────────────
  use { 'akinsho/bufferline.nvim', requires = 'kyazdani42/nvim-web-devicons' }

  -- ── Statusline ───────────────────────────────────────────
  use { 'nvim-lualine/lualine.nvim', requires = 'kyazdani42/nvim-web-devicons' }

  -- ── Indent guides ────────────────────────────────────────
  use 'lukas-reineke/indent-blankline.nvim'

  -- ── Git signs ────────────────────────────────────────────
  use 'lewis6991/gitsigns.nvim'

  -- ── Fuzzy finder ─────────────────────────────────────────
  use { 'nvim-telescope/telescope.nvim', requires = 'nvim-lua/plenary.nvim' }

  -- ── Comment toggle ───────────────────────────────────────
  use 'numToStr/Comment.nvim'

  -- ── Messages / cmdline / notifications ───────────────────
  use 'rcarriga/nvim-notify'
  use 'MunifTanjim/nui.nvim'
  use 'folke/noice.nvim'

  -- ── Dashboard ─────────────────────────────────────────────
  use 'goolord/alpha-nvim'

  -- ── Winbar breadcrumbs ────────────────────────────────────
  use 'SmiteshP/nvim-navic'
  use { 'utilyre/barbecue.nvim', tag = '*' }

  -- ── Scrollbar ─────────────────────────────────────────────
  use 'lewis6991/satellite.nvim'

  -- ── Smooth scrolling ──────────────────────────────────────
  use 'karb94/neoscroll.nvim'

  -- ── Keybinding hints ──────────────────────────────────────
  use 'folke/which-key.nvim'

  -- ── Floating terminal ─────────────────────────────────────
  use 'akinsho/toggleterm.nvim'

  -- ── Rails navigation (:A, :Emodel, :Econtroller, gf) ──────
  use 'tpope/vim-rails'

end)


-- =====================
-- HELPER
-- =====================

local function safe(mod)
  local ok, m = pcall(require, mod)
  if not ok then
    vim.notify("Failed to load: " .. mod, vim.log.levels.WARN)
    return nil
  end
  return m
end


-- =====================
-- DRESSING
-- =====================

local dressing = safe('dressing')
if dressing then
  dressing.setup {
    input   = { enabled = true },
    select  = { enabled = true },
    cmdline = { enabled = false },
  }
end


-- =====================
-- NOTIFY + NOICE
-- =====================

local notify = safe('notify')
if notify then
  notify.setup { background_colour = "#000000" }
  vim.notify = notify
end

local noice = safe('noice')
if noice then
  noice.setup {
    lsp = {
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"]                 = true,
        ["cmp.entry.get_documentation"]                   = true,
      },
    },
    presets = {
      bottom_search        = true,
      command_palette      = true,
      long_message_to_split = true,
      inc_rename           = false,
      lsp_doc_border       = true,
    },
  }
end


-- =====================
-- ALPHA (startup dashboard)
-- =====================

local alpha = safe('alpha')
if alpha then
  local dashboard = require('alpha.themes.dashboard')

  dashboard.section.header.val = {
    "                                                     ",
    "  ███╗   ██╗██╗   ██╗██╗███╗   ███╗ ",
    "  ████╗  ██║██║   ██║██║████╗ ████║ ",
    "  ██╔██╗ ██║██║   ██║██║██╔████╔██║ ",
    "  ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
    "  ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
    "  ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
    "                                                     ",
  }

  dashboard.section.buttons.val = {
    dashboard.button("f", "  Find file",    ":Telescope find_files<CR>"),
    dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
    dashboard.button("g", "  Live grep",    ":Telescope live_grep<CR>"),
    dashboard.button("e", "  New file",     ":ene<CR>"),
    dashboard.button("q", "  Quit",         ":qa<CR>"),
  }

  alpha.setup(dashboard.opts)
end


-- =====================
-- WHICH-KEY
-- =====================

local whichkey = safe('which-key')
if whichkey then
  whichkey.setup {}
end


-- =====================
-- AUTOPAIRS
-- =====================

local autopairs = safe('nvim-autopairs')
if autopairs then
  autopairs.setup { check_ts = true }
end


-- =====================
-- COMMENT
-- =====================

local comment = safe('Comment')
if comment then
  comment.setup()
end


-- =====================
-- INDENT GUIDES
-- =====================

local ibl = safe('ibl')
if ibl then
  ibl.setup {
    indent = { char = "│" },
    scope  = { enabled = true, show_start = true },
  }
end


-- =====================
-- GIT SIGNS
-- =====================

local gitsigns = safe('gitsigns')
if gitsigns then
  gitsigns.setup {
    signs = {
      add          = { text = '│' },
      change       = { text = '│' },
      delete       = { text = '_' },
      topdelete    = { text = '‾' },
      changedelete = { text = '~' },
    },
    current_line_blame      = true,
    current_line_blame_opts = { delay = 500 },
  }
end


-- =====================
-- NVIM TREE
-- =====================

local nvimtree = safe('nvim-tree')
if nvimtree then
  nvimtree.setup {
    view = { width = 30, side = 'left' },
    renderer = {
      group_empty   = true,
      highlight_git = true,
      icons = {
        show = { file = true, folder = true, folder_arrow = true, git = true },
      },
    },
    git     = { enable = true, ignore = false },
    actions = { open_file = { quit_on_open = true } },
    filters = { dotfiles = false },
  }
end


-- =====================
-- BUFFERLINE
-- =====================

local bufferline = safe('bufferline')
if bufferline then
  bufferline.setup {
    options = {
      mode                   = "buffers",
      numbers                = "ordinal",
      diagnostics            = "nvim_lsp",
      diagnostics_indicator  = function(count, level)
        local icon = level:match("error") and " " or " "
        return " " .. icon .. count
      end,
      show_buffer_icons       = true,
      show_buffer_close_icons = true,
      show_close_icon         = true,
      separator_style         = "thin",
      always_show_bufferline  = true,
      offsets = {
        {
          filetype   = "NvimTree",
          text       = "  Explorer",
          highlight  = "Directory",
          text_align = "left",
        }
      },
    }
  }
end


-- =====================
-- LUALINE
-- =====================

local lualine = safe('lualine')
if lualine then
  lualine.setup {
    options = {
      theme                = 'auto',
      component_separators = { left = '', right = '' },
      section_separators   = { left = '', right = '' },
      globalstatus         = true,
    },
    sections = {
      lualine_a = { 'mode' },
      lualine_b = { 'branch', 'diff' },
      lualine_c = { { 'filename', path = 1 } },
      lualine_x = {
        { 'diagnostics', sources = { 'nvim_lsp' },
          symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' } },
        'encoding',
        'filetype',
      },
      lualine_y = { 'progress' },
      lualine_z = { 'location' },
    },
    inactive_sections = {
      lualine_c = { 'filename' },
      lualine_x = { 'location' },
    },
  }
end


-- =====================
-- NAVIC + BARBECUE
-- =====================

local navic = safe('nvim-navic')

local barbecue = safe('barbecue')
if barbecue then
  barbecue.setup {
    create_autocmd = true,
    theme           = 'auto',
  }
end


-- =====================
-- SATELLITE
-- =====================

local satellite = safe('satellite')
if satellite then
  satellite.setup {
    current_only = false,
    winblend     = 0,
    handlers = {
      cursor     = { enable = true },
      search     = { enable = true },
      diagnostic = { enable = true },
      gitsigns   = { enable = true },
    },
  }
end


-- =====================
-- NEOSCROLL
-- =====================

local neoscroll = safe('neoscroll')
if neoscroll then
  neoscroll.setup {
    mappings = { 'zt', 'zz', 'zb', '<C-f>', '<C-b>' },
  }
end


-- =====================
-- TOGGLETERM
-- =====================

local toggleterm = safe('toggleterm')
if toggleterm then
  toggleterm.setup {
    open_mapping = [[<C-\>]],
    direction    = 'float',
    float_opts   = { border = 'rounded' },
  }
end


-- =====================
-- UFO (folding)
-- =====================

local ufo = safe('ufo')
if ufo then
  ufo.setup {
    provider_selector = function(_, _, _)
      return { 'treesitter', 'indent' }
    end,
  }
end


-- =====================
-- TELESCOPE
-- =====================

local telescope = safe('telescope')
if telescope then
  telescope.setup {
    defaults = {
      prompt_prefix        = "  ",
      selection_caret      = " ",
      layout_config        = { horizontal = { preview_width = 0.55 } },
      file_ignore_patterns = { "node_modules", ".git/" },
      borderchars          = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
    },
  }
end


-- =====================
-- TREESITTER
-- =====================

local ts = safe('nvim-treesitter.configs')
if ts then
  ts.setup {
    ensure_installed = {
      "c", "cpp", "lua", "python",
      "json", "yaml", "markdown", "bash",
      "ruby", "embedded_template", "html", "css", "javascript",
    },
    highlight = {
      enable                            = true,
      additional_vim_regex_highlighting = false,
    },
    indent                = { enable = true },
    incremental_selection = {
      enable  = true,
      keymaps = {
        init_selection    = "gnn",
        node_incremental  = "grn",
        scope_incremental = "grc",
        node_decremental  = "grm",
      },
    },
    autopairs = { enable = true },
  }
end


-- =====================
-- NVIM-CMP
-- =====================

local cmp     = safe('cmp')
local luasnip = safe('luasnip')

if cmp and luasnip then
  local snip_loader = safe('luasnip.loaders.from_vscode')
  if snip_loader then snip_loader.lazy_load() end

  cmp.setup {
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },
    window = {
      completion    = cmp.config.window.bordered(),
      documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert {
      ['<C-d>']     = cmp.mapping.scroll_docs(-4),
      ['<C-f>']     = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>']     = cmp.mapping.abort(),
      ['<CR>']      = cmp.mapping.confirm({ select = true }),
      ['<Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<S-Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { 'i', 's' }),
    },
    sources = cmp.config.sources({
      { name = 'nvim_lsp', priority = 1000 },
      { name = 'luasnip',  priority = 750  },
      { name = 'buffer',   priority = 500  },
      { name = 'path',     priority = 250  },
    }),
    formatting = {
      format = function(entry, vim_item)
        local kind_icons = {
          Text          = "", Method        = "󰆧", Function     = "󰊕",
          Constructor   = "", Field         = "󰇽", Variable     = "󰂡",
          Class         = "󰠱", Interface    = "", Module       = "",
          Property      = "󰜢", Unit         = "", Value        = "󰎠",
          Enum          = "", Keyword       = "󰌋", Snippet      = "",
          Color         = "󰏘", File         = "󰈙", Reference    = "",
          Folder        = "󰉋", EnumMember   = "", Constant     = "󰏿",
          Struct        = "", Event         = "", Operator     = "󰆕",
          TypeParameter = "󰅲",
        }
        vim_item.kind = string.format('%s %s', kind_icons[vim_item.kind] or "", vim_item.kind)
        vim_item.menu = ({
          nvim_lsp = "[LSP]",
          luasnip  = "[Snip]",
          buffer   = "[Buf]",
          path     = "[Path]",
        })[entry.source.name]
        return vim_item
      end,
    },
  }

  local ap = safe('nvim-autopairs.completion.cmp')
  if ap then
    cmp.event:on('confirm_done', ap.on_confirm_done())
  end
end


-- =====================
-- LSP
-- =====================

local lspconfig = safe('lspconfig')
local cmp_lsp   = safe('cmp_nvim_lsp')

if lspconfig and cmp_lsp then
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

    if navic and client.server_capabilities.documentSymbolProvider then
      navic.attach(client, bufnr)
    end
  end

  lspconfig.clangd.setup {
    on_attach    = on_attach,
    capabilities = capabilities,
    cmd = {
      "clangd",
      "--background-index",
      "--fallback-style=LLVM",
      "--all-scopes-completion",
      "--header-insertion=iwyu",
    },
    filetypes = { "c", "cpp", "objc", "objcpp" },
    root_dir  = lspconfig.util.root_pattern(
      "compile_commands.json", "compile_flags.txt", ".git"
    ),
  }

  lspconfig.pyright.setup {
    on_attach    = on_attach,
    capabilities = capabilities,
    filetypes    = { "python" },
    root_dir     = lspconfig.util.root_pattern(
      "pyproject.toml", "setup.py", "requirements.txt", ".git"
    ),
  }

  vim.diagnostic.config({
    virtual_text     = { prefix = "●" },
    signs            = true,
    underline        = true,
    update_in_insert = false,
    severity_sort    = true,
    float = {
      border    = "rounded",
      source    = "always",
      focusable = false,
    },
  })

  vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
      vim.diagnostic.open_float(nil, { focusable = false })
    end,
  })
end


-- =====================
-- KEYBINDINGS
-- =====================

local map  = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

map('n', '<Space>e',  ':NvimTreeToggle<CR>', opts)

map('n', '<Tab>',    ':BufferLineCycleNext<CR>', opts)
map('n', '<S-Tab>',  ':BufferLineCyclePrev<CR>', opts)
map('n', '<Space>x', ':bdelete<CR>',             opts)

for i = 1, 9 do
  map('n', '<Space>' .. i, ':BufferLineGoToBuffer ' .. i .. '<CR>', opts)
end

map('n', '<Space>ff', ':Telescope find_files<CR>',  opts)
map('n', '<Space>fg', ':Telescope live_grep<CR>',   opts)
map('n', '<Space>fb', ':Telescope buffers<CR>',     opts)
map('n', '<Space>fh', ':Telescope help_tags<CR>',   opts)
map('n', '<Space>fr', ':Telescope oldfiles<CR>',    opts)

map('n', '<Space>sv', ':vsplit<CR>', opts)
map('n', '<Space>sh', ':split<CR>',  opts)

map('n', '<C-h>', '<C-w>h', opts)
map('n', '<C-j>', '<C-w>j', opts)
map('n', '<C-k>', '<C-w>k', opts)
map('n', '<C-l>', '<C-w>l', opts)

map('n', '<C-Left>',  ':vertical resize -2<CR>', opts)
map('n', '<C-Right>', ':vertical resize +2<CR>',  opts)
map('n', '<C-Up>',    ':resize +2<CR>',           opts)
map('n', '<C-Down>',  ':resize -2<CR>',           opts)

map('v', 'J', ":m '>+1<CR>gv=gv", opts)
map('v', 'K', ":m '<-2<CR>gv=gv", opts)

map('n', '<C-d>', '<C-d>zz', opts)
map('n', '<C-u>', '<C-u>zz', opts)
map('n', 'n',     'nzzzv',   opts)
map('n', 'N',     'Nzzzv',   opts)

map('n', '<Esc>', ':nohlsearch<CR>', opts)

map('n', '<Space>w', ':w<CR>', opts)

map('n', '<Space>lf', ':lua vim.lsp.buf.format()<CR>', opts)

map('n', '<Space>tw', ':set wrap!<CR>', opts)

map('n', '<Space>tn', ':set relativenumber!<CR>', opts)

map('n', '<Space>gb', ':Gitsigns toggle_current_line_blame<CR>', opts)

map('n', '<Space>ft', ':ToggleTerm<CR>', opts)

map('n', 'zR', ":lua require('ufo').openAllFolds()<CR>",  opts)
map('n', 'zM', ":lua require('ufo').closeAllFolds()<CR>", opts)


-- =====================
-- DEFAULT THEME
-- =====================

pcall(vim.cmd.colorscheme, "tokyonight-night")


-- =====================
-- LOAD custom.lua
-- =====================

local custom_ok, custom_err = pcall(function()
  local path = vim.fn.stdpath('config') .. '/lua/custom.lua'
  if vim.fn.filereadable(path) == 1 then
    dofile(path)
  end
end)

if not custom_ok then
  vim.notify("custom.lua error: " .. tostring(custom_err), vim.log.levels.WARN)
end
