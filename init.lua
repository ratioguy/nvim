-- Neovim config

-- Plugins
vim.pack.add({
	'https://github.com/ellisonleao/gruvbox.nvim',
	'https://github.com/lukas-reineke/indent-blankline.nvim',
	'https://github.com/lewis6991/gitsigns.nvim',
	'https://github.com/ibhagwan/fzf-lua',
	'https://github.com/mason-org/mason.nvim',
	'https://github.com/mason-org/mason-lspconfig.nvim',
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/easymotion/vim-easymotion',
})

-- Settings

-- Appearence

-- Set colourscheme to gruvbox dark
vim.o.background = "dark"
vim.o.termguicolors = true
vim.cmd("colorscheme gruvbox")

-- Show and hide signcollumn
vim.cmd("hi SignColumn guibg=none")
vim.o.signcolumn = "yes" 

-- Set number width
vim.o.numberwidth = 1


-- Highlight cursor
vim.o.cursorline = true
-- vim.o.cursorlineopt = "number"

-- Set tab size
vim.o.tabstop = 4
vim.o.shiftwidth= 4
vim.o.expandtab = true

-- Functionality

-- Set relative number
vim.o.relativenumber = true

-- Set Space as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Make mouse copy from terminal
vim.o.mouse = "c"

-- Case insensitive searching
-- vim.o.ignorecase = true 

-- Fix annoyances 

-- Make the backspace key work as intended 
vim.opt.backspace = {'indent', 'eol', 'start'}

-- Disable swapfile
vim.o.swapfile = false 

-- Disable auto comment
vim.o.paste = true

-- Macros

-- Shell start of script
vim.cmd("let @s='ggO#!/bin/shj0'")

-- Plugin stuff

-- Bind FZF filebrowser to Ctrl + p
vim.keymap.set("n", "<C-p>", "<cmd>FzfLua files<CR>", { desc = "Toggle fzf window" })

-- Set smartsearch for easymotion
-- vim.g.EasyMotion_smartcase = 1

-- Require plugin configs
require('plugins.indent-blankline')
require('plugins.gitsigns')
require('plugins.lsp')
