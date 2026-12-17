;; LuaSnip: my snippets live in fnl/snippets/<filetype>.fnl (compiled to
;; lua/snippets/), plus friendly-snippets. Autosnippets expand as you type.
[{1 :L3MON4D3/LuaSnip
  :version "v2.*"
  :lazy true
  :config (fn []
            (let [ls (require :luasnip)]
              (ls.setup {:enable_autosnippets true
                         ;; select text, <Tab>, then expand a snippet: the
                         ;; selection lands in its $TM_SELECTED_TEXT / LS_SELECT_RAW
                         :store_selection_keys :<Tab>
                         :update_events [:TextChanged :TextChangedI]})
              ;; my own tex snippets (fnl/snippets/tex.fnl) replace the noisy friendly ones
              ((. (require :luasnip.loaders.from_vscode) :lazy_load) {:exclude [:tex :latex :plaintex]})
              ((. (require :luasnip.loaders.from_lua) :lazy_load)
               {:paths [(.. (vim.fn.stdpath :config) "/lua/snippets")]})))}

 {1 :saghen/blink.compat
  :version "*"
  :lazy true}

 {1 :saghen/blink.cmp
  :version "*"
  :lazy false

  :dependencies [:rafamadriz/friendly-snippets
                 :PaterJason/cmp-conjure
                 :mikavilpas/blink-ripgrep.nvim
                 :L3MON4D3/LuaSnip]

  :opts {:enabled (fn []
                    (let [filetype vim.bo.filetype
                          buftype vim.bo.buftype
                          bufname (vim.api.nvim_buf_get_name 0)
                          completion vim.b.completion]
                      (or
                        ;; the : / ? cmdline always completes, whatever buffer is current
                        (= (. (vim.api.nvim_get_mode) :mode) :c)
                        (and
                          ;; not in the file trees or Telescope
                          (not (or (= filetype "neo-tree")
                                   (= filetype "oil")
                                   (= filetype "TelescopePrompt")))
                          ;; not in prompt buffers
                          (not (= buftype "prompt"))
                          ;; not in unnamed buffers
                          (not (= bufname ""))
                          ;; per-buffer override: vim.b.completion = false
                          (not (= completion false))))))
         :keymap {:preset :enter
                  :<Tab> [:snippet_forward :select_next :fallback]
                  :<S-Tab> [:snippet_backward :select_prev :fallback]}

         :appearance {:use_nvim_cmp_as_default true
                      :nerd_font_variant :mono}

         :completion {:ghost_text {:enabled true}
                      :menu {:draw {:columns [[:kind_icon]
                                              {1 :label
                                               2 :label_description
                                               :gap 1}
                                              [:source_name]]}}}

         :snippets {:preset :luasnip}

         ;; : and / completion; menu pops up as you type, <Tab> cycles
         :cmdline {:enabled true
                   :keymap {:preset :cmdline}
                   :completion {:menu {:auto_show true}
                                :list {:selection {:preselect false}}}}

         :sources {:default [:lsp :path :snippets :buffer :conjure :ripgrep]
                   :providers {;; autosnippets expand by themselves, keep them out of the menu
                               :snippets {:opts {:show_autosnippets false}}
                               :conjure {:name :conjure
                                         :module :blink.compat.source
                                         :score_offset -3}
                               :ripgrep {:module :blink-ripgrep
                                         :name :Ripgrep
                                         :score_offset -3}}}}}]
