;Logseq-style task keywords in markdown: "- TODO foo" shows as "- 󰄱 foo" and
;"- DONE foo" as "- 󰱒 foo" with the text struck through. The line under the
;cursor is left raw so it can be edited.

(local ns (vim.api.nvim_create_namespace :logseq-todo))

(local states
  {:TODO {:icon "󰄱 " :hl :RenderMarkdownUnchecked}
   :NOW {:icon "󰥔 " :hl :RenderMarkdownTodo}
   :DOING {:icon "󰥔 " :hl :RenderMarkdownTodo}
   :LATER {:icon "󰒲 " :hl :Comment}
   :DONE {:icon "󰱒 " :hl :RenderMarkdownChecked :scope :LogseqDone}
   :CANCELED {:icon "󰜺 " :hl :Comment :scope :LogseqDone}})

(fn set-highlights []
  (let [cmt (vim.api.nvim_get_hl 0 {:name :Comment :link false})]
    (vim.api.nvim_set_hl 0 :LogseqDone {:fg cmt.fg :strikethrough true})))

(fn render [buf]
  (when (vim.api.nvim_buf_is_valid buf)
    (vim.api.nvim_buf_clear_namespace buf ns 0 -1)
    (let [cursor (if (= buf (vim.api.nvim_get_current_buf))
                     (- (vim.fn.line ".") 1)
                     -1)]
      (each [i line (ipairs (vim.api.nvim_buf_get_lines buf 0 -1 false))]
        (let [row (- i 1)
              (start kw) (line:match "^%s*[-*+]%s+()(%u+)")
              state (and kw (. states kw))]
          (when (and state (not= row cursor))
            (let [kw-end (+ start (length kw) -1)
                  nxt (line:sub (+ kw-end 1) (+ kw-end 1))]
              (when (or (= nxt "") (= nxt " "))
                (let [conceal-end (if (= nxt " ") (+ kw-end 1) kw-end)]
                  (vim.api.nvim_buf_set_extmark buf ns row (- start 1)
                    {:end_col conceal-end
                     :conceal ""
                     :virt_text [[state.icon state.hl]]
                     :virt_text_pos :inline})
                  (when (and state.scope (< conceal-end (length line)))
                    (vim.api.nvim_buf_set_extmark buf ns row conceal-end
                      {:end_col (length line) :hl_group state.scope})))))))))))

(local group (vim.api.nvim_create_augroup :logseq-todo {:clear true}))

(set-highlights)
(vim.api.nvim_create_autocmd :ColorScheme {: group :callback set-highlights})

(vim.api.nvim_create_autocmd :FileType
  {: group
   :pattern :markdown
   :callback (fn [ev]
               (vim.api.nvim_create_autocmd
                 [:BufEnter :TextChanged :TextChangedI :CursorMoved :CursorMovedI]
                 {: group :buffer ev.buf :callback #(render ev.buf)})
               (render ev.buf))})

{}
