-- [nfnl] fnl/plugins/telescope.fnl
local function builtin(picker, opts)
  local function _1_()
    return require("telescope.builtin")[picker](opts)
  end
  return _1_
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
return {{"nvim-telescope/telescope.nvim", cmd = "Telescope", dependencies = {"nvim-telescope/telescope-ui-select.nvim", {"nvim-telescope/telescope-fzf-native.nvim", build = "make"}, "nvim-lua/plenary.nvim"}, keys = {{"<C-p>", builtin("find_files"), desc = "Find files"}, {"<leader>ff", builtin("find_files"), desc = "Find files"}, {"<leader>fg", builtin("live_grep"), desc = "Live grep"}, {"<leader>fw", builtin("grep_string"), mode = {"n", "x"}, desc = "Grep word/selection"}, {"<leader>fb", builtin("buffers"), desc = "Buffers"}, {"<leader>fo", builtin("oldfiles", {only_cwd = true}), desc = "Recent files"}, {"<leader>fr", builtin("resume"), desc = "Resume last search"}, {"<leader>fk", builtin("keymaps"), desc = "Keymaps"}, {"<leader>fh", builtin("help_tags"), desc = "Help tags"}}, config = _2_}}
