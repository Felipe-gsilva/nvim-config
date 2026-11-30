-- [nfnl] fnl/plugins/rust.fnl
local function _1_()
  vim.g.rustaceanvim = {server = {cmd = {(vim.fn.stdpath("data") .. "/mason/bin/rust-analyzer")}, capabilities = require("blink.cmp").get_lsp_capabilities()}}
  return nil
end
return {{"mrcjkb/rustaceanvim", version = "^9", init = _1_, lazy = false}}
