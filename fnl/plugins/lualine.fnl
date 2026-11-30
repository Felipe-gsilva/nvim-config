(local {: autoload} (require :nfnl.module))
(local lsp (autoload :config.lsp))

(fn lsp_connection []
  (let [message (lsp.get-progress-message)]
    (if
      (or (= message.status "begin")
          (= message.status "report"))
      (.. message.msg " : " message.percent "%% ")
      (= message.status "end")
      ""
      (and (= message.status "")
           (not (vim.tbl_isempty (vim.lsp.get_clients {:bufnr 0}))))
      ""
      "")))

[{1 :nvim-lualine/lualine.nvim
  :event "VimEnter"
  :config (fn []
            (let [lualine (require :lualine)]
              (lualine.setup
                {:options {:theme "auto"
                           :icons_enabled true
                           :section_separators ["" ""]
                           :component_separators ["" ""]
                           ;; no winbar on sidebars, panels and the dashboard
                           :disabled_filetypes {:winbar [:dashboard :neo-tree :aerial :Trouble :undotree
                                                         :diff :fugitive :dapui_scopes :dapui_breakpoints
                                                         :dapui_stacks :dapui_watches :dap-repl :dapui_console
                                                         :neotest-summary :help :qf]}}
                 :sections {:lualine_a []
                            :lualine_b [[:mode {:upper true}]]
                            :lualine_c [[:branch]
                                        {1 :filename
                                         :file_status true
                                         :path 1
                                         :shorting_target 40}]
                            :lualine_x [{1 :diagnostics
                                         :sections [:error :warn :info :hint]
                                         :sources [:nvim_lsp]}
                                        [lsp_connection]
                                        :location
                                        :filetype]
                            :lualine_y [:encoding]
                            :lualine_z []}
                 :winbar {:lualine_c [{1 :filename :path 1 :symbols {:modified "●"}}
                                      {1 :aerial :sep " > "}]}
                 :inactive_winbar {:lualine_c [{1 :filename :path 1}]}
                 :inactive_sections {:lualine_a []
                                     :lualine_b []
                                     :lualine_c [{1 :filename
                                                  :file_status true
                                                  :path 1}]
                                     :lualine_x []
                                     :lualine_y []
                                     :lualine_z []}})))}]
