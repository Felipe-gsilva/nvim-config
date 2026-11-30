-- [nfnl] fnl/plugins/conform.fnl
local prettier = {"prettierd", "prettier", stop_after_first = true}
local function _1_()
  return require("conform").format({async = true, lsp_format = "fallback"})
end
local function _2_()
  return require("conform").format({async = true, lsp_format = "fallback"})
end
return {{"stevearc/conform.nvim", event = {"BufWritePre"}, cmd = {"ConformInfo"}, keys = {{"<leader>lf", _1_, desc = "Format Buffer"}, {"<leader>cf", _2_, desc = "Format Buffer"}}, opts = {formatters_by_ft = {javascript = prettier, typescript = prettier, javascriptreact = prettier, typescriptreact = prettier, json = prettier, yaml = prettier, markdown = prettier, lua = {"stylua"}, python = {"isort", "black"}, rust = {"rustfmt"}, sh = {"shfmt"}, bash = {"shfmt"}, tex = {"latexindent"}, fennel = {"fnlfmt"}}, formatters = {shfmt = {prepend_args = {"-i", "2"}}}}}}
