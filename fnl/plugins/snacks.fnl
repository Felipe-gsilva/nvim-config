;; snacks.nvim, only for image rendering (kitty graphics protocol; inside tmux
;; it needs `set -g allow-passthrough on`, already in tmux.conf).
;;   - opening an image file shows the image in the buffer
;;   - images and $math$ in markdown render inline (math via pdflatex)
;;   - neo-tree's preview (P) shows images
;; Not in .tex buffers: rendered formulas hide the source while you write
;; (use <leader>p / nabla there). :checkhealth snacks tells what is missing.
[{1 :folke/snacks.nvim
  :lazy false
  :priority 1000
  :init (fn []
          ;; snacks attaches to doc buffers on a scheduled callback and skips
          ;; buffers already flagged as attached
          (vim.api.nvim_create_autocmd :FileType
            {:group (vim.api.nvim_create_augroup :user-snacks-image {:clear true})
             :pattern [:tex :plaintex]
             :callback #(tset (. vim.b $1.buf) :snacks_image_attached true)}))
  :opts {:image {:enabled true}}}]
