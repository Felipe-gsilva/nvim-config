-- [nfnl] fnl/plugins/colorscheme.fnl
local state_dir = ((os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/theme")
local function read_mode()
  local f = io.open((state_dir .. "/mode"), "r")
  if f then
    local mode = f:read("*l")
    f:close()
    if (mode == "light") then
      return "light"
    else
      return "dark"
    end
  else
    return "dark"
  end
end
local function apply_mode()
  local mode = read_mode()
  local scheme = ("flexoki-" .. mode)
  if ((vim.o.background ~= mode) or not vim.startswith((vim.g.colors_name or ""), "flexoki")) then
    vim.o.background = mode
    if not pcall(vim.cmd.colorscheme, scheme) then
      return pcall(vim.cmd.colorscheme, "flexoki")
    else
      return nil
    end
  else
    return nil
  end
end
local function watch()
  if (1 == vim.fn.isdirectory(state_dir)) then
    local w = vim.uv.new_fs_event()
    local function _4_(_, fname)
      if (fname and fname:match("^mode")) then
        return apply_mode()
      else
        return nil
      end
    end
    return w:start(state_dir, {}, vim.schedule_wrap(_4_))
  else
    return nil
  end
end
local function _7_()
  apply_mode()
  return watch()
end
return {{"kepano/flexoki-neovim", name = "flexoki", lazy = false, priority = 1000, dependencies = {"norcalli/nvim-colorizer.lua"}, config = _7_}}
