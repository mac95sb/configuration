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

-- Keep fzf and ripgrep defaults from the Vim setup.
if vim.fn.executable("rg") == 1 then
  vim.env.FZF_DEFAULT_COMMAND = 'rg --files --hidden --glob "!.git"'
  vim.env.FZF_DEFAULT_OPTS = "--height 40% --layout=reverse --border"
end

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
