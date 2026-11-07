-- [nfnl] fnl/config/init.fnl
local _local_1_ = require("nfnl.module")
local autoload = _local_1_.autoload
local core = autoload("nfnl.core")
vim.keymap.set("n", "<space>", "<nop>", {noremap = true})
do
  local options = {expandtab = true, tabstop = 2, shiftwidth = 2, softtabstop = 2, completeopt = "menuone,noselect", ignorecase = true, smartcase = true, clipboard = "unnamedplus", ruler = true, number = true, relativenumber = true, signcolumn = "yes", termguicolors = true, conceallevel = 2}
  for option, value in pairs(options) do
    core.assoc(vim.o, option, value)
  end
end
local function _2_()
  if ((vim.bo.buftype == "") and (vim.bo.filetype ~= "dashboard")) then
    vim.wo.number = vim.go.number
    vim.wo.relativenumber = vim.go.relativenumber
    vim.wo.signcolumn = vim.go.signcolumn
    return nil
  else
    return nil
  end
end
vim.api.nvim_create_autocmd("BufWinEnter", {group = vim.api.nvim_create_augroup("file-gutter", {clear = true}), callback = _2_})
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
do
  local yank_group = vim.api.nvim_create_augroup("highlight_yank", {clear = true})
  local function _4_()
    return vim.hl.on_yank({higroup = "IncSearch", timeout = 150})
  end
  vim.api.nvim_create_autocmd("TextYankPost", {group = yank_group, pattern = "*", callback = _4_})
end
return {}
