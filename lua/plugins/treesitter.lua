-- [nfnl] fnl/plugins/treesitter.fnl
local parsers = {"bash", "c_sharp", "clojure", "commonlisp", "rust", "zig", "cpp", "python", "c", "dockerfile", "fennel", "gdscript", "html", "java", "javascript", "typescript", "tsx", "json", "lua", "latex", "markdown", "markdown_inline", "yaml"}
local function _1_()
  require("nvim-treesitter").install(parsers)
  local function _2_(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf]["indentexpr"] = "v:lua.require'nvim-treesitter'.indentexpr()"
      return nil
    else
      return nil
    end
  end
  return vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("user-treesitter", {clear = true}), callback = _2_})
end
return {{"nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate", config = _1_, lazy = false}}
