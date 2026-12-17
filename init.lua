local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  print("nvim is bootstrapping.")
  local fn = vim.fn

  fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--single-branch",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end

vim.opt.runtimepath:prepend(lazypath)
vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = ","

require("lazy").setup("plugins", {
  -- check for plugin updates in the background (once a day) and notify;
  -- :Lazy update to apply
  checker = { enabled = true, frequency = 86400, notify = true },
  change_detection = { notify = false },
})
