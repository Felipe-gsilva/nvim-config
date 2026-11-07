-- [nfnl] fnl/plugins/coc.fnl
local function _1_()
  vim.g.coc_global_extensions = {"coc-ltex"}
  vim.g.coc_filetype_map = {tex = "latex", markdown = "markdown"}
  return nil
end
local function _2_()
  local function _3_()
    return vim.keymap.set("n", "<leader>la", "<Plug>(coc-codeaction-cursor)", {buffer = true, desc = "Grammar fix (ltex)"})
  end
  return vim.api.nvim_create_autocmd("FileType", {pattern = {"markdown", "tex"}, group = vim.api.nvim_create_augroup("user-coc", {clear = true}), callback = _3_})
end
return {{"neoclide/coc.nvim", branch = "release", ft = {"markdown", "tex"}, init = _1_, config = _2_}}
