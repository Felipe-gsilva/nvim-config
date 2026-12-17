;; LaTeX snippets (loaded by LuaSnip, see plugins/cmp.fnl).
;;
;; Regular snippets show up in the completion menu: type the trigger, pick it,
;; then <Tab>/<S-Tab> jump between the fields.
;;
;; Autosnippets expand by themselves as you type:
;;   in text:  mk -> $…$   dm -> \[ … \]
;;   in math:  // -> \frac   sr -> ^2   td -> ^{}   __ -> _{}   ;a -> \alpha ...
;; Math detection uses treesitter, so "in math" means inside $…$, \[…\],
;; equation/align… and outside \text{}.

(local ls (require :luasnip))
(local s ls.snippet)
(local t ls.text_node)
(local i ls.insert_node)
(local f ls.function_node)
(local d ls.dynamic_node)
(local sn ls.snippet_node)
(local fmta (. (require :luasnip.extras.fmt) :fmta))
(local rep (. (require :luasnip.extras) :rep))

;;; context

(local math-nodes {:inline_formula true
                   :displayed_equation true
                   :math_environment true})

(fn in-math? []
  (let [[row col] (vim.api.nvim_win_get_cursor 0)
        ok? (pcall vim.treesitter.get_parser 0 :latex)]
    (when ok?
      ;; look at the char just typed, not the one under the cursor
      (var node (vim.treesitter.get_node {:pos [(- row 1) (math.max 0 (- col 1))]
                                          :ignore_injections false}))
      (var result false)
      (while node
        (let [ty (node:type)]
          (if (= ty :text_mode)
              (set node nil)
              (. math-nodes ty)
              (do (set result true) (set node nil))
              (set node (node:parent)))))
      result)))

(fn in-text? [] (not (in-math?)))

;; text selected with <Tab> before expanding (store_selection_keys), or a new field
(fn selected-or-insert [_ parent]
  (let [raw (or parent.snippet.env.LS_SELECT_RAW [])]
    (if (> (length raw) 0)
        (sn nil [(t raw)])
        (sn nil [(i 1)]))))

;;; helpers

(fn auto [trig nodes]
  "math-only autosnippet, fires anywhere (also right after a letter: xsr -> x^2)"
  (s {:trig trig :wordTrig false} nodes {:condition in-math?}))

(fn math-word [trig nodes]
  "math-only autosnippet that only fires when not right after a letter or \\,
  so typing \\mathbb or \\sum by hand doesn't expand again"
  (s {:trig (.. "([^%a\\])" trig) :trigEngine :pattern :wordTrig false}
     [(f (fn [_ snip] (. snip.captures 1))) (unpack nodes)]
     {:condition in-math?}))

(fn sym [trig cmd] (auto trig [(t cmd)]))

(fn env [trig name ?doc]
  (s {:trig trig :desc (or ?doc name)}
     (fmta (.. "\\begin{" name "}\n\t<>\n\\end{" name "}") [(i 0)])))

;;; regular snippets (completion menu)

(local snippets
  [(s {:trig :beg :desc "\\begin{…} … \\end{…}"}
      (fmta "\\begin{<>}\n\t<>\n\\end{<>}" [(i 1) (i 0) (rep 1)]))
   (env :eq :equation)
   (env :eqs :equation*)
   (env :ali :align*)
   (env :alin :align "align (numbered)")
   (env :gat :gather*)
   (env :cas :cases)
   (env :pmat :pmatrix)
   (env :bmat :bmatrix)
   (env :cen :center)
   (env :ab :abstract)
   (s {:trig :item :desc "itemize"}
      (fmta "\\begin{itemize}\n\t\\item <>\n\\end{itemize}" [(i 0)]))
   (s {:trig :enum :desc "enumerate"}
      (fmta "\\begin{enumerate}\n\t\\item <>\n\\end{enumerate}" [(i 0)]))
   (s {:trig :desc :desc "description"}
      (fmta "\\begin{description}\n\t\\item[<>] <>\n\\end{description}" [(i 1) (i 0)]))
   (s {:trig :fig :desc "figure + includegraphics"}
      (fmta "\\begin{figure}[<>]\n\t\\centering\n\t\\includegraphics[width=<>\\linewidth]{<>}\n\t\\caption{<>}\n\t\\label{fig:<>}\n\\end{figure}"
            [(i 1 :htbp) (i 2 :0.8) (i 3) (i 4) (i 0)]))
   (s {:trig :tab :desc "table + tabular"}
      (fmta "\\begin{table}[<>]\n\t\\centering\n\t\\caption{<>}\n\t\\label{tab:<>}\n\t\\begin{tabular}{<>}\n\t\t<>\n\t\\end{tabular}\n\\end{table}"
            [(i 1 :htbp) (i 2) (i 3) (i 4 :c|c) (i 0)]))
   (s {:trig :frame :desc "beamer frame"}
      (fmta "\\begin{frame}{<>}\n\t<>\n\\end{frame}" [(i 1) (i 0)]))
   (s {:trig :thm :desc "theorem"}
      (fmta "\\begin{theorem}[<>]\n\t<>\n\\end{theorem}" [(i 1) (i 0)]))
   (s {:trig :prf :desc "proof"}
      (fmta "\\begin{proof}\n\t<>\n\\end{proof}" [(i 0)]))
   (s {:trig :sec :desc "section + label"}
      (fmta "\\section{<>}\n\\label{sec:<>}\n\n<>" [(i 1) (i 2) (i 0)]))
   (s {:trig :ssec :desc "subsection + label"}
      (fmta "\\subsection{<>}\n\\label{sec:<>}\n\n<>" [(i 1) (i 2) (i 0)]))
   (s {:trig :sssec :desc "subsubsection"}
      (fmta "\\subsubsection{<>}\n\n<>" [(i 1) (i 0)]))
   (s {:trig :bf :desc "\\textbf (wraps <Tab>-selected text)"}
      (fmta "\\textbf{<>}" [(d 1 selected-or-insert)]))
   (s {:trig :it :desc "\\textit (wraps <Tab>-selected text)"}
      (fmta "\\textit{<>}" [(d 1 selected-or-insert)]))
   (s {:trig :em :desc "\\emph (wraps <Tab>-selected text)"}
      (fmta "\\emph{<>}" [(d 1 selected-or-insert)]))
   (s {:trig :tt :desc "\\texttt"} (fmta "\\texttt{<>}" [(d 1 selected-or-insert)]))
   (s {:trig :ref :desc "\\ref"} (fmta "\\ref{<>}" [(i 1)]))
   (s {:trig :eqref :desc "\\eqref"} (fmta "\\eqref{eq:<>}" [(i 1)]))
   (s {:trig :cite :desc "\\cite"} (fmta "\\cite{<>}" [(i 1)]))
   (s {:trig :lab :desc "\\label"} (fmta "\\label{<>}" [(i 1)]))
   (s {:trig :pkg :desc "\\usepackage"} (fmta "\\usepackage{<>}" [(i 1)]))
   (s {:trig :doc :desc "article skeleton"}
      (fmta "\\documentclass[11pt]{article}\n\\usepackage[utf8]{inputenc}\n\\usepackage[brazil,english]{babel}\n\\usepackage{amsmath, amssymb, amsthm}\n\\usepackage{graphicx}\n\\usepackage{hyperref}\n\n\\title{<>}\n\\author{<>}\n\\date{\\today}\n\n\\begin{document}\n\\maketitle\n\n<>\n\n\\end{document}"
            [(i 1) (i 2) (i 0)]))])

;;; autosnippets

(local greek
  {";a" :alpha ";b" :beta ";g" :gamma ";G" :Gamma ";d" :delta ";D" :Delta
   ";e" :varepsilon ";z" :zeta ";h" :eta ";t" :theta ";T" :Theta
   ";k" :kappa ";l" :lambda ";L" :Lambda ";m" :mu ";n" :nu ";x" :xi
   ";p" :pi ";P" :Pi ";r" :rho ";s" :sigma ";S" :Sigma ";u" :tau
   ";f" :varphi ";F" :Phi ";c" :chi ";y" :psi ";Y" :Psi
   ";o" :omega ";O" :Omega})

;; fire anywhere in math
(local symbols
  {"->" "\\to" "<-" "\\leftarrow" "=>" "\\implies"
   "<=" "\\leq" ">=" "\\geq" "!=" "\\neq" "~~" "\\approx" "~=" "\\simeq"
   "..." "\\dots" "xx" "\\times" "**" "\\cdot" "ooo" "\\infty" "+-" "\\pm"
   "AA" "\\forall" "EE" "\\exists" "sub=" "\\subseteq"})

;; word-like: only when not right after a letter or \ (so \cup typed by hand stays)
(local word-symbols
  {:iff "\\iff" :inn "\\in" :notin "\\notin" :cup "\\cup" :cap "\\cap"
   :nabl "\\nabla" :part "\\partial"})

(local autosnippets
  [;; text -> math
   (s {:trig :mk :desc "inline math"} (fmta "$<>$" [(i 1)]) {:condition in-text?})
   (s {:trig :dm :desc "display math"} (fmta "\\[\n\t<>\n\\]" [(i 1)]) {:condition in-text?})

   ;; fractions, powers, indices
   (auto "//" (fmta "\\frac{<>}{<>}" [(i 1) (i 2)]))
   (auto :sr [(t "^2")])
   (auto :cb [(t "^3")])
   (auto :invs [(t "^{-1}")])
   (auto :td (fmta "^{<>}" [(i 1)]))
   (auto "__" (fmta "_{<>}" [(i 1)]))
   (math-word :sq (fmta "\\sqrt{<>}" [(i 1)]))

   ;; big operators
   (math-word :sum (fmta "\\sum_{<>}^{<>}" [(i 1 "i=1") (i 2 :n)]))
   (math-word :prod (fmta "\\prod_{<>}^{<>}" [(i 1 "i=1") (i 2 :n)]))
   (math-word :int (fmta "\\int_{<>}^{<>} <> \\,d<>" [(i 1) (i 2) (i 3) (i 4 :x)]))
   (math-word :lim (fmta "\\lim_{<> \\to <>}" [(i 1 :n) (i 2 "\\infty")]))

   ;; delimiters (no bracket in the trigger: autopairs would add a stray one)
   (auto :lrp (fmta "\\left( <> \\right)" [(i 1)]))
   (auto :lrb (fmta "\\left[ <> \\right]" [(i 1)]))
   (auto :lrc (fmta "\\left\\{ <> \\right\\}" [(i 1)]))
   (auto :lrv (fmta "\\left| <> \\right|" [(i 1)]))
   (auto :lra (fmta "\\langle <> \\rangle" [(i 1)]))

   ;; fonts and accents
   (math-word :bb (fmta "\\mathbb{<>}" [(i 1)]))
   (math-word :cal (fmta "\\mathcal{<>}" [(i 1)]))
   (math-word :rm (fmta "\\mathrm{<>}" [(i 1)]))
   (math-word :tt (fmta "\\text{<>}" [(i 1)]))
   (math-word :hat (fmta "\\hat{<>}" [(i 1)]))
   (math-word :bar (fmta "\\overline{<>}" [(i 1)]))
   (math-word :vec (fmta "\\vec{<>}" [(i 1)]))
   (math-word :dot (fmta "\\dot{<>}" [(i 1)]))

   ;; sin -> \sin, etc.
   (unpack (icollect [_ fname (ipairs [:sin :cos :tan :log :ln :exp :det :max :min])]
             (math-word fname [(t (.. "\\" fname))])))])

(each [trig name (pairs greek)]
  (table.insert autosnippets (sym trig (.. "\\" name))))
(each [trig cmd (pairs symbols)]
  (table.insert autosnippets (sym trig cmd)))
(each [trig cmd (pairs word-symbols)]
  (table.insert autosnippets (math-word trig [(t cmd)])))

(values snippets autosnippets)
