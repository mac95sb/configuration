-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Options
vim.opt.autoindent = true
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.expandtab = true
vim.opt.hidden = true
vim.opt.history = 1000
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.ruler = true
vim.opt.shiftwidth = 2
vim.opt.showcmd = true
vim.opt.smartcase = true
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.list = true
vim.opt.listchars = {
  tab = "»·",
  trail = "·",
  extends = "›",
  precedes = "‹",
  nbsp = "␣",
}
vim.opt.termguicolors = true
vim.opt.wildmenu = true

-- Match the light and dark palettes from the previous Vim configuration.
local function apply_theme(mode)
  local dark = mode == "dark"
  vim.opt.background = dark and "dark" or "light"
  vim.api.nvim_set_hl(0, "Normal", { fg = dark and "#d9e2df" or "#35434a", bg = "NONE" })
  vim.api.nvim_set_hl(0, "NonText", { fg = dark and "#687a78" or "#a69d8d", bg = "NONE" })
  vim.api.nvim_set_hl(0, "LineNr", { fg = dark and "#687a78" or "#a69d8d", bg = "NONE" })
  vim.api.nvim_set_hl(0, "CursorLineNr", { fg = dark and "#70c4b8" or "#517d82", bg = "NONE" })
  vim.api.nvim_set_hl(0, "CursorLine", { bg = dark and "#1b292b" or "#e8e1d3" })
  vim.api.nvim_set_hl(0, "StatusLine", {
    fg = dark and "#d9e2df" or "#35434a",
    bg = dark and "#1b292b" or "#e8e1d3",
  })
  vim.api.nvim_set_hl(0, "StatusLineNC", {
    fg = dark and "#91a09c" or "#7e796e",
    bg = dark and "#172326" or "#ece7dd",
  })
  vim.api.nvim_set_hl(0, "Visual", {
    fg = dark and "#d9e2df" or "#35434a",
    bg = dark and "#284b4a" or "#c9dedb",
  })
  vim.api.nvim_set_hl(0, "Search", {
    fg = dark and "#10191b" or "#35434a",
    bg = dark and "#d8b867" or "#e8c978",
  })
  vim.api.nvim_set_hl(0, "IncSearch", {
    fg = dark and "#10191b" or "#f5f1e8",
    bg = dark and "#70c4b8" or "#517d82",
  })
  vim.api.nvim_set_hl(0, "SpecialKey", { fg = dark and "#687a78" or "#a69d8d", bg = "NONE" })
  vim.api.nvim_set_hl(0, "Comment", { fg = dark and "#91a09c" or "#7e796e" })
  vim.api.nvim_set_hl(0, "Constant", { fg = dark and "#d2a7c5" or "#b27e9f" })
  vim.api.nvim_set_hl(0, "String", { fg = dark and "#86d7ad" or "#3f7549" })
  vim.api.nvim_set_hl(0, "Character", { fg = dark and "#86d7ad" or "#3f7549" })
  vim.api.nvim_set_hl(0, "Boolean", { fg = dark and "#e0bd78" or "#9a641f" })
  vim.api.nvim_set_hl(0, "Number", { fg = dark and "#e0bd78" or "#9a641f" })
  vim.api.nvim_set_hl(0, "Float", { fg = dark and "#e0bd78" or "#9a641f" })
  vim.api.nvim_set_hl(0, "Identifier", { fg = dark and "#62bfae" or "#4b7475" })
  vim.api.nvim_set_hl(0, "Statement", { fg = dark and "#d6b77b" or "#78634f" })
  vim.api.nvim_set_hl(0, "Title", { fg = dark and "#d6b77b" or "#78634f" })
  vim.api.nvim_set_hl(0, "PreProc", { fg = dark and "#d0ad66" or "#78634f" })
  vim.api.nvim_set_hl(0, "Type", { fg = dark and "#d8b867" or "#55714e" })
  vim.api.nvim_set_hl(0, "Special", { fg = dark and "#d2a7c5" or "#b27e9f" })

  -- Give floating windows an opaque palette-matched surface. mini.pick and
  -- mini.files use these standard Neovim highlight groups.
  local float_bg = dark and "#172326" or "#ece7dd"
  vim.api.nvim_set_hl(0, "NormalFloat", { fg = dark and "#d9e2df" or "#35434a", bg = float_bg })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = dark and "#687a78" or "#a69d8d", bg = float_bg })
  vim.api.nvim_set_hl(0, "FloatTitle", { fg = dark and "#70c4b8" or "#517d82", bg = float_bg, bold = true })
  vim.api.nvim_set_hl(0, "FloatFooter", { fg = dark and "#91a09c" or "#7e796e", bg = float_bg })
  vim.api.nvim_set_hl(0, "MiniPickNormal", { fg = dark and "#d9e2df" or "#35434a", bg = float_bg })
  vim.api.nvim_set_hl(0, "MiniPickBorder", { fg = dark and "#687a78" or "#a69d8d", bg = float_bg })
  vim.api.nvim_set_hl(0, "MiniPickPrompt", { fg = dark and "#70c4b8" or "#517d82", bg = float_bg, bold = true })
  vim.api.nvim_set_hl(0, "MiniFilesNormal", { fg = dark and "#d9e2df" or "#35434a", bg = float_bg })
  vim.api.nvim_set_hl(0, "MiniFilesBorder", { fg = dark and "#687a78" or "#a69d8d", bg = float_bg })
  vim.api.nvim_set_hl(0, "MiniPickMatchCurrent", {
    fg = dark and "#10191b" or "#f5f1e8",
    bg = dark and "#70c4b8" or "#517d82",
    bold = true,
  })
  vim.api.nvim_set_hl(0, "MiniPickMatchRanges", {
    fg = dark and "#e0bd78" or "#9a641f",
    bold = true,
    underline = true,
  })
  vim.api.nvim_set_hl(0, "MiniFilesTitleFocused", { fg = dark and "#70c4b8" or "#517d82", bold = true })
  vim.api.nvim_set_hl(0, "MiniFilesTitle", { fg = dark and "#91a09c" or "#7e796e" })
end

local function macos_appearance()
  local appearance = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")
  if vim.v.shell_error == 0 and vim.trim(appearance) == "Dark" then
    return "dark"
  end

  -- The global setting may be unset when macOS uses automatic appearance.
  appearance = vim.fn.system(
    "osascript -e 'tell application \"System Events\" to tell appearance preferences to get dark mode' 2>/dev/null"
  )
  if vim.v.shell_error == 0 and vim.trim(appearance) == "true" then
    return "dark"
  end
  return "light"
end

local function update_appearance()
  local mode = macos_appearance()
  if vim.o.background ~= mode then
    apply_theme(mode)
  end
end

apply_theme(macos_appearance())
local appearance_timer = vim.uv.new_timer()
appearance_timer:start(2000, 2000, vim.schedule_wrap(update_appearance))
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    appearance_timer:stop()
    appearance_timer:close()
  end,
})

-- Load mini.nvim from its stable upstream branch. mini.deps is the only
-- plugin manager; mini.pick provides lightweight file and text search.
local mini_path = vim.fn.stdpath("data") .. "/site/pack/deps/start/mini.nvim"
if not vim.uv.fs_stat(mini_path) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/echasnovski/mini.nvim",
    mini_path,
  })
end

vim.opt.rtp:prepend(mini_path)
require("mini.deps").setup()
require("mini.pick").setup()
require("mini.files").setup()
local miniclue = require("mini.clue")
miniclue.setup({
  triggers = {
    { mode = { "n", "x" }, keys = "<Leader>" },
  },
  clues = {
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
  window = {
    delay = 300,
  },
})

-- Mappings
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true })
vim.keymap.set("n", "<leader>ff", "<cmd>Pick files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>Pick grep_live<CR>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>Pick buffers<CR>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", "<cmd>Pick help<CR>", { desc = "Find help" })
vim.keymap.set("n", "<leader>e", function()
  require("mini.files").open(vim.api.nvim_buf_get_name(0), false)
end, { desc = "File explorer" })

-- Writing
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
    vim.opt_local.smartindent = false
  end,
})
