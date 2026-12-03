-- [nfnl] fnl/config/logseq.fnl
local ns = vim.api.nvim_create_namespace("logseq-todo")
local states = {TODO = {icon = "\243\176\132\177 ", hl = "RenderMarkdownUnchecked"}, NOW = {icon = "\243\176\165\148 ", hl = "RenderMarkdownTodo"}, DOING = {icon = "\243\176\165\148 ", hl = "RenderMarkdownTodo"}, LATER = {icon = "\243\176\146\178 ", hl = "Comment"}, DONE = {icon = "\243\176\177\146 ", hl = "RenderMarkdownChecked", scope = "LogseqDone"}, CANCELED = {icon = "\243\176\156\186 ", hl = "Comment", scope = "LogseqDone"}}
local function set_highlights()
  local cmt = vim.api.nvim_get_hl(0, {name = "Comment", link = false})
  return vim.api.nvim_set_hl(0, "LogseqDone", {fg = cmt.fg, strikethrough = true})
end
local function render(buf)
  if vim.api.nvim_buf_is_valid(buf) then
    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
    local cursor
    if (buf == vim.api.nvim_get_current_buf()) then
      cursor = (vim.fn.line(".") - 1)
    else
      cursor = -1
    end
    for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
      local row = (i - 1)
      local start, kw = line:match("^%s*[-*+]%s+()(%u+)")
      local state = (kw and states[kw])
      if (state and (row ~= cursor)) then
        local kw_end = (start + #kw + -1)
        local nxt = line:sub((kw_end + 1), (kw_end + 1))
        if ((nxt == "") or (nxt == " ")) then
          local conceal_end
          if (nxt == " ") then
            conceal_end = (kw_end + 1)
          else
            conceal_end = kw_end
          end
          vim.api.nvim_buf_set_extmark(buf, ns, row, (start - 1), {end_col = conceal_end, conceal = "", virt_text = {{state.icon, state.hl}}, virt_text_pos = "inline"})
          if (state.scope and (conceal_end < #line)) then
            vim.api.nvim_buf_set_extmark(buf, ns, row, conceal_end, {end_col = #line, hl_group = state.scope})
          else
          end
        else
        end
      else
      end
    end
    return nil
  else
    return nil
  end
end
local group = vim.api.nvim_create_augroup("logseq-todo", {clear = true})
set_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {group = group, callback = set_highlights})
local function _7_(ev)
  local function _8_()
    return render(ev.buf)
  end
  vim.api.nvim_create_autocmd({"BufEnter", "TextChanged", "TextChangedI", "CursorMoved", "CursorMovedI"}, {group = group, buffer = ev.buf, callback = _8_})
  return render(ev.buf)
end
vim.api.nvim_create_autocmd("FileType", {group = group, pattern = "markdown", callback = _7_})
return {}
