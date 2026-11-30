[{1 :tpope/vim-fugitive
  :cmd [:Git :G :Gdiffsplit :Gvdiffsplit :Gread :Gwrite :GBrowse]
  :keys [{1 :<leader>gg 2 :<cmd>Git<CR> :desc "Git status (fugitive)"}
         {1 :<leader>gd 2 :<cmd>Gvdiffsplit<CR> :desc "Git diff of current file"}
         {1 :<leader>gB 2 "<cmd>Git blame<CR>" :desc "Git blame (whole file)"}]}]
