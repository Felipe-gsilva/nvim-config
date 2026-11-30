;; hunk keymaps, set per buffer when gitsigns attaches
(fn on-attach [bufnr]
  (let [gs (require :gitsigns)
        map (fn [mode lhs rhs desc]
              (vim.keymap.set mode lhs rhs {:buffer bufnr :desc desc}))]
    (map :n "]h" #(gs.nav_hunk :next) "Next git hunk")
    (map :n "[h" #(gs.nav_hunk :prev) "Previous git hunk")
    (map :n :<leader>hs gs.stage_hunk "Stage/unstage hunk")
    (map :v :<leader>hs #(gs.stage_hunk [(vim.fn.line ".") (vim.fn.line "v")]) "Stage/unstage selection")
    (map :n :<leader>hr gs.reset_hunk "Reset hunk")
    (map :v :<leader>hr #(gs.reset_hunk [(vim.fn.line ".") (vim.fn.line "v")]) "Reset selection")
    (map :n :<leader>hS gs.stage_buffer "Stage whole file")
    (map :n :<leader>hR gs.reset_buffer "Reset whole file")
    (map :n :<leader>hp gs.preview_hunk "Preview hunk")
    (map :n :<leader>hb #(gs.blame_line {:full true}) "Blame line")
    (map :n :<leader>hB gs.toggle_current_line_blame "Toggle inline blame")
    (map [:o :x] :ih gs.select_hunk "Inside hunk (text object)")))

[{1 :lewis6991/gitsigns.nvim
  :event [:BufReadPre :BufNewFile]
  :config (fn []
            (let [gitsigns (require :gitsigns)]
              (gitsigns.setup 
                {:on_attach on-attach
                 :signs {:add {:text "┃"}
                         :change { :text  "┃" }
                         :delete { :text  "_" }
                         :topdelete { :text  "‾" }
                         :changedelete { :text  "~" }
                         :untracked { :text  "┆" }}
                 :signs_staged {:add           {:text "┃"}
                                :change        {:text "┃"}
                                :delete        {:text "_"}
                                :topdelete     {:text "‾"}
                                :changedelete  {:text "~"}
                                :untracked     {:text "┆"}}
                 :signs_staged_enable true
                 :signcolumn true
                 :numhl false 
                 :linehl false 
                 :word_diff false 
                 :watch_gitdir  { :follow_files  true }
                 :auto_attach  true
                 :attach_to_untracked  false
                 :current_line_blame  false 
                 :current_line_blame_opts  {:virt_text  true
                                            :virt_text_pos "eol" ;; "eol" | "overlay" | "right_align"
                                            :delay  1000
                                            :ignore_whitespace  false
                                            :virt_text_priority  100
                                            :use_focus  true }
                 :current_line_blame_formatter  "<author> <author_time:%R> ; <summary>"
                 :sign_priority  6
                 :update_debounce  100
                 :status_formatter nil  
                 :max_file_length  10000 
                 :preview_config  {:border  "single"
                                   :style  "minimal"
                                   :relative  "cursor"
                                   :row  0
                                   :col  1 }})))}]
