-- [nfnl] fnl/plugins/cmp.fnl
local function _1_()
  local ls = require("luasnip")
  ls.setup({enable_autosnippets = true, store_selection_keys = "<Tab>", update_events = {"TextChanged", "TextChangedI"}})
  require("luasnip.loaders.from_vscode").lazy_load({exclude = {"tex", "latex", "plaintex"}})
  return require("luasnip.loaders.from_lua").lazy_load({paths = {(vim.fn.stdpath("config") .. "/lua/snippets")}})
end
local function _2_()
  local filetype = vim.bo.filetype
  local buftype = vim.bo.buftype
  local bufname = vim.api.nvim_buf_get_name(0)
  local completion = vim.b.completion
  return ((vim.api.nvim_get_mode().mode == "c") or (not ((filetype == "neo-tree") or (filetype == "oil") or (filetype == "TelescopePrompt")) and not (buftype == "prompt") and not (bufname == "") and not (completion == false)))
end
return {{"L3MON4D3/LuaSnip", version = "v2.*", lazy = true, config = _1_}, {"saghen/blink.compat", version = "*", lazy = true}, {"saghen/blink.cmp", version = "*", dependencies = {"rafamadriz/friendly-snippets", "PaterJason/cmp-conjure", "mikavilpas/blink-ripgrep.nvim", "L3MON4D3/LuaSnip"}, opts = {enabled = _2_, keymap = {preset = "enter", ["<Tab>"] = {"snippet_forward", "select_next", "fallback"}, ["<S-Tab>"] = {"snippet_backward", "select_prev", "fallback"}}, appearance = {use_nvim_cmp_as_default = true, nerd_font_variant = "mono"}, completion = {ghost_text = {enabled = true}, menu = {draw = {columns = {{"kind_icon"}, {"label", "label_description", gap = 1}, {"source_name"}}}}}, snippets = {preset = "luasnip"}, cmdline = {enabled = true, keymap = {preset = "cmdline"}, completion = {menu = {auto_show = true}, list = {selection = {preselect = false}}}}, sources = {default = {"lsp", "path", "snippets", "buffer", "conjure", "ripgrep"}, providers = {snippets = {opts = {show_autosnippets = false}}, conjure = {name = "conjure", module = "blink.compat.source", score_offset = -3}, ripgrep = {module = "blink-ripgrep", name = "Ripgrep", score_offset = -3}}}}, lazy = false}}
