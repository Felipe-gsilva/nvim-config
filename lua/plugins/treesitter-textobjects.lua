-- [nfnl] fnl/plugins/treesitter-textobjects.fnl
local function select(capture)
  local function _1_()
    return require("nvim-treesitter-textobjects.select").select_textobject(capture, "textobjects")
  end
  return _1_
end
local function move(direction, capture)
  local function _2_()
    return require("nvim-treesitter-textobjects.move")[direction](capture, "textobjects")
  end
  return _2_
end
local function obj(lhs, capture, desc)
  return {lhs, select(capture), mode = {"x", "o"}, desc = desc}
end
local function jump(lhs, direction, capture, desc)
  return {lhs, move(direction, capture), mode = {"n", "x", "o"}, desc = desc}
end
return {{"nvim-treesitter/nvim-treesitter-textobjects", branch = "main", dependencies = {"nvim-treesitter/nvim-treesitter"}, opts = {select = {lookahead = true, selection_modes = {["@function.outer"] = "V", ["@class.outer"] = "V"}}, move = {set_jumps = true}}, keys = {obj("af", "@function.outer", "around function"), obj("if", "@function.inner", "inside function"), obj("ac", "@class.outer", "around class"), obj("ic", "@class.inner", "inside class"), obj("aa", "@parameter.outer", "around argument"), obj("ia", "@parameter.inner", "inside argument"), obj("ao", "@loop.outer", "around loop"), obj("io", "@loop.inner", "inside loop"), obj("ai", "@conditional.outer", "around if"), obj("ii", "@conditional.inner", "inside if"), jump("]f", "goto_next_start", "@function.outer", "Next function"), jump("[f", "goto_previous_start", "@function.outer", "Previous function"), jump("]F", "goto_next_end", "@function.outer", "Next function end"), jump("[F", "goto_previous_end", "@function.outer", "Previous function end"), jump("]k", "goto_next_start", "@class.outer", "Next class"), jump("[k", "goto_previous_start", "@class.outer", "Previous class")}}}
