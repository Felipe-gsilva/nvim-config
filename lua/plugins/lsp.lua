-- [nfnl] fnl/plugins/lsp.fnl
local servers = {"pyright", "clangd", "html", "clojure_lsp", "ts_ls", "lua_ls", "rust_analyzer", "bashls", "texlab", "marksman", "eslint", "vue_ls", "ltex_plus"}
local tools = {"prettierd", "stylua", "black", "isort", "shfmt", "debugpy"}
local function short_message(d)
  local first_line = vim.split(d.message, "\n")[1]
  local spelling_3f = string.find(tostring((d.code or "")), "MORFOLOGIK", 1, true)
  return ((spelling_3f and first_line:match("^'([^']+)'")) or first_line)
end
local inline_text = {current_line = true, spacing = 2, format = short_message}
local conjure_filetypes = {clojure = true, fennel = true}
local function on_attach(args)
  local bufnr = args.buf
  local map
  local function _1_(mode, key, func, desc)
    return vim.keymap.set(mode, key, func, {silent = true, buffer = bufnr, desc = desc})
  end
  map = _1_
  local telescope = require("telescope.builtin")
  if not conjure_filetypes[vim.bo[bufnr].filetype] then
    map("n", "K", vim.lsp.buf.hover, "LSP hover")
  else
  end
  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "<leader>ld", vim.lsp.buf.declaration, "Go to declaration")
  map("n", "<leader>lt", vim.lsp.buf.type_definition, "Type definition")
  map("n", "<leader>lh", vim.lsp.buf.signature_help, "Signature help")
  map("n", "<leader>ln", vim.lsp.buf.rename, "Rename")
  map({"n", "v"}, "<leader>la", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>le", vim.diagnostic.open_float, "Line diagnostics")
  map("n", "<leader>lq", vim.diagnostic.setloclist, "Diagnostics to loclist")
  local function _3_()
    local lines_3f = (false ~= vim.diagnostic.config().virtual_lines)
    local _4_
    if lines_3f then
      _4_ = false
    else
      _4_ = {current_line = true}
    end
    local _6_
    if lines_3f then
      _6_ = inline_text
    else
      _6_ = false
    end
    return vim.diagnostic.config({virtual_lines = _4_, virtual_text = _6_})
  end
  map("n", "<leader>lv", _3_, "Toggle full diagnostic lines")
  local function _8_()
    return vim.diagnostic.jump({count = 1, float = true})
  end
  map("n", "<leader>lj", _8_, "Next diagnostic")
  local function _9_()
    return vim.diagnostic.jump({count = -1, float = true})
  end
  map("n", "<leader>lk", _9_, "Previous diagnostic")
  map("n", "<leader>lw", telescope.diagnostics, "Workspace diagnostics")
  map("n", "<leader>lr", telescope.lsp_references, "References")
  return map("n", "<leader>li", telescope.lsp_implementations, "Implementations")
end
local function _10_()
  vim.diagnostic.config({virtual_text = inline_text, underline = true, update_in_insert = true, severity_sort = true, signs = {text = {[vim.diagnostic.severity.ERROR] = "\239\129\151", [vim.diagnostic.severity.WARN] = "\239\129\177", [vim.diagnostic.severity.INFO] = "\239\129\154"}}, virtual_lines = false})
  vim.lsp.config("*", {capabilities = require("blink.cmp").get_lsp_capabilities()})
  vim.lsp.config("html", {init_options = {provideFormatter = true}})
  vim.lsp.config("ts_ls", {filetypes = {"javascript", "javascriptreact", "typescript", "typescriptreact", "vue"}, init_options = {plugins = {{name = "@vue/typescript-plugin", location = (vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"), languages = {"vue"}}}}})
  do
    local ltex = require("config.ltex")
    ltex["setup-commands"]()
    vim.lsp.config("ltex_plus", {filetypes = {"markdown", "tex", "plaintex", "bib", "gitcommit"}, cmd_env = {JAVA_OPTS = "-Xms64m -Xmx512m -XX:+UseSerialGC"}, settings = ltex.settings()})
  end
  local function _11_(params)
    params.workDoneToken = "1"
    return nil
  end
  local function _12_(bufnr, on_dir)
    return on_dir((vim.fs.root(bufnr, {"project.clj", "deps.edn", "build.boot", "shadow-cljs.edn", "bb.edn", ".git"}) or vim.uv.cwd()))
  end
  vim.lsp.config("clojure_lsp", {before_init = _11_, root_dir = _12_})
  require("mason").setup({})
  require("mason-lspconfig").setup({ensure_installed = servers, automatic_enable = {exclude = {"rust_analyzer"}}})
  do
    local mti = require("mason-tool-installer")
    mti.setup({ensure_installed = tools})
    if (vim.v.vim_did_enter == 1) then
      mti.run_on_start()
    else
    end
  end
  return vim.api.nvim_create_autocmd("LspAttach", {group = vim.api.nvim_create_augroup("user-lsp-attach", {clear = true}), callback = on_attach})
end
return {{"neovim/nvim-lspconfig", event = {"BufReadPre", "BufNewFile"}, dependencies = {"williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim", "WhoIsSethDaniel/mason-tool-installer.nvim", "saghen/blink.cmp"}, config = _10_}, {"folke/lazydev.nvim", ft = "lua", opts = {library = {{path = "${3rd}/luv/library", words = {"vim%.uv"}}}}}}
