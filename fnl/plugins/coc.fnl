;; coc.nvim is only for prose: ltex (grammar/spelling) in markdown and LaTeX.
;; Code LSP is native (plugins/lsp.fnl); coc's own completion menu is off
;; (coc-settings.json) so it doesn't fight blink.cmp.
[{1 :neoclide/coc.nvim
  :branch :release
  :ft [:markdown :tex]
  :init (fn []
          (set vim.g.coc_global_extensions [:coc-ltex])
          (set vim.g.coc_filetype_map {:tex :latex :markdown :markdown}))
  :config (fn []
            ;; grammar fixes on the same key as LSP code actions
            (vim.api.nvim_create_autocmd :FileType
              {:pattern [:markdown :tex]
               :group (vim.api.nvim_create_augroup :user-coc {:clear true})
               :callback #(vim.keymap.set :n :<leader>la "<Plug>(coc-codeaction-cursor)"
                                          {:buffer true :desc "Grammar fix (ltex)"})}))}]
