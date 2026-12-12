;; in the tree:
;;   <CR> / double-click on a pdf or image opens it outside nvim
;;   O opens any file outside nvim
;; pdf -> zathura, image -> feh, anything else -> xdg-open
(local image-exts {:png true :jpg true :jpeg true :gif true :webp true
                   :bmp true :tiff true :ico true})

(fn ext-of [path]
  (: (vim.fn.fnamemodify path ":e") :lower))

(fn external? [path]
  (let [ext (ext-of path)]
    (or (= ext :pdf) (= (. image-exts ext) true))))

(fn open-external [state]
  (let [node (state.tree:get_node)
        path (node:get_id)
        ext (ext-of path)
        cmd (if (= ext :pdf) [:zathura path]
                (. image-exts ext) [:feh :--scale-down :--auto-zoom path]
                [:xdg-open path])]
    (if (= node.type :directory)
        (vim.notify "O: not a file" vim.log.levels.WARN)
        (vim.system cmd {:detach true}))))

;; like the default `open`, but sends pdfs/images to open-external
(fn smart-open [state]
  (let [node (state.tree:get_node)]
    (if (and (= node.type :file) (external? (node:get_id)))
        (open-external state)
        ((. (require :neo-tree.sources.filesystem.commands) :open) state))))

[{1 :nvim-neo-tree/neo-tree.nvim
   :branch "v3.x"
   :cmd :Neotree
   :dependencies [:nvim-lua/plenary.nvim
                  :nvim-tree/nvim-web-devicons
                  :MunifTanjim/nui.nvim]
   :opts {:commands {:open_external open-external}
          :window {:mappings {:O {1 :open_external
                                  :desc "open with external app (zathura/feh)"}}}
          :filesystem {:commands {:smart_open smart-open}
                       :window {:mappings {:<cr> :smart_open
                                           :<2-LeftMouse> :smart_open}}}}
   :keys [{1 :<leader>fe 2 "<cmd>Neotree toggle<CR>" :desc "File explorer (tree)"}]}]
