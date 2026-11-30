-- [nfnl] fnl/plugins/spectre.fnl
local function _1_()
  local spectre = require("spectre")
  return spectre.setup({})
end
return {{"nvim-pack/nvim-spectre", cmd = "Spectre", config = _1_}}
