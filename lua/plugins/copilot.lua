-- [nfnl] fnl/plugins/copilot.fnl
local function _1_()
  return not string.match(vim.fs.basename(vim.api.nvim_buf_get_name(0)), "^%.env")
end
return {{"zbirenbaum/copilot.lua", event = "InsertEnter", cmd = "Copilot", config = true, opts = {suggestion = {auto_trigger = true, keymap = {accept = "<c-j>", next = "<c-n>", prev = "<c-p>"}}, filetypes = {sh = _1_, tex = false, text = false}}}}
