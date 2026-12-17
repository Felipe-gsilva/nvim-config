-- [nfnl] fnl/plugins/snacks.fnl
local function _1_()
  local function _2_(_241)
    vim.b[_241.buf]["snacks_image_attached"] = true
    return nil
  end
  return vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("user-snacks-image", {clear = true}), pattern = {"tex", "plaintex"}, callback = _2_})
end
return {{"folke/snacks.nvim", priority = 1000, init = _1_, opts = {image = {enabled = true}}, lazy = false}}
