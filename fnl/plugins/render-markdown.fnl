[{1 :MeanderingProgrammer/render-markdown.nvim
  :dependencies [:nvim-treesitter/nvim-treesitter
                 :nvim-tree/nvim-web-devicons]
  :ft [:markdown]
  :keys [{1 :<leader>m 2 "<cmd>RenderMarkdown toggle<CR>" :ft :markdown :desc "Toggle markdown render"}]
  :opts {:latex {:enabled true}
         :checkbox {:enabled true
                    :unchecked {:icon "󰄱 " :highlight :RenderMarkdownUnchecked}
                    :checked {:icon "󰱒 "
                              :highlight :RenderMarkdownChecked
                              :scope_highlight "@markup.strikethrough"}
                    :custom {:doing {:raw "[-]"
                                     :rendered "󰥔 "
                                     :highlight :RenderMarkdownTodo}
                             :later {:raw "[>]"
                                     :rendered "󰒲 "
                                     :highlight :Comment}}}}}]
