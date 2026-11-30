-- [nfnl] fnl/plugins/claudecode.fnl
local function terminal_keys(args)
  local map
  local function _1_(lhs, rhs, desc)
    return vim.keymap.set("t", lhs, rhs, {buffer = args.buf, desc = desc})
  end
  map = _1_
  map("<C-h>", "<C-\\><C-n><Cmd>TmuxNavigateLeft<CR>", "Leave Claude, go left")
  return map("<C-q>", "<C-\\><C-n>", "Leave terminal mode")
end
local function _2_()
  return vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("user-claudecode", {clear = true}), pattern = "claudecode", callback = terminal_keys})
end
return {{"coder/claudecode.nvim", event = "VeryLazy", cmd = {"ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeSelectModel", "ClaudeCodeAdd", "ClaudeCodeSend", "ClaudeCodeTreeAdd", "ClaudeCodeStatus", "ClaudeCodeDiffAccept", "ClaudeCodeDiffDeny", "ClaudeCodeCloseAllDiffs"}, init = _2_, opts = {terminal = {provider = "native", split_side = "right", split_width_percentage = 0.4}}, keys = {{"<leader>ac", "<cmd>ClaudeCode<CR>", desc = "Toggle Claude"}, {"<leader>af", "<cmd>ClaudeCodeFocus<CR>", desc = "Focus Claude"}, {"<leader>ar", "<cmd>ClaudeCode --resume<CR>", desc = "Resume a Claude session"}, {"<leader>aC", "<cmd>ClaudeCode --continue<CR>", desc = "Continue last Claude session"}, {"<leader>am", "<cmd>ClaudeCodeSelectModel<CR>", desc = "Select Claude model"}, {"<leader>ab", "<cmd>ClaudeCodeAdd %<CR>", desc = "Add buffer to Claude context"}, {"<leader>as", "<cmd>ClaudeCodeSend<CR>", mode = "v", desc = "Send selection to Claude"}, {"<leader>as", "<cmd>ClaudeCodeTreeAdd<CR>", ft = "neo-tree", desc = "Add file to Claude context"}, {"<leader>aa", "<cmd>ClaudeCodeDiffAccept<CR>", desc = "Accept Claude diff"}, {"<leader>ad", "<cmd>ClaudeCodeDiffDeny<CR>", desc = "Deny Claude diff"}}}}
