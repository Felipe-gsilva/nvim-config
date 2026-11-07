-- [nfnl] fnl/plugins/harpoon.fnl
local function hlist()
  return require("harpoon"):list()
end
local function _1_()
  return hlist():add()
end
local function _2_()
  local harpoon = require("harpoon")
  return harpoon.ui:toggle_quick_menu(harpoon:list())
end
local function _3_()
  return hlist():select(1)
end
local function _4_()
  return hlist():select(2)
end
local function _5_()
  return hlist():select(3)
end
local function _6_()
  return hlist():select(4)
end
local function _7_()
  return hlist():prev()
end
local function _8_()
  return hlist():next()
end
return {{"ThePrimeagen/harpoon", branch = "harpoon2", dependencies = {"nvim-lua/plenary.nvim"}, opts = {}, keys = {{"<leader>a", _1_, desc = "Harpoon: mark file"}, {"<C-q>", _2_, desc = "Harpoon: menu"}, {"<leader>1", _3_, desc = "Harpoon: file 1"}, {"<leader>2", _4_, desc = "Harpoon: file 2"}, {"<leader>3", _5_, desc = "Harpoon: file 3"}, {"<leader>4", _6_, desc = "Harpoon: file 4"}, {"<C-S-P>", _7_, desc = "Harpoon: previous"}, {"<C-S-N>", _8_, desc = "Harpoon: next"}}}}
