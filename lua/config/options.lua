-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
require('config.remote_clipboard').setup()
vim.opt.relativenumber = false
vim.g.autoformat = false
vim.opt.tabstop = 8 		-- set tab width
vim.opt.shiftwidth = 8		-- autoindent tab width
-- vim.opt.expandtab = false 	-- never use spaces when tabbing
vim.opt.softtabstop = 0 	-- 0 = use tabstop's width when inserting tabs
