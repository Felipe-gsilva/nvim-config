;; nvim-treesitter `main` branch: it only installs parsers; highlighting and
;; indentation are turned on per buffer with the built-in vim.treesitter.
(local parsers [:bash :c_sharp :clojure :commonlisp :rust :zig :cpp :python :c
                :dockerfile :fennel :gdscript :html :java :javascript :typescript
                :tsx :json :lua :latex :markdown :markdown_inline :yaml])

[{1 :nvim-treesitter/nvim-treesitter
  :branch :main
  :lazy false
  :build ":TSUpdate"
  :config (fn []
            ((. (require :nvim-treesitter) :install) parsers)
            (vim.api.nvim_create_autocmd :FileType
              {:group (vim.api.nvim_create_augroup :user-treesitter {:clear true})
               :callback (fn [args]
                           ;; no parser for this filetype: leave the buffer alone
                           (when (pcall vim.treesitter.start args.buf)
                             (tset (. vim.bo args.buf) :indentexpr
                                   "v:lua.require'nvim-treesitter'.indentexpr()")))}))}]
