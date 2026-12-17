-- [nfnl] fnl/snippets/tex.fnl
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local sn = ls.snippet_node
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep
local math_nodes = {inline_formula = true, displayed_equation = true, math_environment = true}
local function in_math_3f()
  local _let_1_ = vim.api.nvim_win_get_cursor(0)
  local row = _let_1_[1]
  local col = _let_1_[2]
  local ok_3f = pcall(vim.treesitter.get_parser, 0, "latex")
  if ok_3f then
    local node = vim.treesitter.get_node({pos = {(row - 1), math.max(0, (col - 1))}, ignore_injections = false})
    local result = false
    while node do
      local ty = node:type()
      if (ty == "text_mode") then
        node = nil
      elseif math_nodes[ty] then
        result = true
        node = nil
      else
        node = node:parent()
      end
    end
    return result
  else
    return nil
  end
end
local function in_text_3f()
  return not in_math_3f()
end
local function selected_or_insert(_, parent)
  local raw = (parent.snippet.env.LS_SELECT_RAW or {})
  if (#raw > 0) then
    return sn(nil, {t(raw)})
  else
    return sn(nil, {i(1)})
  end
end
local function auto(trig, nodes)
  return s({trig = trig, wordTrig = false}, nodes, {condition = in_math_3f})
end
local function math_word(trig, nodes)
  local function _5_(_, snip)
    return snip.captures[1]
  end
  return s({trig = ("([^%a\\])" .. trig), trigEngine = "pattern", wordTrig = false}, {f(_5_), unpack(nodes)}, {condition = in_math_3f})
end
local function sym(trig, cmd)
  return auto(trig, {t(cmd)})
end
local function env(trig, name, _3fdoc)
  return s({trig = trig, desc = (_3fdoc or name)}, fmta(("\\begin{" .. name .. "}\n\t<>\n\\end{" .. name .. "}"), {i(0)}))
end
local snippets = {s({trig = "beg", desc = "\\begin{\226\128\166} \226\128\166 \\end{\226\128\166}"}, fmta("\\begin{<>}\n\t<>\n\\end{<>}", {i(1), i(0), rep(1)})), env("eq", "equation"), env("eqs", "equation*"), env("ali", "align*"), env("alin", "align", "align (numbered)"), env("gat", "gather*"), env("cas", "cases"), env("pmat", "pmatrix"), env("bmat", "bmatrix"), env("cen", "center"), env("ab", "abstract"), s({trig = "item", desc = "itemize"}, fmta("\\begin{itemize}\n\t\\item <>\n\\end{itemize}", {i(0)})), s({trig = "enum", desc = "enumerate"}, fmta("\\begin{enumerate}\n\t\\item <>\n\\end{enumerate}", {i(0)})), s({trig = "desc", desc = "description"}, fmta("\\begin{description}\n\t\\item[<>] <>\n\\end{description}", {i(1), i(0)})), s({trig = "fig", desc = "figure + includegraphics"}, fmta("\\begin{figure}[<>]\n\t\\centering\n\t\\includegraphics[width=<>\\linewidth]{<>}\n\t\\caption{<>}\n\t\\label{fig:<>}\n\\end{figure}", {i(1, "htbp"), i(2, "0.8"), i(3), i(4), i(0)})), s({trig = "tab", desc = "table + tabular"}, fmta("\\begin{table}[<>]\n\t\\centering\n\t\\caption{<>}\n\t\\label{tab:<>}\n\t\\begin{tabular}{<>}\n\t\t<>\n\t\\end{tabular}\n\\end{table}", {i(1, "htbp"), i(2), i(3), i(4, "c|c"), i(0)})), s({trig = "frame", desc = "beamer frame"}, fmta("\\begin{frame}{<>}\n\t<>\n\\end{frame}", {i(1), i(0)})), s({trig = "thm", desc = "theorem"}, fmta("\\begin{theorem}[<>]\n\t<>\n\\end{theorem}", {i(1), i(0)})), s({trig = "prf", desc = "proof"}, fmta("\\begin{proof}\n\t<>\n\\end{proof}", {i(0)})), s({trig = "sec", desc = "section + label"}, fmta("\\section{<>}\n\\label{sec:<>}\n\n<>", {i(1), i(2), i(0)})), s({trig = "ssec", desc = "subsection + label"}, fmta("\\subsection{<>}\n\\label{sec:<>}\n\n<>", {i(1), i(2), i(0)})), s({trig = "sssec", desc = "subsubsection"}, fmta("\\subsubsection{<>}\n\n<>", {i(1), i(0)})), s({trig = "bf", desc = "\\textbf (wraps <Tab>-selected text)"}, fmta("\\textbf{<>}", {d(1, selected_or_insert)})), s({trig = "it", desc = "\\textit (wraps <Tab>-selected text)"}, fmta("\\textit{<>}", {d(1, selected_or_insert)})), s({trig = "em", desc = "\\emph (wraps <Tab>-selected text)"}, fmta("\\emph{<>}", {d(1, selected_or_insert)})), s({trig = "tt", desc = "\\texttt"}, fmta("\\texttt{<>}", {d(1, selected_or_insert)})), s({trig = "ref", desc = "\\ref"}, fmta("\\ref{<>}", {i(1)})), s({trig = "eqref", desc = "\\eqref"}, fmta("\\eqref{eq:<>}", {i(1)})), s({trig = "cite", desc = "\\cite"}, fmta("\\cite{<>}", {i(1)})), s({trig = "lab", desc = "\\label"}, fmta("\\label{<>}", {i(1)})), s({trig = "pkg", desc = "\\usepackage"}, fmta("\\usepackage{<>}", {i(1)})), s({trig = "doc", desc = "article skeleton"}, fmta("\\documentclass[11pt]{article}\n\\usepackage[utf8]{inputenc}\n\\usepackage[brazil,english]{babel}\n\\usepackage{amsmath, amssymb, amsthm}\n\\usepackage{graphicx}\n\\usepackage{hyperref}\n\n\\title{<>}\n\\author{<>}\n\\date{\\today}\n\n\\begin{document}\n\\maketitle\n\n<>\n\n\\end{document}", {i(1), i(2), i(0)}))}
local greek = {[";a"] = "alpha", [";b"] = "beta", [";g"] = "gamma", [";G"] = "Gamma", [";d"] = "delta", [";D"] = "Delta", [";e"] = "varepsilon", [";z"] = "zeta", [";h"] = "eta", [";t"] = "theta", [";T"] = "Theta", [";k"] = "kappa", [";l"] = "lambda", [";L"] = "Lambda", [";m"] = "mu", [";n"] = "nu", [";x"] = "xi", [";p"] = "pi", [";P"] = "Pi", [";r"] = "rho", [";s"] = "sigma", [";S"] = "Sigma", [";u"] = "tau", [";f"] = "varphi", [";F"] = "Phi", [";c"] = "chi", [";y"] = "psi", [";Y"] = "Psi", [";o"] = "omega", [";O"] = "Omega"}
local symbols = {["->"] = "\\to", ["<-"] = "\\leftarrow", ["=>"] = "\\implies", ["<="] = "\\leq", [">="] = "\\geq", ["!="] = "\\neq", ["~~"] = "\\approx", ["~="] = "\\simeq", ["..."] = "\\dots", xx = "\\times", ["**"] = "\\cdot", ooo = "\\infty", ["+-"] = "\\pm", AA = "\\forall", EE = "\\exists", ["sub="] = "\\subseteq"}
local word_symbols = {iff = "\\iff", inn = "\\in", notin = "\\notin", cup = "\\cup", cap = "\\cap", nabl = "\\nabla", part = "\\partial"}
local autosnippets
local function _6_(...)
  local tbl_26_ = {}
  local i_27_ = 0
  for _, fname in ipairs({"sin", "cos", "tan", "log", "ln", "exp", "det", "max", "min"}) do
    local val_28_ = math_word(fname, {t(("\\" .. fname))})
    if (nil ~= val_28_) then
      i_27_ = (i_27_ + 1)
      tbl_26_[i_27_] = val_28_
    else
    end
  end
  return tbl_26_
end
autosnippets = {s({trig = "mk", desc = "inline math"}, fmta("$<>$", {i(1)}), {condition = in_text_3f}), s({trig = "dm", desc = "display math"}, fmta("\\[\n\t<>\n\\]", {i(1)}), {condition = in_text_3f}), auto("//", fmta("\\frac{<>}{<>}", {i(1), i(2)})), auto("sr", {t("^2")}), auto("cb", {t("^3")}), auto("invs", {t("^{-1}")}), auto("td", fmta("^{<>}", {i(1)})), auto("__", fmta("_{<>}", {i(1)})), math_word("sq", fmta("\\sqrt{<>}", {i(1)})), math_word("sum", fmta("\\sum_{<>}^{<>}", {i(1, "i=1"), i(2, "n")})), math_word("prod", fmta("\\prod_{<>}^{<>}", {i(1, "i=1"), i(2, "n")})), math_word("int", fmta("\\int_{<>}^{<>} <> \\,d<>", {i(1), i(2), i(3), i(4, "x")})), math_word("lim", fmta("\\lim_{<> \\to <>}", {i(1, "n"), i(2, "\\infty")})), auto("lrp", fmta("\\left( <> \\right)", {i(1)})), auto("lrb", fmta("\\left[ <> \\right]", {i(1)})), auto("lrc", fmta("\\left\\{ <> \\right\\}", {i(1)})), auto("lrv", fmta("\\left| <> \\right|", {i(1)})), auto("lra", fmta("\\langle <> \\rangle", {i(1)})), math_word("bb", fmta("\\mathbb{<>}", {i(1)})), math_word("cal", fmta("\\mathcal{<>}", {i(1)})), math_word("rm", fmta("\\mathrm{<>}", {i(1)})), math_word("tt", fmta("\\text{<>}", {i(1)})), math_word("hat", fmta("\\hat{<>}", {i(1)})), math_word("bar", fmta("\\overline{<>}", {i(1)})), math_word("vec", fmta("\\vec{<>}", {i(1)})), math_word("dot", fmta("\\dot{<>}", {i(1)})), unpack(_6_(...))}
for trig, name in pairs(greek) do
  table.insert(autosnippets, sym(trig, ("\\" .. name)))
end
for trig, cmd in pairs(symbols) do
  table.insert(autosnippets, sym(trig, cmd))
end
for trig, cmd in pairs(word_symbols) do
  table.insert(autosnippets, math_word(trig, {t(cmd)}))
end
return snippets, autosnippets
