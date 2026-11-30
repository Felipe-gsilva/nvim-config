-- [nfnl] fnl/plugins/gitsigns.fnl
local function on_attach(bufnr)
  local gs = require("gitsigns")
  local map
  local function _1_(mode, lhs, rhs, desc)
    return vim.keymap.set(mode, lhs, rhs, {buffer = bufnr, desc = desc})
  end
  map = _1_
  local function _2_()
    return gs.nav_hunk("next")
  end
  map("n", "]h", _2_, "Next git hunk")
  local function _3_()
    return gs.nav_hunk("prev")
  end
  map("n", "[h", _3_, "Previous git hunk")
  map("n", "<leader>hs", gs.stage_hunk, "Stage/unstage hunk")
  local function _4_()
    return gs.stage_hunk({vim.fn.line("."), vim.fn.line("v")})
  end
  map("v", "<leader>hs", _4_, "Stage/unstage selection")
  map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
  local function _5_()
    return gs.reset_hunk({vim.fn.line("."), vim.fn.line("v")})
  end
  map("v", "<leader>hr", _5_, "Reset selection")
  map("n", "<leader>hS", gs.stage_buffer, "Stage whole file")
  map("n", "<leader>hR", gs.reset_buffer, "Reset whole file")
  map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
  local function _6_()
    return gs.blame_line({full = true})
  end
  map("n", "<leader>hb", _6_, "Blame line")
  map("n", "<leader>hB", gs.toggle_current_line_blame, "Toggle inline blame")
  return map({"o", "x"}, "ih", gs.select_hunk, "Inside hunk (text object)")
end
local function _7_()
  local gitsigns = require("gitsigns")
  return gitsigns.setup({on_attach = on_attach, signs = {add = {text = "\226\148\131"}, change = {text = "\226\148\131"}, delete = {text = "_"}, topdelete = {text = "\226\128\190"}, changedelete = {text = "~"}, untracked = {text = "\226\148\134"}}, signs_staged = {add = {text = "\226\148\131"}, change = {text = "\226\148\131"}, delete = {text = "_"}, topdelete = {text = "\226\128\190"}, changedelete = {text = "~"}, untracked = {text = "\226\148\134"}}, signs_staged_enable = true, signcolumn = true, watch_gitdir = {follow_files = true}, auto_attach = true, current_line_blame_opts = {virt_text = true, virt_text_pos = "eol", delay = 1000, virt_text_priority = 100, use_focus = true, ignore_whitespace = false}, current_line_blame_formatter = "<author> <author_time:%R> ; <summary>", sign_priority = 6, update_debounce = 100, status_formatter = nil, max_file_length = 10000, preview_config = {border = "single", style = "minimal", relative = "cursor", row = 0, col = 1}, attach_to_untracked = false, current_line_blame = false, linehl = false, numhl = false, word_diff = false})
end
return {{"lewis6991/gitsigns.nvim", event = {"BufReadPre", "BufNewFile"}, config = _7_}}
