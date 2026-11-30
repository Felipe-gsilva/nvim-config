;; Claude Code IDE integration (same protocol as the VS Code extension):
;; Claude sees the current file and selection, and its edits open as diffs.
;; Two ways to use it:
;;   - <leader>ac opens claude in a split inside nvim
;;   - run `claude` in a tmux pane and type /ide to attach to this nvim
;; It loads right after startup so the /ide server is always up.

(fn terminal-keys [args]
  ;; <C-j>/<C-k>/<C-l> stay with Claude (newline, kill line, redraw)
  (let [map (fn [lhs rhs desc]
              (vim.keymap.set :t lhs rhs {:buffer args.buf :desc desc}))]
    (map :<C-h> "<C-\\><C-n><Cmd>TmuxNavigateLeft<CR>" "Leave Claude, go left")
    (map :<C-q> "<C-\\><C-n>" "Leave terminal mode")))

[{1 :coder/claudecode.nvim
  :event :VeryLazy
  :cmd [:ClaudeCode :ClaudeCodeFocus :ClaudeCodeSelectModel :ClaudeCodeAdd
        :ClaudeCodeSend :ClaudeCodeTreeAdd :ClaudeCodeStatus :ClaudeCodeDiffAccept
        :ClaudeCodeDiffDeny :ClaudeCodeCloseAllDiffs]
  :init (fn []
          (vim.api.nvim_create_autocmd :FileType
            {:group (vim.api.nvim_create_augroup :user-claudecode {:clear true})
             :pattern :claudecode
             :callback terminal-keys}))
  :opts {:terminal {:provider :native
                    :split_side :right
                    :split_width_percentage 0.4}}
  :keys [{1 :<leader>ac 2 :<cmd>ClaudeCode<CR> :desc "Toggle Claude"}
         {1 :<leader>af 2 :<cmd>ClaudeCodeFocus<CR> :desc "Focus Claude"}
         {1 :<leader>ar 2 "<cmd>ClaudeCode --resume<CR>" :desc "Resume a Claude session"}
         {1 :<leader>aC 2 "<cmd>ClaudeCode --continue<CR>" :desc "Continue last Claude session"}
         {1 :<leader>am 2 :<cmd>ClaudeCodeSelectModel<CR> :desc "Select Claude model"}
         {1 :<leader>ab 2 "<cmd>ClaudeCodeAdd %<CR>" :desc "Add buffer to Claude context"}
         {1 :<leader>as 2 :<cmd>ClaudeCodeSend<CR> :mode :v :desc "Send selection to Claude"}
         {1 :<leader>as 2 :<cmd>ClaudeCodeTreeAdd<CR> :ft :neo-tree :desc "Add file to Claude context"}
         {1 :<leader>aa 2 :<cmd>ClaudeCodeDiffAccept<CR> :desc "Accept Claude diff"}
         {1 :<leader>ad 2 :<cmd>ClaudeCodeDiffDeny<CR> :desc "Deny Claude diff"}]}]
