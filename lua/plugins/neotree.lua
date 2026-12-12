-- [nfnl] fnl/plugins/neotree.fnl
local image_exts = {png = true, jpg = true, jpeg = true, gif = true, webp = true, bmp = true, tiff = true, ico = true}
local function ext_of(path)
  return vim.fn.fnamemodify(path, ":e"):lower()
end
local function external_3f(path)
  local ext = ext_of(path)
  return ((ext == "pdf") or (image_exts[ext] == true))
end
local function open_external(state)
  local node = state.tree:get_node()
  local path = node:get_id()
  local ext = ext_of(path)
  local cmd
  if (ext == "pdf") then
    cmd = {"zathura", path}
  elseif image_exts[ext] then
    cmd = {"feh", "--scale-down", "--auto-zoom", path}
  else
    cmd = {"xdg-open", path}
  end
  if (node.type == "directory") then
    return vim.notify("O: not a file", vim.log.levels.WARN)
  else
    return vim.system(cmd, {detach = true})
  end
end
local function smart_open(state)
  local node = state.tree:get_node()
  if ((node.type == "file") and external_3f(node:get_id())) then
    return open_external(state)
  else
    return require("neo-tree.sources.filesystem.commands").open(state)
  end
end
return {{"nvim-neo-tree/neo-tree.nvim", branch = "v3.x", cmd = "Neotree", dependencies = {"nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim"}, opts = {commands = {open_external = open_external}, window = {mappings = {O = {"open_external", desc = "open with external app (zathura/feh)"}}}, filesystem = {commands = {smart_open = smart_open}, window = {mappings = {["<cr>"] = "smart_open", ["<2-LeftMouse>"] = "smart_open"}}}}, keys = {{"<leader>fe", "<cmd>Neotree toggle<CR>", desc = "File explorer (tree)"}}}}
