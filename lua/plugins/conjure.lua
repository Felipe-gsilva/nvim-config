-- [nfnl] fnl/plugins/conjure.fnl
local function _1_()
  vim.g["conjure#mapping#doc_word"] = "K"
  vim.g["conjure#client#clojure#nrepl#eval#auto_require"] = false
  vim.g["conjure#client#clojure#nrepl#connection#auto_repl#enabled"] = false
  vim.keymap.set("n", "<leader>ef", ":ConjureEvalFile<CR>", {desc = "Conjure: eval file"})
  vim.keymap.set("n", "<leader>eb", ":ConjureEvalBuf<CR>", {desc = "Conjure: eval buffer"})
  vim.keymap.set("n", "<leader>er", ":ConjureEvalCurrentForm<CR>", {desc = "Conjure: eval form"})
  return vim.keymap.set("n", "<leader>sv", ":ConjureLogVSplit<CR>", {noremap = true, silent = true, desc = "Conjure: log split"})
end
return {{"Olical/conjure", ft = {"clojure", "fennel", "lisp", "janet", "racket", "scheme"}, init = _1_}}
