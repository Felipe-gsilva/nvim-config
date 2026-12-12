;; press <leader> (or <localleader>, g, [, ], z, ") and wait to see what comes next
[{1 :folke/which-key.nvim
  :event :VeryLazy
  :opts {:preset :modern
         ;; <auto> only picks up buffer-local maps (vimtex, conjure…) on buffer
         ;; events, so the first buffer can miss them. Trigger <localleader> explicitly.
         :triggers [{1 :<auto> :mode :nxso}
                    {1 :<localleader> :mode [:n :x]}]
         :spec [{1 :<leader>a :group "AI (Claude Code)"}
                {1 :<leader>b :group "buffers"}
                {1 :<leader>c :group "code"}
                {1 :<leader>d :group "debug (DAP)"}
                {1 :<leader>e :group "eval (Conjure)"}
                {1 :<leader>f :group "find"}
                {1 :<leader>g :group "git"}
                {1 :<leader>h :group "git hunks"}
                {1 :<leader>l :group "LSP"}
                {1 :<leader>q :group "session"}
                {1 :<leader>s :group "Conjure log"}
                {1 :<leader>t :group "tests"}
                {1 :<leader>x :group "diagnostics (Trouble)"}
                {1 :<localleader> :group "local (filetype)"}
                {1 :<localleader>l :group "vimtex"}]}
  :keys [{1 :<leader>? 2 #((. (require :which-key) :show) {:global false})
          :desc "Buffer-local keymaps"}]}]
