-- [nfnl] fnl/plugins/telescope.fnl
local function _1_()
  vim.keymap.set("n", "<C-p>", ":lua require('telescope.builtin').find_files()<CR>", {noremap = true, desc = "Find files"})
  vim.keymap.set("n", "<leader>fg", ":lua require('telescope.builtin').live_grep()<CR>", {noremap = true, desc = "Live grep"})
  vim.keymap.set("n", "<leader>fb", ":lua require('telescope.builtin').buffers()<CR>", {noremap = true, desc = "Buffers"})
  return vim.keymap.set("n", "<leader>fh", ":lua require('telescope.builtin').help_tags()<CR>", {noremap = true, desc = "Help tags"})
end
local function _2_()
  local telescope = require("telescope")
  local themes = require("telescope.themes")
  telescope.setup({defaults = {file_ignore_patterns = {"node_modules"}, vimgrep_arguments = {"rg", "--color=never", "--no-heading", "--with-filename", "--line-number", "--column", "--smart-case", "--iglob", "!.git", "--hidden"}}, extensions = {["ui-select"] = {themes.get_dropdown({})}}, pickers = {find_files = {find_command = {"rg", "--files", "--iglob", "!.git", "--hidden"}}}})
  telescope.load_extension("ui-select")
  local function _3_()
    return telescope.load_extension("fzf")
  end
  return pcall(_3_)
end
return {{"nvim-telescope/telescope.nvim", cmd = "Telescope", dependencies = {"nvim-telescope/telescope-ui-select.nvim", {"nvim-telescope/telescope-fzf-native.nvim", build = "make"}, "nvim-lua/plenary.nvim"}, init = _1_, config = _2_}}
