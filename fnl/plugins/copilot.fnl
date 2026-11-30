[{1 :zbirenbaum/copilot.lua
  :event :InsertEnter
  :cmd :Copilot
  :config true
  :opts {:suggestion {:auto_trigger true
                      :keymap {:accept :<c-j> :next :<c-n> :prev :<c-p>}}
         ;; every code filetype (copilot.lua already skips markdown, yaml,
         ;; help, gitcommit...), except .env files, which hold secrets
         :filetypes {:sh #(not (string.match (vim.fs.basename (vim.api.nvim_buf_get_name 0)) "^%.env"))
                     :text false
                     :tex false}}}]
