(local {: autoload} (require :nfnl.module))
(local core (autoload :nfnl.core))

;space is reserved to be lead
(vim.keymap.set :n :<space> :<nop> {:noremap true})

;sets a nvim global options
(let [options
      {:expandtab true
       :tabstop 2
       :shiftwidth 2
       :softtabstop 2
       :completeopt "menuone,noselect"
       :ignorecase true
       :smartcase true
       :clipboard "unnamedplus"
       :ruler true
       :number true
       :relativenumber true
       :signcolumn "yes"
       :termguicolors true
       :conceallevel 2
       ;undo history survives closing the file (undotree relies on it)
       :undofile true
       :scrolloff 8
       :splitright true
       :splitbelow true
       :updatetime 250
       :cursorline true}]
  (each [option value (pairs options)]
    (core.assoc vim.o option value)))

;file windows always get the gutter back: the dashboard turns numbers and the
;sign column off in its window, and a file opened from it would inherit that
(vim.api.nvim_create_autocmd :BufWinEnter
  {:group (vim.api.nvim_create_augroup :file-gutter {:clear true})
   :callback (fn []
               (when (and (= vim.bo.buftype "") (not= vim.bo.filetype "dashboard"))
                 (set vim.wo.number vim.go.number)
                 (set vim.wo.relativenumber vim.go.relativenumber)
                 (set vim.wo.signcolumn vim.go.signcolumn)))})

;setting vim.g options
(set vim.g.loaded_perl_provider 0)
(set vim.g.loaded_ruby_provider 0)

;centered navigation
(vim.keymap.set :n :<C-d> :<C-d>zz)
(vim.keymap.set :n :<C-u> :<C-u>zz)
(vim.keymap.set :n :n :nzzzv)
(vim.keymap.set :n :N :Nzzzv)

;buffers: list with <leader>fb (telescope), cycle with ]b / [b (nvim defaults)
(vim.keymap.set :n :<leader>bd :<cmd>bdelete<CR> {:desc "Close buffer"})
(vim.keymap.set :n :<leader>bD :<cmd>bdelete!<CR> {:desc "Close buffer (discard changes)"})
(vim.keymap.set :n :<leader>bb :<C-^> {:desc "Alternate buffer"})
(vim.keymap.set :n :<leader>bo
  (fn []
    ;closes every other listed buffer, keeping the ones with unsaved changes
    (let [current (vim.api.nvim_get_current_buf)]
      (each [_ buf (ipairs (vim.api.nvim_list_bufs))]
        (when (and (not= buf current)
                   (. vim.bo buf :buflisted)
                   (not (. vim.bo buf :modified)))
          (vim.api.nvim_buf_delete buf {})))))
  {:desc "Close other buffers"})

;prose: long lines wrap at word boundaries and j/k move by screen line
;(with a count, 5j still jumps real lines)
(vim.api.nvim_create_autocmd :FileType
  {:group (vim.api.nvim_create_augroup :prose {:clear true})
   :pattern [:markdown :tex :text]
   :callback (fn []
               (set vim.wo.linebreak true)
               (set vim.wo.breakindent true)
               (vim.keymap.set [:n :x] :j "v:count == 0 ? 'gj' : 'j'" {:buffer true :expr true})
               (vim.keymap.set [:n :x] :k "v:count == 0 ? 'gk' : 'k'" {:buffer true :expr true}))})

;highlight on yank
(let [yank_group (vim.api.nvim_create_augroup :highlight_yank {:clear true})]
  (vim.api.nvim_create_autocmd :TextYankPost
    {:group yank_group
     :pattern "*"
     ;; vim.hl.on_yank was renamed to hl_op in nvim 0.13
     :callback (fn [] ((or vim.hl.hl_op vim.hl.on_yank) {:higroup :IncSearch :timeout 150}))}))

(require :config.logseq)

{}
