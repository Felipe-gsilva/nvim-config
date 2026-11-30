;; a list runs every formatter in order; prettier is only a fallback for prettierd
(local prettier {1 :prettierd 2 :prettier :stop_after_first true})

[{1 :stevearc/conform.nvim
  :event [:BufWritePre]
  :cmd [:ConformInfo]
  :keys [{1 :<leader>lf
          2 (fn [] ((. (require :conform) :format) {:async true :lsp_format "fallback"}))
          :desc "Format Buffer"}
         {1 :<leader>cf
          2 (fn [] ((. (require :conform) :format) {:async true :lsp_format "fallback"}))
          :desc "Format Buffer"}]
  :opts {:formatters_by_ft {:javascript prettier
                            :typescript prettier
                            :javascriptreact prettier
                            :typescriptreact prettier
                            :json prettier
                            :yaml prettier
                            :markdown prettier
                            :lua [:stylua]
                            :python [:isort :black]
                            :rust [:rustfmt]
                            :sh [:shfmt]
                            :bash [:shfmt]
                            :tex [:latexindent]
                            ;; fnlfmt and latexindent come from pacman (fnlfmt, texlive-binextra)
                            :fennel [:fnlfmt]}
         ;; clojure, c/c++ and the rest fall back to the LSP formatter
         :formatters {:shfmt {:prepend_args ["-i" "2"]}}}}]
