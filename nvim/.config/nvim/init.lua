-- config for nvim 0.12 --

---------------------
------ Options ------
---------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- UI
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes:1"
vim.o.wrap = false
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.laststatus = 3
vim.o.breakindent = true
vim.o.linebreak = true
vim.o.list = true
vim.o.listchars = "tab:  ,leadtab:▏ ,trail:·,extends:…,precedes:…"
vim.o.fillchars = "eob: "
vim.o.mouse = "a"
vim.opt.diffopt:append("vertical")

-- status line
function _G.FileIcon() return require("mini.icons").get("filetype", vim.bo.filetype) or "" end

local mode_letters = { n = "N", i = "I", v = "V", V = "V", ["\22"] = "V", s = "S", S = "S", ["\19"] = "S", R = "R", c = "C", t = "T" }
local mode_hl = { N = "Normal", I = "Insert", V = "Visual", R = "Replace", C = "Command" }
function _G.ModeLetter()
  local m = mode_letters[vim.api.nvim_get_mode().mode:sub(1, 1)] or "?"
  return "%#ModeLetter" .. (mode_hl[m] or "Other") .. "# " .. m .. " %*"
end

vim.o.statusline =
  " %{v:lua.FileIcon()} %f %m %= %{%v:lua.vim.ui.progress_status()%}  %{get(b:,'gitsigns_head','')}  %{%v:lua.vim.diagnostic.status()%}  %l,%c  %{%v:lua.ModeLetter()%} "

-- search
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.grepprg = "rg --vimgrep --smart-case"

-- indentation
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2

-- folds
vim.o.foldlevelstart = 99 -- files open fully unfolded
vim.o.foldtext = ""

-- timing
vim.o.updatetime = 250
vim.o.timeoutlen = 400

-- files / persistence
vim.o.undofile = true
-- vim.o.swapfile = true
vim.o.writebackup = false

-- system clipboard
vim.schedule(function() vim.o.clipboard = "unnamedplus" end)

-- splits keep context stable
vim.o.splitkeep = "screen"

-- floating windows / popup menu
vim.o.pumheight = 8
vim.o.pumblend = 5
vim.o.winblend = 5
vim.o.winborder = "single"

-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("vim._core.ui2").enable()

vim.diagnostic.config({
  virtual_text = { current_line = true },
})

-- edit open/closing stuff at the same time for lsps that support it
vim.lsp.linked_editing_range.enable(true)

---------------------
------ Plugins ------
---------------------
vim.pack.add({
  "https://github.com/catppuccin/nvim",
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/NeogitOrg/neogit",
  "https://github.com/esmuellert/codediff.nvim",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/nvim-neo-tree/neo-tree.nvim",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
  "https://github.com/b0o/SchemaStore.nvim",
})

vim.cmd("packadd nvim.undotree")

require("catppuccin").setup({
  auto_integrations = true,
  no_italic = true,
  term_colors = true,
  custom_highlights = function(c)
    return {
      ["@type"] = { fg = c.text },
      ["@type.builtin"] = { fg = c.text },
      ["@module"] = { fg = c.text },
      ModeLetterNormal = { fg = c.blue, bg = c.mantle },
      ModeLetterInsert = { fg = c.red, bg = c.mantle },
      ModeLetterVisual = { fg = c.lavender, bg = c.mantle },
      ModeLetterCommand = { fg = c.peach, bg = c.mantle },
    }
  end,
})
vim.cmd.colorscheme("catppuccin-macchiato")

local icons = require("mini.icons")
icons.setup()
icons.mock_nvim_web_devicons()
icons.tweak_lsp_kind()

local misc = require("mini.misc")
misc.setup()
misc.setup_auto_root()
misc.setup_termbg_sync()
misc.setup_restore_cursor()

require("mini.move").setup()
require("mini.pairs").setup()

local extra = require("mini.extra")
local ai = require("mini.ai")

local spec_ts = ai.gen_spec.treesitter
local extra_ai = extra.gen_ai_spec

ai.setup({
  custom_textobjects = {
    f = spec_ts({ a = "@function.outer", i = "@function.inner" }),
    c = spec_ts({ a = "@class.outer", i = "@class.inner" }),
    a = spec_ts({ a = "@parameter.outer", i = "@parameter.inner" }),
    g = extra_ai.buffer(),
    i = extra_ai.indent(),
    D = extra_ai.diagnostic(),
    N = extra_ai.number(),
  },
})

require("mini.surround").setup()
require("mini.cursorword").setup()
require("mini.bracketed").setup({
  comment = { suffix = "" }, -- no [c ]c [C ]C
  diagnostic = { suffix = "" },
  multicursor = { suffix = "" },
})

local clue = require("mini.clue")
clue.setup({
  triggers = {
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },
    { mode = "n", keys = "\\" },
    { mode = "n", keys = "g" },
    { mode = "x", keys = "g" },
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },
    { mode = "n", keys = "z" },
    { mode = "x", keys = "z" },
    { mode = "n", keys = "<C-w>" },
    { mode = "n", keys = '"' },
    { mode = "n", keys = "'" },
    { mode = "n", keys = "`" },
    { mode = "i", keys = "<C-r>" },
  },
  clues = {
    clue.gen_clues.g(),
    clue.gen_clues.z(),
    clue.gen_clues.windows(),
    clue.gen_clues.square_brackets(),
    clue.gen_clues.marks(),
    clue.gen_clues.registers(),
    clue.gen_clues.builtin_completion(),
    { mode = "n", keys = "<Leader>f", desc = "+find" },
    { mode = "n", keys = "<Leader>g", desc = "+git" },
    { mode = "n", keys = "<Leader>h", desc = "+hunks" },
    { mode = "n", keys = "<Leader>c", desc = "+code" },
    { mode = "n", keys = "<Leader>b", desc = "+buffer" },
  },
  window = { delay = 400 },
})

-- # treesitter
require("nvim-treesitter").install({
  "bash",
  "cpp",
  "css",
  "diff",
  "dockerfile",
  "gitignore",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "gotmpl",
  "gitcommit",
  "git_rebase",
  "git_config",
  "html",
  "htmldjango",
  "java",
  "javascript",
  "jsdoc",
  "json",
  "make",
  "python",
  "regex",
  "ruby",
  "sql",
  "toml",
  "tsx",
  "typescript",
  "yaml",
})
require("nvim-treesitter").update()
require("nvim-treesitter-textobjects").setup()

-- # LSPs
require("mason").setup({ PATH = "append" })
require("mason-lspconfig").setup({
  ensure_installed = {
    "ty",
    "ruff",
    "djlsp",
    "gopls",
    "lua_ls",
    "html",
    "cssls",
    "jsonls",
    "yamlls",
    "tsc",
    "eslint",
    "emmet_language_server",
  },
})
require("mason-tool-installer").setup({
  ensure_installed = {
    "stylua",
    "djlint",
    "prettierd",
    "goimports",
    "gofumpt",
  },
})

local prettier = { "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
  formatters_by_ft = {
    python = { "ruff_format", "ruff_organize_imports" },
    htmldjango = { "djlint" },
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    css = prettier,
    json = prettier,
    yaml = prettier,
    lua = { "stylua" },
    go = { "goimports", "gofumpt" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
})

-- # fuzzy finder
require("fzf-lua").setup()
require("fzf-lua").register_ui_select()

-- # git
require("gitsigns").setup()
require("neogit").setup({
  integrations = { codediff = true },
  diff_viewer = "codediff",
  graph_style = "kitty",
})

-- neo-tree
require("neo-tree").setup({
  close_if_last_window = true,
  filesystem = {
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
  },
  event_handlers = {
    {
      event = "file_opened",
      handler = function() require("neo-tree.command").execute({ action = "close" }) end,
    },
  },
})

-- blink
require("blink.cmp").setup({
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 1250 },
  },
  signature = { enabled = true },
  sources = {
    default = { "lsp", "path", "snippets" },
  },
})

---------------------
------ Keymaps ------
---------------------
-- buffers
vim.keymap.set("n", "<leader>bd", "<cmd>bd<cr>", { desc = "Close buffer" })

-- finders and pickers
local fzf = require("fzf-lua")
vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>f.", fzf.resume, { desc = "Resume" })
vim.keymap.set("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "Document symbols" })
vim.keymap.set("n", "<leader><leader>", fzf.lsp_live_workspace_symbols, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>fw", fzf.grep_cword, { desc = "Grep word" })

-- git
local gs = require("gitsigns")
vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Neogit" })
vim.keymap.set("n", "<leader>gc", "<cmd>Neogit commit<cr>", { desc = "Neogit commit" })
vim.keymap.set("n", "<leader>gb", gs.blame, { desc = "Blame file" })
vim.keymap.set("n", "]h", function() gs.nav_hunk("next") end, { desc = "Next hunk" })
vim.keymap.set("n", "[h", function() gs.nav_hunk("prev") end, { desc = "Prev hunk" })
vim.keymap.set("n", "<leader>hs", gs.stage_hunk, { desc = "Stage/unstage hunk" })
vim.keymap.set("n", "<leader>hr", gs.reset_hunk, { desc = "Reset hunk" })
vim.keymap.set("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Stage lines" })
vim.keymap.set("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Reset lines" })
vim.keymap.set("n", "<leader>hp", gs.preview_hunk_inline, { desc = "Preview hunk" })
vim.keymap.set({ "o", "x" }, "ih", gs.select_hunk, { desc = "Hunk" })

-- lsp
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Definition" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Declaration" })
vim.keymap.set({ "n", "v" }, "<leader>cf", function() require("conform").format({ async = true, lsp_format = "fallback" }) end, { desc = "Format" })

--toggles
vim.keymap.set("n", "\\w", "<cmd>setlocal wrap!<cr>", { desc = "Toggle line wrap" })
vim.keymap.set("n", "\\u", "<cmd>Undotree<cr>", { desc = "Toggle Undotree" })
vim.keymap.set("n", "\\e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file tree" })
vim.keymap.set("n", "\\b", function() require("gitsigns").blame_line({ full = true }) end, { desc = "Blame line popup" })
vim.keymap.set("n", "\\c", function() vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled()) end, { desc = "Toggle codelens" })
vim.keymap.set("n", "\\i", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, { desc = "Toggle inlay hints" })

vim.keymap.set("n", "\\q", function()
  local wins = vim.fn.getqflist({ winid = 0 }).winid
  if wins ~= 0 then
    vim.cmd("cclose")
  else
    vim.cmd("copen")
  end
end, { desc = "Toggle quickfix" })

vim.keymap.set("n", "\\l", function()
  local list = vim.fn.getloclist(0)
  if #list == 0 then
    vim.notify("No location list", vim.log.levels.WARN)
    return
  end
  local wins = vim.fn.getloclist(0, { winid = 0 }).winid
  if wins ~= 0 then
    vim.cmd("lclose")
  else
    vim.cmd("lopen")
  end
end, { desc = "Toggle loclist" })

-- diagnostics
vim.keymap.set("n", "<leader>d", function() vim.diagnostic.setloclist({ open = true }) end, { desc = "Show diagnostics" })

-- misc
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")
vim.keymap.set("n", "<leader>nh", "<cmd>messages<cr>", { desc = "Notification history" })
vim.keymap.set("n", "<leader>ud", function() vim.pack.update() end, { desc = "Update plugins" })

--------------------------
------ Autocommands ------
--------------------------
-- highlight on yank
vim.api.nvim_create_autocmd(vim.fn.has("nvim-0.13") == 1 and { "TextYankPost", "TextPutPost" } or "TextYankPost", {
  callback = function() (vim.hl.hl_op or vim.hl.on_yank)() end,
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    if pcall(vim.treesitter.start) then
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
  end,
})

-- indent guide every `shiftwidth` columns
local function set_indent_guide() vim.opt_local.listchars:append({ leadmultispace = "▏" .. (" "):rep(vim.fn.shiftwidth() - 1) }) end
vim.api.nvim_create_autocmd("BufWinEnter", { callback = set_indent_guide })
vim.api.nvim_create_autocmd("OptionSet", { pattern = { "shiftwidth", "tabstop" }, callback = set_indent_guide })

-- redraw statusline on mode change
vim.api.nvim_create_autocmd("ModeChanged", {
  callback = function() vim.cmd.redrawstatus() end,
})
