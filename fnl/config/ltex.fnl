;; Client side of ltex_plus's code actions. "Add to dictionary", "Disable rule"
;; and "Hide false positive" are commands the client must run; coc-ltex used to
;; handle them, native LSP needs this.
;;
;; Words/rules are kept one per line in spell/ltex/<kind>.<lang>.txt inside this
;; config (so they live in the dotfiles repo) and sent to ltex as lists.

(local dir (.. (vim.fn.stdpath :config) "/spell/ltex"))

;; settings key -> file prefix
(local kinds {:dictionary :dictionary
              :disabledRules :disabledRules
              :hiddenFalsePositives :hiddenFalsePositives})

(fn file-for [kind lang]
  (.. dir "/" kind "." lang ".txt"))

(fn settings []
  "ltex settings with the entries of every spell/ltex/*.txt file"
  (let [ltex {:language :auto}]
    (each [key prefix (pairs kinds)]
      (let [by-lang {}]
        (each [_ path (ipairs (vim.fn.glob (.. dir "/" prefix ".*.txt") false true))]
          (let [lang (: (vim.fs.basename path) :match (.. "^" prefix "%.(.+)%.txt$"))]
            (when lang (tset by-lang lang (vim.fn.readfile path)))))
        (tset ltex key by-lang)))
    {: ltex}))

(fn append [kind by-lang]
  "by-lang: {lang [entries]} as ltex sends it; appends to the files"
  (vim.fn.mkdir dir :p)
  (each [lang entries (pairs (or by-lang {}))]
    (let [path (file-for kind lang)
          existing (if (= (vim.fn.filereadable path) 1) (vim.fn.readfile path) [])
          seen (collect [_ e (ipairs existing)] e true)
          new (icollect [_ e (ipairs entries)] (when (not (. seen e)) e))]
      (when (> (length new) 0)
        (vim.fn.writefile new path :a)))))

(fn reload [client]
  ;; lists must be replaced, not merged index by index
  (set client.settings (vim.tbl_extend :force (or client.settings {}) (settings)))
  (client:notify :workspace/didChangeConfiguration {:settings client.settings}))

(fn handler [kind field msg]
  (fn [command ctx]
    (let [arg (. command.arguments 1)
          client (vim.lsp.get_client_by_id ctx.client_id)]
      (append kind (. arg field))
      (when client (reload client))
      (vim.notify (.. "ltex: " msg) vim.log.levels.INFO))))

(fn setup-commands []
  (tset vim.lsp.commands :_ltex.addToDictionary
        (handler :dictionary :words "added to dictionary"))
  (tset vim.lsp.commands :_ltex.disableRules
        (handler :disabledRules :ruleIds "rule disabled"))
  (tset vim.lsp.commands :_ltex.hideFalsePositives
        (handler :hiddenFalsePositives :falsePositives "false positive hidden")))

{: settings : setup-commands}
