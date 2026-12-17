;; oil.nvim: edit a directory like a buffer. Rename/move/delete files by
;; editing lines, then :w to apply (it asks before touching the disk).
;;   -     open the parent directory of the current file (again: go up)
;;   <CR>  open file/dir      g.  toggle hidden files     g?  help
;;   <C-p> preview            <C-c> close
;; neo-tree stays as the sidebar; oil also opens on `nvim <dir>`.
[{1 :stevearc/oil.nvim
  :lazy false
  :dependencies [:nvim-tree/nvim-web-devicons]
  :opts {:default_file_explorer true
         :columns [:icon]
         :view_options {:show_hidden true}
         :skip_confirm_for_simple_edits false}
  :keys [{1 :- 2 :<cmd>Oil<CR> :desc "Open parent directory (oil)"}]}]
