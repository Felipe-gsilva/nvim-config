[{1 :Olical/conjure
  ;; master is frozen (last commit asks users to move to main)
  :ft [:clojure :fennel :lisp :janet :racket :scheme]
  :init (fn []
          (set vim.g.conjure#mapping#doc_word "K")
          (set vim.g.conjure#client#clojure#nrepl#eval#auto_require false)
          (set vim.g.conjure#client#clojure#nrepl#connection#auto_repl#enabled false)
          (vim.keymap.set :n "<leader>ef" ":ConjureEvalFile<CR>" {:desc "Conjure: eval file"})
          (vim.keymap.set :n "<leader>eb" ":ConjureEvalBuf<CR>" {:desc "Conjure: eval buffer"})
          (vim.keymap.set :n "<leader>er" ":ConjureEvalCurrentForm<CR>" {:desc "Conjure: eval form"})
          (vim.keymap.set :n "<leader>sv" ":ConjureLogVSplit<CR>" {:noremap true :silent true :desc "Conjure: log split"}))}]
