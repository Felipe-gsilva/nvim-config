(fn builtin [picker opts]
  #((. (require :telescope.builtin) picker) opts))

[{1 :nvim-telescope/telescope.nvim
  :cmd :Telescope
  :dependencies [:nvim-telescope/telescope-ui-select.nvim
                 {1 :nvim-telescope/telescope-fzf-native.nvim :build "make"}
                 :nvim-lua/plenary.nvim]
  :keys [{1 :<C-p> 2 (builtin :find_files) :desc "Find files"}
         {1 :<leader>ff 2 (builtin :find_files) :desc "Find files"}
         {1 :<leader>fg 2 (builtin :live_grep) :desc "Live grep"}
         {1 :<leader>fw 2 (builtin :grep_string) :mode [:n :x] :desc "Grep word/selection"}
         {1 :<leader>fb 2 (builtin :buffers) :desc "Buffers"}
         {1 :<leader>fo 2 (builtin :oldfiles {:only_cwd true}) :desc "Recent files"}
         {1 :<leader>fr 2 (builtin :resume) :desc "Resume last search"}
         {1 :<leader>fk 2 (builtin :keymaps) :desc "Keymaps"}
         {1 :<leader>fh 2 (builtin :help_tags) :desc "Help tags"}]
  :config (fn []
            (let [telescope (require :telescope)
                  themes (require :telescope.themes)]
              (telescope.setup {:defaults {:file_ignore_patterns ["node_modules"]
                                           :vimgrep_arguments ["rg"
                                                               "--color=never"
                                                               "--no-heading"
                                                               "--with-filename"
                                                               "--line-number"
                                                               "--column"
                                                               "--smart-case"
                                                               "--iglob"
                                                               "!.git"
                                                               "--hidden"]}
                                :extensions {:ui-select {1 (themes.get_dropdown {})}}
                                :pickers {:find_files {:find_command ["rg"
                                                                      "--files"
                                                                      "--iglob"
                                                                      "!.git"
                                                                      "--hidden"]}}})
              (telescope.load_extension "ui-select")
              (pcall (fn [] (telescope.load_extension "fzf")))))}]
