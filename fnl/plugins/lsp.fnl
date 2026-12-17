;; Native LSP (nvim 0.11+ vim.lsp.config/enable). mason-lspconfig installs the
;; servers and enables them; completion capabilities come from blink.cmp.
(local servers [:pyright :clangd :html :clojure_lsp :ts_ls :lua_ls
                :rust_analyzer :bashls :texlab :marksman :eslint :vue_ls
                ;; grammar/spelling for markdown and LaTeX (needs java)
                :ltex_plus])

;; formatters (conform.fnl) and debug adapters (dap.fnl), installed by mason
;; latexindent comes from texlive-binextra (mason's build needs libcrypt.so.1)
(local tools [:prettierd :stylua :black :isort :shfmt :debugpy])

;; short form of a message for the end of the line. ltex spelling hits
;; ("'zenite': Encontrado possível erro de ortografia.") become just the
;; word, so a line with several typos stays short
(fn short-message [d]
  (let [first-line (. (vim.split d.message "\n") 1)
        spelling? (string.find (tostring (or d.code "")) :MORFOLOGIK 1 true)]
    (or (and spelling? (first-line:match "^'([^']+)'")) first-line)))

;; at the end of the cursor's line only (signs elsewhere): never pushes the
;; code down like virtual_lines does. full text: <leader>le / <leader>lv
(local inline-text {:current_line true :spacing 2 :format short-message})

;; conjure provides K (docs) in lisp buffers, keep it there
(local conjure-filetypes {:clojure true :fennel true})

(fn on-attach [args]
  (let [bufnr args.buf
        map (fn [mode key func desc]
              (vim.keymap.set mode key func {:silent true :buffer bufnr :desc desc}))
        telescope (require :telescope.builtin)]
    (when (not (. conjure-filetypes (. vim.bo bufnr :filetype)))
      (map :n :K vim.lsp.buf.hover "LSP hover"))
    (map :n :gd vim.lsp.buf.definition "Go to definition")
    (map :n :<leader>ld vim.lsp.buf.declaration "Go to declaration")
    (map :n :<leader>lt vim.lsp.buf.type_definition "Type definition")
    (map :n :<leader>lh vim.lsp.buf.signature_help "Signature help")
    (map :n :<leader>ln vim.lsp.buf.rename "Rename")
    (map [:n :v] :<leader>la vim.lsp.buf.code_action "Code action")
    ;; <leader>lf is conform (formatters first, LSP as fallback)
    (map :n :<leader>le vim.diagnostic.open_float "Line diagnostics")
    (map :n :<leader>lq vim.diagnostic.setloclist "Diagnostics to loclist")
    (map :n :<leader>lv
         #(let [lines? (not= false (. (vim.diagnostic.config) :virtual_lines))]
            (vim.diagnostic.config
              {:virtual_lines (if lines? false {:current_line true})
               :virtual_text (if lines? inline-text false)}))
         "Toggle full diagnostic lines")
    (map :n :<leader>lj #(vim.diagnostic.jump {:count 1 :float true}) "Next diagnostic")
    (map :n :<leader>lk #(vim.diagnostic.jump {:count -1 :float true}) "Previous diagnostic")
    ;; [d / ]d are nvim defaults
    (map :n :<leader>lw telescope.diagnostics "Workspace diagnostics")
    (map :n :<leader>lr telescope.lsp_references "References")
    (map :n :<leader>li telescope.lsp_implementations "Implementations")))

[{1 :neovim/nvim-lspconfig
  :event [:BufReadPre :BufNewFile]
  :dependencies [:williamboman/mason.nvim
                 :williamboman/mason-lspconfig.nvim
                 :WhoIsSethDaniel/mason-tool-installer.nvim
                 :saghen/blink.cmp]
  :config (fn []
            (vim.diagnostic.config
              {;; <leader>lv swaps to virtual_lines for the full text
               :virtual_text inline-text
               :virtual_lines false
               :underline true
               :update_in_insert true
               :severity_sort true
               :signs {:text {vim.diagnostic.severity.ERROR ""
                              vim.diagnostic.severity.WARN ""
                              vim.diagnostic.severity.INFO ""}}})

            (vim.lsp.config "*" {:capabilities ((. (require :blink.cmp) :get_lsp_capabilities))})
            (vim.lsp.config :html {:init_options {:provideFormatter true}})
            ;; vue_ls (v3) forwards the TypeScript side of .vue files to ts_ls,
            ;; which must attach to vue buffers with @vue/typescript-plugin
            ;; (shipped inside mason's vue-language-server)
            (vim.lsp.config :ts_ls
              {:filetypes [:javascript :javascriptreact :typescript :typescriptreact :vue]
               :init_options {:plugins [{:name "@vue/typescript-plugin"
                                         :location (.. (vim.fn.stdpath :data)
                                                       "/mason/packages/vue-language-server/node_modules/@vue/language-server")
                                         :languages [:vue]}]}})
            ;; grammar fixes show up in <leader>la (code action); "add to
            ;; dictionary" & co. are handled in config/ltex.fnl
            (let [ltex (require :config.ltex)]
              (ltex.setup-commands)
              (vim.lsp.config :ltex_plus {:filetypes [:markdown :tex :plaintex :bib :gitcommit]
                                          ;; the JVM's default max heap is 1/4 of RAM (~4GB
                                          ;; here) and G1 never gives it back: one session
                                          ;; reached 2GB. 512m is vscode-ltex's default
                                          :cmd_env {:JAVA_OPTS "-Xms64m -Xmx512m -XX:+UseSerialGC"}
                                          :settings (ltex.settings)}))
            (vim.lsp.config :clojure_lsp
              {:before_init (fn [params] (set params.workDoneToken :1))
               :root_dir (fn [bufnr on-dir]
                           (on-dir (or (vim.fs.root bufnr [:project.clj :deps.edn :build.boot
                                                           :shadow-cljs.edn :bb.edn :.git])
                                       (vim.uv.cwd))))})

            ((. (require :mason) :setup) {})
            ;; installs the servers and calls vim.lsp.enable for them
            ;; rust_analyzer is installed here but started by rustaceanvim (rust.fnl)
            ((. (require :mason-lspconfig) :setup) {:ensure_installed servers
                                                     :automatic_enable {:exclude [:rust_analyzer]}})
            (let [mti (require :mason-tool-installer)]
              (mti.setup {:ensure_installed tools})
              ;; its own check hooks VimEnter, which has passed when this
              ;; loads on the first file opened later
              (when (= vim.v.vim_did_enter 1) (mti.run_on_start)))

            (vim.api.nvim_create_autocmd :LspAttach
              {:group (vim.api.nvim_create_augroup :user-lsp-attach {:clear true})
               :callback on-attach}))}

 ;; lua_ls knows about the nvim runtime and plugins
 {1 :folke/lazydev.nvim
  :ft :lua
  :opts {:library [{:path "${3rd}/luv/library" :words ["vim%.uv"]}]}}]
