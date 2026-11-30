;; rustaceanvim runs rust-analyzer itself (mason-lspconfig skips it) and
;; provides the neotest adapter for Rust (neotest.fnl). It is a filetype
;; plugin that loads on its own when a Rust file opens, so no lazy trigger.
[{1 :mrcjkb/rustaceanvim
  :version "^9"
  :lazy false
  :init (fn []
          (set vim.g.rustaceanvim
               {:server {:cmd [(.. (vim.fn.stdpath :data) "/mason/bin/rust-analyzer")]
                         :capabilities ((. (require :blink.cmp) :get_lsp_capabilities))}}))}]
