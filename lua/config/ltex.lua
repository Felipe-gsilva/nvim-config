-- [nfnl] fnl/config/ltex.fnl
local dir = (vim.fn.stdpath("config") .. "/spell/ltex")
local kinds = {dictionary = "dictionary", disabledRules = "disabledRules", hiddenFalsePositives = "hiddenFalsePositives"}
local function file_for(kind, lang)
  return (dir .. "/" .. kind .. "." .. lang .. ".txt")
end
local function settings()
  local ltex = {language = "auto"}
  for key, prefix in pairs(kinds) do
    local by_lang = {}
    for _, path in ipairs(vim.fn.glob((dir .. "/" .. prefix .. ".*.txt"), false, true)) do
      local lang = vim.fs.basename(path):match(("^" .. prefix .. "%.(.+)%.txt$"))
      if lang then
        by_lang[lang] = vim.fn.readfile(path)
      else
      end
    end
    ltex[key] = by_lang
  end
  return {ltex = ltex}
end
local function append(kind, by_lang)
  vim.fn.mkdir(dir, "p")
  for lang, entries in pairs((by_lang or {})) do
    local path = file_for(kind, lang)
    local existing
    if (vim.fn.filereadable(path) == 1) then
      existing = vim.fn.readfile(path)
    else
      existing = {}
    end
    local seen
    do
      local tbl_21_ = {}
      for _, e in ipairs(existing) do
        local k_22_, v_23_ = e, true
        if ((k_22_ ~= nil) and (v_23_ ~= nil)) then
          tbl_21_[k_22_] = v_23_
        else
        end
      end
      seen = tbl_21_
    end
    local new
    do
      local tbl_26_ = {}
      local i_27_ = 0
      for _, e in ipairs(entries) do
        local val_28_
        if not seen[e] then
          val_28_ = e
        else
          val_28_ = nil
        end
        if (nil ~= val_28_) then
          i_27_ = (i_27_ + 1)
          tbl_26_[i_27_] = val_28_
        else
        end
      end
      new = tbl_26_
    end
    if (#new > 0) then
      vim.fn.writefile(new, path, "a")
    else
    end
  end
  return nil
end
local function reload(client)
  client.settings = vim.tbl_extend("force", (client.settings or {}), settings())
  return client:notify("workspace/didChangeConfiguration", {settings = client.settings})
end
local function handler(kind, field, msg)
  local function _7_(command, ctx)
    local arg = command.arguments[1]
    local client = vim.lsp.get_client_by_id(ctx.client_id)
    append(kind, arg[field])
    if client then
      reload(client)
    else
    end
    return vim.notify(("ltex: " .. msg), vim.log.levels.INFO)
  end
  return _7_
end
local function setup_commands()
  vim.lsp.commands["_ltex.addToDictionary"] = handler("dictionary", "words", "added to dictionary")
  vim.lsp.commands["_ltex.disableRules"] = handler("disabledRules", "ruleIds", "rule disabled")
  vim.lsp.commands["_ltex.hideFalsePositives"] = handler("hiddenFalsePositives", "falsePositives", "false positive hidden")
  return nil
end
return {settings = settings, ["setup-commands"] = setup_commands}
