-- [nfnl] fnl/plugins/which-key.fnl
local function _1_()
  return require("which-key").show({global = false})
end
return {{"folke/which-key.nvim", event = "VeryLazy", opts = {preset = "modern", triggers = {{"<auto>", mode = "nxso"}, {"<localleader>", mode = {"n", "x"}}}, spec = {{"<leader>a", group = "AI (Claude Code)"}, {"<leader>b", group = "buffers"}, {"<leader>c", group = "code"}, {"<leader>d", group = "debug (DAP)"}, {"<leader>e", group = "eval (Conjure)"}, {"<leader>f", group = "find"}, {"<leader>g", group = "git"}, {"<leader>h", group = "git hunks"}, {"<leader>l", group = "LSP"}, {"<leader>q", group = "session"}, {"<leader>s", group = "Conjure log"}, {"<leader>t", group = "tests"}, {"<leader>x", group = "diagnostics (Trouble)"}, {"<localleader>", group = "local (filetype)"}, {"<localleader>l", group = "vimtex"}}}, keys = {{"<leader>?", _1_, desc = "Buffer-local keymaps"}}}}
