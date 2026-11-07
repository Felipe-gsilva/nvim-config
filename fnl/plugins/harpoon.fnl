;; <leader>1-4 jump to marked files (keeps <C-w> windows and <C-r> redo intact)
(fn hlist [] (: (require :harpoon) :list))

[{1 :ThePrimeagen/harpoon
  :branch "harpoon2"
  :dependencies [:nvim-lua/plenary.nvim]
  :opts {}
  :keys [{1 :<leader>a 2 #(: (hlist) :add) :desc "Harpoon: mark file"}
         {1 :<C-q> 2 #(let [harpoon (require :harpoon)]
                        (harpoon.ui:toggle_quick_menu (harpoon:list)))
          :desc "Harpoon: menu"}
         {1 :<leader>1 2 #(: (hlist) :select 1) :desc "Harpoon: file 1"}
         {1 :<leader>2 2 #(: (hlist) :select 2) :desc "Harpoon: file 2"}
         {1 :<leader>3 2 #(: (hlist) :select 3) :desc "Harpoon: file 3"}
         {1 :<leader>4 2 #(: (hlist) :select 4) :desc "Harpoon: file 4"}
         {1 :<C-S-P> 2 #(: (hlist) :prev) :desc "Harpoon: previous"}
         {1 :<C-S-N> 2 #(: (hlist) :next) :desc "Harpoon: next"}]}]
