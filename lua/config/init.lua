-- [nfnl] fnl/config/init.fnl
local _local_1_ = require("nfnl.module")
local autoload = _local_1_.autoload
local core = autoload("nfnl.core")
vim.keymap.set("n", "<space>", "<nop>", {noremap = true})
do
  local options = {expandtab = true, tabstop = 2, shiftwidth = 2, softtabstop = 2, completeopt = "menuone,noselect", ignorecase = true, smartcase = true, clipboard = "unnamedplus", ruler = true, number = true, relativenumber = true, signcolumn = "yes", termguicolors = true, conceallevel = 2, undofile = true, scrolloff = 8, splitright = true, splitbelow = true, updatetime = 250, cursorline = true}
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
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", {desc = "Close buffer"})
vim.keymap.set("n", "<leader>bD", "<cmd>bdelete!<CR>", {desc = "Close buffer (discard changes)"})
vim.keymap.set("n", "<leader>bb", "<C-^>", {desc = "Alternate buffer"})
local function _4_()
  local current = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if ((buf ~= current) and vim.bo[buf].buflisted and not vim.bo[buf].modified) then
      vim.api.nvim_buf_delete(buf, {})
    else
    end
  end
  return nil
end
vim.keymap.set("n", "<leader>bo", _4_, {desc = "Close other buffers"})
local function _6_()
  vim.wo.linebreak = true
  vim.wo.breakindent = true
  vim.keymap.set({"n", "x"}, "j", "v:count == 0 ? 'gj' : 'j'", {buffer = true, expr = true})
  return vim.keymap.set({"n", "x"}, "k", "v:count == 0 ? 'gk' : 'k'", {buffer = true, expr = true})
end
vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("prose", {clear = true}), pattern = {"markdown", "tex", "text"}, callback = _6_})
do
  local yank_group = vim.api.nvim_create_augroup("highlight_yank", {clear = true})
  local function _7_()
    return (vim.hl.hl_op or vim.hl.on_yank)({higroup = "IncSearch", timeout = 150})
  end
  vim.api.nvim_create_autocmd("TextYankPost", {group = yank_group, pattern = "*", callback = _7_})
end
require("config.logseq")
return {}
