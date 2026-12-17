# Guia Completo de Comandos do Neovim

Este documento é a referência única da sua configuração, organizado por fluxo de trabalho. Ele reúne os plugins configurados e os comandos nativos essenciais para navegação, edição de código, desenvolvimento Lisp/Fennel, depuração, testes e escrita técnica (Markdown e LaTeX).

> **Esqueceu um atalho?** Aperte `<leader>` (Espaço) e espere: o **which-key** mostra um menu com todos os atalhos disponíveis, agrupados por prefixo (`b` buffers, `d` debug, `f` find, `g` git, `h` hunks, `l` LSP, `t` testes, `x` Trouble...). Funciona também com `,` (localleader: atalhos do tipo de arquivo, como os `,l…` do VimTeX), `g`, `[`, `]`, `z` e `"`. Atualizações de plugins são checadas uma vez por dia (aparece uma notificação); aplique com **`:Lazy update`**. **`<leader>?`** mostra só os atalhos do buffer atual.

---

## Índice
1. [Movimentação e navegação no buffer](#1-movimentação-e-navegação-no-buffer)
2. [Edição de texto e histórico](#2-edição-de-texto-e-histórico)
3. [Navegação global, arquivos e janelas](#3-navegação-global-arquivos-e-janelas)
4. [LSP, diagnósticos e autocompletion](#4-lsp-diagnósticos-e-autocompletion)
5. [Desenvolvimento Lisp, Fennel e Clojure (Conjure)](#5-desenvolvimento-lisp-fennel-e-clojure-conjure)
6. [Depuração (DAP)](#6-depuração-dap)
7. [Testes automatizados (Neotest)](#7-testes-automatizados-neotest)
8. [Escrita, Markdown e LaTeX](#8-escrita-markdown-e-latex)
9. [Objetos de texto e atalhos essenciais do Vim](#9-objetos-de-texto-e-atalhos-essenciais-do-vim)
10. [Claude Code](#10-claude-code)

---

## 1. Movimentação e navegação no buffer

### Flash (`flash.nvim`)
Pulos rápidos para qualquer palavra visível na tela sem precisar contar linhas ou pressionar repetidamente `w` ou `b`:
* **`s` + 2 letras**: Digite `s` e as duas primeiras letras do seu destino. O Flash destaca as posições com letras na tela; aperte a letra correspondente para pular diretamente até lá.
  * *Observação sobre a tecla `s`:* No Vim padrão, `s` substitui o caractere sob o cursor (equivalente a `cl`). O Flash assume essa tecla nos modos Normal, Visual e Operador por ser uma tecla central e ergonômica. Se você precisar do comportamento tradicional de substituir um único caractere, use **`cl`** (ou `xi`).
* **`S`**: Seleção por escopo sintático via Tree-sitter. Pressione repetidamente para expandir a seleção do bloco de código (da palavra para a expressão, função ou classe).
* **`r` (em modo operador)**: Salto remoto. Por exemplo, `yr` + 2 letras permite copiar uma palavra distante sem tirar o cursor de onde você está.
* **`R` (em modo operador ou visual)**: Busca via Tree-sitter. Digite o padrão e selecione o nó sintático inteiro que contém o resultado (por exemplo, `yR` + padrão copia a expressão toda).

### Estrutura do arquivo e símbolos (`aerial.nvim`)
Exibe a árvore de símbolos (funções, classes, seções de Markdown):
* **`<leader>o`** (Espaço + `o`): Abre ou fecha a barra lateral com o sumário de símbolos do arquivo atual.
* **`{` e `}`**: Pula diretamente para o símbolo ou função anterior/seguinte.
* **Winbar** (linha no topo de cada janela): Mostra o caminho do arquivo e, à direita, a cadeia de símbolos onde o cursor está (ex.: `classe > método`).

### Guias de indentação (`indent-blankline.nvim`)
* Exibe linhas verticais delimitando os blocos de código.
* Destaca automaticamente a linha de indentação do escopo onde o cursor está posicionado, facilitando a leitura de blocos longos em TSX, Clojure ou Fennel.

### Rolagem centralizada
* **`<C-d>` / `<C-u>`**: Rola meia página para baixo ou para cima mantendo a linha do cursor centralizada na tela (`zz`).
* **`n` / `N`**: Pula para o próximo/anterior resultado de busca mantendo a tela centralizada (`zzzv`).

---

## 2. Edição de texto e histórico

### Delimitadores (`nvim-surround`)
Adiciona, altera ou remove aspas, parênteses, colchetes e tags:
* **Adicionar ao redor (Modo Normal):** `ys<movimento><delimitador>`
  * `ysiw"`: Coloca aspas duplas na palavra atual (`palavra` -> `"palavra"`).
  * `ysiw)`: Coloca parênteses na palavra atual (`palavra` -> `(palavra)`).
  * `ysiw$`: Envolve a palavra em sintaxe LaTeX inline (`alpha` -> `$alpha$`).
  * `ys$)`: Envolve do cursor até o final da linha com parênteses.
* **Adicionar ao redor (Modo Visual):**
  * Selecione o texto (`v` ou `V`) e aperte **`S<delimitador>`** (exemplo: `S"` ou `S{`).
* **Trocar delimitador:** `cs<antigo><novo>`
  * `cs"'`: Troca aspas duplas por simples (`"texto"` -> `'texto'`).
  * `cs([`: Troca parênteses por colchetes (`(texto)` -> `[texto]`).
* **Remover delimitador:** `ds<delimitador>`
  * `ds"`: Remove as aspas mantendo o conteúdo interno.
  * `ds$`: Remove os delimitadores `$` de uma fórmula LaTeX.

### Formatação de código (`conform.nvim`)
* **`<leader>lf`** ou **`<leader>cf`**: Formata o arquivo atual de forma assíncrona com o formatador da linguagem:

| Linguagem | Formatador |
|---|---|
| JS/TS/JSX, JSON, YAML, Markdown | prettierd (cai para prettier se não houver) |
| Lua | stylua |
| Python | isort (ordena imports) e depois black |
| Rust | rustfmt (vem com o Rust) |
| Bash/sh | shfmt (indentação de 2 espaços) |
| LaTeX | latexindent (vem com `texlive-binextra`) |
| Fennel | fnlfmt (pacote `fnlfmt` do pacman) |
| Clojure, C/C++ e o resto | o formatador do próprio LSP |

  Os formatadores são instalados automaticamente pelo Mason (`mason-tool-installer`) na primeira vez que um arquivo é aberto. Para conferir o que vai rodar no arquivo atual: **`:ConformInfo`**.

### Árvore visual de histórico (`undotree`)
* **`<leader>u`**: Abre ou fecha o painel visual do Undotree, permitindo navegar por ramificações de edições anteriores mesmo após salvar e reabrir o arquivo.

### Busca e substituição rápida com `cgn`
Substitui várias ocorrências de uma palavra sem precisar escrever expressões regulares:
1. Posicione o cursor sobre a palavra e aperte `*` para iniciar a busca.
2. Digite **`cgn`** (isso apaga a palavra atual e entra em modo de inserção).
3. Digite o novo texto e volte ao modo normal com `<Esc>`.
4. Aperte **`.`** (ponto) para substituir a próxima ocorrência, ou **`n`** para pular para a seguinte sem alterar.

### Registradores
* **`"0p`**: Cola o último texto copiado com `y` (ignora coisas apagadas com `d`, `x` ou `c`).
* **`"_d`**: Apaga sem enviar para a área de transferência (*blackhole register*).
* **`<C-r>"`**: Cola o texto copiado diretamente na linha de comando (`:`) ou no modo de inserção, sem precisar sair dele.

### Gravação de macros
* **`qa`**: Inicia a gravação no registrador `a`.
* Faça a sequência de edições desejada.
* **`q`**: Finaliza a gravação.
* **`@a`**: Executa a macro gravada.
* **`@@`**: Repete a última macro executada (ou use `10@a` para executar 10 vezes seguidas).

---

## 3. Navegação global, arquivos e janelas

### Busca de arquivos e texto (`telescope.nvim`)
* **`<leader>ff`** ou **`<C-p>`**: Localizador de arquivos no projeto (busca por nome).
* **`<leader>fg`**: Busca textual no projeto inteiro via Ripgrep (live grep).
* **`<leader>fw`**: Busca a palavra sob o cursor (ou a seleção, no modo visual) no projeto.
* **`<leader>fo`**: Arquivos abertos recentemente neste projeto.
* **`<leader>fr`**: Reabre a última busca do Telescope exatamente onde você parou.
* **`<leader>fb`**: Lista de buffers abertos para troca rápida.
* **`<leader>fk`**: Busca entre todos os seus atalhos.
* **`<leader>fh`**: Busca na documentação e ajuda do Neovim.

### Explorador de arquivos (`neo-tree.nvim`)
* **`<leader>fe`**: Abre ou fecha a barra lateral da árvore de arquivos.
* **`<CR>`** (Enter) ou duplo clique: Abre o arquivo. **PDF abre no Zathura e imagem no feh**, fora do nvim.
* **`O`**: Abre qualquer arquivo no app externo (PDF no Zathura, imagem no feh, o resto no `xdg-open`).
* **`P`**: Prévia do arquivo sob o cursor; imagens aparecem dentro do nvim (snacks.image).
* **`?`**: Lista todos os atalhos da árvore.

### Diretório como buffer (`oil.nvim`)
Edita o sistema de arquivos como texto: renomear, mover, criar e apagar viram edições de linha.
* **`-`**: Abre o diretório do arquivo atual. De novo `-` sobe um nível. `nvim <pasta>` também abre no oil.
* **`<CR>`**: Abre o arquivo ou entra na pasta. **`<C-p>`**: prévia. **`g.`**: mostra/esconde ocultos. **`g?`**: ajuda.
* Para renomear, edite o nome na linha; para apagar, `dd`; para criar, escreva uma linha nova (termine com `/` para pasta); para mover, `dd` numa pasta e `p` em outra.
* **`:w`** aplica as mudanças (o oil mostra o que vai fazer e pede confirmação). Sair sem salvar descarta tudo.

### Imagens dentro do nvim (`snacks.image`)
Usa o protocolo gráfico do kitty (no tmux precisa de `set -g allow-passthrough on`, já configurado).
* Abrir um `.png`/`.jpg`/etc. como buffer mostra a imagem.
* Em Markdown, imagens `![](...)` e fórmulas `$...$` aparecem renderizadas no próprio buffer.
* Em `.tex` fica desligado (a fórmula renderizada esconde o código enquanto você escreve); lá use o nabla (`<leader>p`).
* Algo não aparece? **`:checkhealth snacks`**.

### Git (`gitsigns.nvim` + `vim-fugitive`)
Trechos alterados (*hunks*) aparecem na coluna de sinais à esquerda.
* **`]h` / `[h`**: Pula para o próximo / anterior trecho alterado.
* **`<leader>hp`**: Mostra a prévia do trecho (o que mudou em relação ao último commit).
* **`<leader>hs`**: Faz stage do trecho (de novo para desfazer). No modo visual, só das linhas selecionadas.
* **`<leader>hr`**: Descarta as alterações do trecho (também funciona no modo visual).
* **`<leader>hS` / `<leader>hR`**: Faz stage / descarta o arquivo inteiro.
* **`<leader>hb`**: Blame completo da linha atual em janela flutuante.
* **`<leader>hB`**: Liga/desliga o blame inline no fim da linha.
* **`ih`** (objeto de texto): O trecho alterado sob o cursor, por exemplo `dih` ou `vih`.
* **`<leader>gg`**: Abre o status do Git (fugitive). Nele, `s` faz stage, `u` desfaz o stage, `=` mostra o diff, `cc` faz commit.
* **`<leader>gd`**: Diff do arquivo atual em split vertical.
* **`<leader>gB`**: Blame do arquivo inteiro.

### Busca e substituição no projeto (`nvim-spectre`)
* **`:Spectre`**: Abre o painel de busca e substituição em todos os arquivos do projeto (sem atalho configurado).

### Buffers (arquivos abertos)
Um *buffer* é um arquivo carregado na memória; uma *janela* é só a visão de um buffer. Fechar a janela (`:q`) não fecha o buffer.

**Listar o que está aberto**
* **`<leader>fb`**: Lista os buffers no Telescope com busca fuzzy. Dentro dele, **`<C-d>`** fecha o buffer selecionado.
* **`:ls`**: Lista nativa. `%` marca o buffer atual, `#` o alternativo (anterior) e `+` os que têm alterações não salvas.

**Abrir e trocar**
* **`<leader>ff`** / **`<C-p>`** (Telescope) ou **`<leader>fe`** (Neo-tree): Abre um arquivo procurando por nome ou pela árvore.
* **`:e caminho/arquivo`**: Abre um arquivo pelo caminho.
* **`]b` / `[b`**: Vai para o próximo / anterior buffer da lista (equivalem a `:bn` / `:bp`).
* **`<leader>bb`**: Alterna com o último buffer usado (mesmo que `<C-^>`).
* **`:b 3`** ou **`:b nome<Tab>`**: Vai para um buffer pelo número ou por parte do nome.

**Fechar**
* **`<leader>bd`**: Fecha o buffer atual (avisa se houver alterações não salvas).
* **`<leader>bD`**: Fecha o buffer atual descartando as alterações.
* **`<leader>bo`**: Fecha todos os outros buffers, preservando os que têm alterações não salvas.
* **`:3,5bd`**: Fecha um intervalo de buffers pelo número.

### Sessões de trabalho (`persistence.nvim`)
* **`<leader>qs`**: Restaura a sessão do projeto atual (reabre todos os buffers e splits na posição onde você parou).
* **`<leader>ql`**: Restaura a última sessão aberta no Neovim.
* **`<leader>qd`**: Desativa o salvamento automático da sessão atual (útil ao abrir arquivos rápidos sem querer sobrescrever o layout de trabalho).

### Integração Neovim e Tmux (`vim-tmux-navigator`)
* **`<C-h>`**, **`<C-j>`**, **`<C-k>`**, **`<C-l>`**: Navega de forma contínua entre os splits do Neovim e os painéis do Tmux usando as mesmas teclas direcionais.
* **`<C-\>`**: Volta para o split ou painel anterior.

---

## 4. LSP, diagnósticos e autocompletion

### LSP (Navegação de código)
* **`gd`**: Pula para a definição do símbolo sob o cursor.
* **`K`**: Exibe a documentação flutuante do símbolo (*hover*). Em Clojure e Fennel, o `K` é do Conjure (ver seção 5).
* **`<leader>ld`**: Pula para a declaração do símbolo.
* **`<leader>lt`**: Pula para a definição de tipo.
* **`<leader>lh`**: Exibe a ajuda de assinatura da função (*signature help*).
* **`<leader>la`**: Exibe ações de código e correções sugeridas (*code actions*).
* **`<leader>ln`**: Renomeia a variável ou função em todo o projeto (*rename*).
* **`<leader>le`**: Abre a janela flutuante com a mensagem de erro da linha.
* **`<leader>lw`**: Lista todos os diagnósticos do workspace no Telescope.
* **`<leader>lr`**: Lista todas as referências do símbolo no Telescope.
* **`<leader>li`**: Lista implementações no Telescope.
* **`<leader>lq`**: Envia os diagnósticos do buffer para a Location List.
* **`<leader>lj` / `<leader>lk`**: Pula para o diagnóstico seguinte / anterior, já abrindo a janela flutuante com a mensagem.
* **`[d` / `]d`**: Pula para o diagnóstico anterior ou seguinte (padrão do Neovim, sem a janela flutuante).
* **Mensagem inline**: Na linha do cursor, o texto completo dos erros aparece logo abaixo dela (*virtual lines*); nas outras linhas fica só o ícone na coluna de sinais.
* **ESLint**: Em projetos JS/TS com configuração do ESLint (`eslint.config.js`, `.eslintrc*`), os avisos de lint aparecem junto com os erros do TypeScript, e `<leader>la` oferece os *fixes* automáticos.

### Rust (`rustaceanvim`)
Em Rust, o rust-analyzer é iniciado pelo rustaceanvim (e não pelo lspconfig). Todos os atalhos acima funcionam, e ele acrescenta comandos próprios:
* **`:RustLsp runnables`** / **`:RustLsp testables`**: Escolhe e roda um binário, exemplo ou teste do projeto.
* **`:RustLsp explainError`**: Explica o erro do compilador sob o cursor (o texto do `rustc --explain`).
* **`:RustLsp renderDiagnostic`**: Mostra o diagnóstico como o `cargo build` imprime, com as setas no código.
* **`:RustLsp expandMacro`**: Mostra a expansão da macro sob o cursor.
* **`:RustLsp openDocs`**: Abre a documentação do símbolo no docs.rs.

### Lista de diagnósticos rica (`trouble.nvim`)
* **`<leader>xx`**: Abre o painel inferior com todos os erros e avisos do projeto agrupados por arquivo.
* **`<leader>xX`**: Mostra diagnósticos apenas do arquivo atual.
* **`<leader>cs`**: Exibe símbolos e referências do buffer no painel inferior.
* **`<leader>xL` / `<leader>xQ`**: Abre a Location List ou a Quickfix List no formato do Trouble.

### Sugestões e Autocompletion

#### Menu de sugestões (`blink.cmp`)
Único menu de autocompletion, em todos os tipos de arquivo:
* **`<Tab>`**: Dentro de um snippet, pula para o próximo campo; fora dele, seleciona a próxima sugestão. **`<S-Tab>`** volta. (`<C-n>` / `<C-p>` sempre andam pelo menu.)
* **`<CR>`** (Enter): Confirma a sugestão selecionada.
* **`<C-Space>`**: Dispara manualmente o menu de sugestões.
* **`<C-e>`**: Fecha o menu.
* **Linha de comando** (`:` e `/`): o menu aparece enquanto você digita comandos, caminhos e palavras do buffer; `<Tab>` / `<S-Tab>` navegam e completam.

#### Sugestões inline do Copilot (`copilot.lua`)
Ativo em todas as linguagens de código; desligado em Markdown, LaTeX, texto, YAML, mensagens de commit e arquivos `.env` (para não enviar segredos). A sugestão aparece em texto fantasma no modo de inserção:
* **`<C-j>`**: Aceita a sugestão.
* **`<C-n>` / `<C-p>`**: Alterna para a próxima / anterior sugestão.

#### Gramática e ortografia em Markdown e LaTeX (`ltex_plus`)
O LTeX+ é um LSP como os outros (instalado pelo Mason, precisa de Java). Os erros aparecem como diagnósticos:
* **`<leader>la`**: Mostra as correções sugeridas pelo LTeX para o erro sob o cursor (é a code action normal do LSP).

---

## 5. Desenvolvimento Lisp, Fennel e Clojure (Conjure)

O Conjure conecta o Neovim ao ambiente interativo das linguagens Lisp (Fennel, Clojure, Janet, Common Lisp), permitindo avaliar código linha por linha sem reiniciar o processo.

### Avaliação de código no buffer
* **`<leader>er`**: Avalia a forma sob o cursor (*current form* / expressão entre parênteses).
* **`<leader>eb`**: Avalia todo o buffer ativo.
* **`<leader>ef`**: Avalia o arquivo inteiro no disco.
* **`<leader>sv`**: Abre o log de saídas e resultados do REPL em um split vertical.
* **`K`**: Consulta a documentação da palavra sob o cursor diretamente no REPL.

### Atalhos padrão do Conjure (`,` = localleader)
* `,ee`: Avalia a forma sob o cursor.
* `,er`: Avalia a forma raiz (o top-level que contém o cursor).
* `,ew`: Avalia a palavra sob o cursor.
* `,e!`: Avalia a forma e substitui o código pelo resultado.
* `,E` (modo visual): Avalia a seleção.
* `,lv` / `,ls`: Abre o log em split vertical / horizontal.
* `,lq`: Fecha as janelas de log.
* `gd`: Vai para a definição (quando o cliente suporta).

### Formas essenciais do Fennel
* `(fn [args] body)`: Define uma função.
* `(let [nome valor] corpo)`: Cria variáveis com escopo local.
* `(when condicao corpo)`: Condicional simples (executa se verdadeiro).
* `(if condicao entao senao)`: Condicional com alternativa.
* `(require :modulo)`: Importa um módulo.
* `(doc simbolo)`: Exibe a documentação do símbolo no Fennel.
* `(macrodebug forma)`: Inspeciona a expansão de uma macro.

---

## 6. Depuração (DAP)

O DAP (Debug Adapter Protocol) permite definir breakpoints, inspecionar variáveis e navegar passo a passo na execução do código. Configurado para:
* **C/C++** via GDB (precisa de GDB 14+, que tem o modo `-i dap`). Ao apertar `<F5>` você escolhe entre lançar o programa, anexar a um processo ou a um `gdbserver :1234`.
* **Python** via debugpy (instalado pelo Mason). Ao apertar `<F5>` num `.py`, escolha **"file"** para depurar o arquivo atual. Se houver uma venv ativa (`$VIRTUAL_ENV`) ou uma pasta `venv`/`.venv` no projeto, o programa roda com o Python dela.

A interface do DAP UI abre sozinha quando a sessão começa e fecha quando o programa termina.

### Pontos de interrupção (Breakpoints)
* **`<leader>db`**: Alterna um breakpoint na linha atual.
* **`<leader>dB`**: Define um breakpoint condicional (abre um prompt para você digitar a condição).

### Controle de fluxo de execução
* **`<F5>`**: Inicia a sessão de depuração ou continua a execução até o próximo breakpoint.
* **`<F1>`**: Entra na função chamada na linha atual (*step into*).
* **`<F2>`**: Avança para a próxima linha sem entrar em funções (*step over*).
* **`<F3>`**: Executa até sair da função atual (*step out*).

### Painéis e inspeção
* **`<leader>dui`**: Abre ou fecha a interface visual completa do DAP UI (pilha de chamadas, variáveis, watches e breakpoints).
* **`<leader>dr`**: Abre o console REPL de depuração.
* **`<leader>dh`**: Exibe o valor da variável sob o cursor em uma janela flutuante (*hover*).
* **`<leader>dp`**: Abre a janela de prévia do elemento sob o cursor.
* **`<leader>df`**: Exibe a lista centralizada de frames da pilha de execução.
* **`<leader>ds`**: Exibe os escopos e variáveis ativas no momento.

---

## 7. Testes automatizados (Neotest)

Executa testes diretamente no Neovim sem precisar alternar para o terminal. Adaptadores configurados: **Jest** (JS/TS), **pytest** (Python; o `pytest` precisa estar instalado na venv do projeto) e **cargo test** (Rust, via rustaceanvim; os testes aparecem depois que o rust-analyzer termina de indexar o projeto).
* **`<leader>tr`**: Executa o teste mais próximo sob o cursor (*nearest*).
* **`<leader>tf`**: Executa todos os testes do arquivo atual (*file*).
* **`<leader>ts`**: Executa toda a suíte de testes do projeto (*suite*).
* **`<leader>to`**: Abre ou fecha o painel lateral com a lista e status dos testes (*outline*).
* **`<leader>tp`**: Abre uma janela flutuante com a saída detalhada e o traceback de erro (*output popup*).
* **`<leader>tS`**: Interrompe o runner de testes em execução (*stop*).

---

## 8. Escrita, Markdown e LaTeX

Ao abrir um `.md`, `.tex` ou `.txt`, a config liga um modo de prosa: linhas longas quebram visualmente entre palavras (`linebreak`) e **`j` / `k` andam por linha da tela**, não por linha do arquivo. Com contagem (`5j`) continuam pulando linhas reais.

### Fluxo de revisão (LTeX: gramática e ortografia)
O LTeX+ (`ltex_plus`, LSP nativo) roda em Markdown, LaTeX, BibTeX e mensagens de commit, detecta o idioma sozinho (`language = "auto"`) e marca os erros como diagnósticos normais do Neovim. Por isso tudo da seção 4 vale aqui:
1. **`]d` / `[d`** (ou `<leader>lj` / `<leader>lk`): Vai para o próximo / anterior erro.
2. **`<leader>le`**: Mostra a explicação do erro em janela flutuante.
3. **`<leader>la`**: Abre as correções sugeridas. Ali também ficam **"Add to dictionary"** (ensina a palavra ao LTeX), **"Hide false positive"** e **"Disable rule"**. Eles ficam salvos em `spell/ltex/<tipo>.<idioma>.txt` dentro da config (versionados nos dotfiles; dá para editar à mão).
4. **`<leader>xX`**: Lista todos os erros do arquivo no Trouble, para revisar de uma vez.

> Em uma máquina nova o Mason baixa o `ltex-ls-plus` na primeira vez que o LSP carrega; se não aparecer, `:MasonInstall ltex-ls-plus`.

### Estrutura e navegação no texto
* **Winbar** (topo da janela): Mostra o caminho do arquivo e a seção/subseção onde o cursor está.
* **`<leader>o`**: Sumário lateral (aerial) com os títulos do Markdown ou as seções do LaTeX. **`{` / `}`** pulam para o título anterior/seguinte.
* **`gd`** sobre um link `[texto](#secao)` ou `[[nota]]` (marksman), ou sobre um `\ref{}` / `\cite{}` (texlab): Vai até o título, arquivo, `\label` ou entrada da bibliografia.
* **`<leader>lr`** sobre um título ou `\label`: Lista todos os lugares que apontam para ele.
* **`<leader>ln`** sobre um título ou `\label`: Renomeia e atualiza todas as referências.
* **`<leader>lf`**: Formata o arquivo (Prettier no Markdown, latexindent no LaTeX).

### Markdown
* **`render-markdown.nvim`**: Renderiza títulos, tabelas, checkboxes, blocos de código e fórmulas no próprio buffer. Na linha do cursor aparece o texto cru, para editar sem atrito.
* **`<leader>m`**: Liga/desliga a renderização (útil para ver o Markdown cru do arquivo inteiro).
* Completion de links e títulos vem do marksman: digite `[](#` ou `[[` e o menu do blink.cmp sugere os destinos.

### Fórmulas (Markdown e LaTeX, `nabla.nvim`)
* **`<leader>p`**: Abre a fórmula sob o cursor renderizada em ASCII/Unicode numa janela flutuante.
* **`<leader>P`**: Liga/desliga a prévia de todas as fórmulas inline no arquivo.

### LaTeX: compilação e PDF (VimTeX + Zathura)
O PDF e os arquivos auxiliares vão para `build/` (compilado com `pdflatex` via `latexmk`). Requer **`latexmk`** e **`pdflatex`** instalados (no Arch: `texlive-basic`, `texlive-latexextra` e `texlive-binextra`).
* **`,ll`**: Liga/desliga a compilação contínua. A cada `:w` o PDF é recompilado e o Zathura atualiza sozinho.
* **`,lv`**: *Forward search*: abre o Zathura na página correspondente ao cursor.
* **`Ctrl + clique`** no Zathura: *Inverse search*: o Neovim pula para a linha do `.tex` correspondente.
* **`,le`**: Lista erros e avisos da compilação na Quickfix List.
* **`,lo`**: Mostra a saída bruta do compilador.
* **`,lk`**: Para a compilação. **`,lc`** limpa os arquivos auxiliares (**`,lC`** apaga também o PDF).
* **`,lt`**: Sumário navegável do documento (seções, figuras, tabelas, labels).
* **`,li`**: Informações do projeto (arquivo principal, compilador, status).

### LaTeX: snippets (`fnl/snippets/tex.fnl`)
**Snippets normais** aparecem no menu do blink.cmp: digite o gatilho, confirme com `<CR>` e use `<Tab>` / `<S-Tab>` para pular entre os campos.

| Gatilho | Gera |
|---|---|
| `beg` | `\begin{…} … \end{…}` (o nome do ambiente é repetido) |
| `eq` / `eqs` / `ali` / `alin` / `gat` | `equation` / `equation*` / `align*` / `align` / `gather*` |
| `cas` / `pmat` / `bmat` | `cases` / `pmatrix` / `bmatrix` |
| `item` / `enum` / `desc` | listas |
| `fig` / `tab` | figura com `\includegraphics` / tabela com `tabular` (com caption e label) |
| `sec` / `ssec` / `sssec` | seções (com `\label{sec:…}`) |
| `thm` / `prf` / `frame` / `cen` / `ab` | theorem / proof / frame do beamer / center / abstract |
| `bf` / `it` / `em` / `tt` | `\textbf` / `\textit` / `\emph` / `\texttt` |
| `ref` / `eqref` / `cite` / `lab` / `pkg` | `\ref` / `\eqref{eq:…}` / `\cite` / `\label` / `\usepackage` |
| `doc` | esqueleto de artigo |

> Para envolver texto existente com `bf`/`it`/`em`/`tt`: selecione no modo visual, aperte `<Tab>`, digite o gatilho e confirme.

**Autosnippets** expandem sozinhos enquanto você digita.

No texto:
* **`mk`** → `$…$` (fórmula inline) &nbsp;·&nbsp; **`dm`** → `\[ … \]` (fórmula em destaque)

Só dentro de fórmulas (`$…$`, `\[…\]`, `equation`, `align`…; fora de `\text{}`):

| Digite | Vira | Digite | Vira |
|---|---|---|---|
| `//` | `\frac{}{}` | `sq` | `\sqrt{}` |
| `xsr` / `xcb` | `x^2` / `x^3` | `td` / `__` | `^{}` / `_{}` |
| `invs` | `^{-1}` | `sum` / `prod` | `\sum_{i=1}^{n}` / `\prod…` |
| `int` | `\int_{}^{} \,dx` | `lim` | `\lim_{n \to \infty}` |
| `lrp` / `lrb` / `lrc` / `lrv` | `\left( \right)` / `[ ]` / `\{ \}` / `\| \|` | `lra` | `\langle \rangle` |
| `bb` / `cal` / `rm` / `tt` | `\mathbb{}` / `\mathcal{}` / `\mathrm{}` / `\text{}` | `hat` / `bar` / `vec` / `dot` | acentos |
| `sin` `cos` `tan` `log` `ln` `exp` `det` `max` `min` | `\sin`… | `;a` `;b` `;g` `;G` `;t` `;l` `;p` `;s` `;o`… | `\alpha` `\beta` `\gamma` `\Gamma` `\theta` `\lambda` `\pi` `\sigma` `\omega`… |
| `->` `<-` `=>` `iff` | `\to` `\leftarrow` `\implies` `\iff` | `<=` `>=` `!=` `~~` `~=` | `\leq` `\geq` `\neq` `\approx` `\simeq` |
| `xx` `**` `...` `ooo` `+-` | `\times` `\cdot` `\dots` `\infty` `\pm` | `AA` `EE` `inn` `notin` `sub=` `cup` `cap` `part` `nabl` | `\forall` `\exists` `\in` `\notin` `\subseteq` `\cup` `\cap` `\partial` `\nabla` |

Gregas: `;` + letra (`;e` é `\varepsilon`, `;f` é `\varphi`, maiúscula para a versão maiúscula). Os gatilhos em forma de palavra (`sum`, `bb`, `sin`, `cup`…) não disparam logo depois de uma letra ou de `\`, então digitar `\cup` à mão continua funcionando.

### LaTeX: edição (objetos de texto e operadores do VimTeX)
Os objetos de texto combinam com qualquer operador (`d`, `c`, `y`, `v`):

| Objeto | Seleciona | Exemplo |
|---|---|---|
| `ie` / `ae` | Ambiente (`\begin{...}...\end{...}`) | `vae` seleciona o ambiente inteiro |
| `i$` / `a$` | Fórmula (`$...$`, `\[...\]`, `equation`) | `ci$` reescreve a fórmula |
| `ic` / `ac` | Comando (`\textbf{...}`) | `dac` apaga o comando e o argumento |
| `id` / `ad` | Delimitador (`()`, `\left(...\right)`) | `cid` troca o conteúdo |
| `iP` / `aP` | Seção (`\section` até a próxima) | `yaP` copia a seção |

Operadores prontos (padrão do VimTeX, valem dentro de arquivos `.tex`):
* **`cse`** / **`dse`**: Troca / remove o ambiente ao redor (ex.: `itemize` → `enumerate`).
* **`csc`** / **`dsc`**: Troca / remove o comando ao redor (mantém o argumento).
* **`cs$`** / **`ds$`**: Troca o tipo da fórmula / remove os delimitadores.
* **`tse`**: Alterna a versão com asterisco (`equation` ↔ `equation*`).
* **`ts$`**: Alterna entre fórmula inline e em destaque (`$...$` ↔ `\[...\]`).
* **`tsf`**: Alterna `\frac{a}{b}` ↔ `a/b`.
* **`tsd`**: Alterna `(...)` ↔ `\left(...\right)`.
* **`]]`** no modo de inserção: Fecha o ambiente ou delimitador aberto (escreve o `\end{...}` certo).

Movimentos:
* **`]]` / `[[`**: Próxima / anterior seção.
* **`]m` / `[m`**: Próximo / anterior início de ambiente.
* **`]n` / `[n`**: Próxima / anterior fórmula.
* **`%`**: Pula entre pares correspondentes (`\begin`/`\end`, `\left`/`\right`, chaves).

---

## 9. Objetos de texto e atalhos essenciais do Vim

### Objetos de texto (Operador + `i/a` + Alvo)
* `ciw`: Apaga a palavra atual e entra em modo de inserção (*change inside word*).
* `caw`: Apaga a palavra atual e o espaço seguinte.
* `ci"` ou `ci'`: Altera o texto dentro das aspas.
* `ci(` ou `cib`: Altera o texto dentro dos parênteses.
* `ci{` ou `ciB`: Altera o conteúdo de um bloco de chaves.
* `cit`: Altera o conteúdo de uma tag HTML/JSX (`<div>conteúdo</div>`).
* `dat`: Deleta a tag HTML/JSX inteira com seu conteúdo ao redor.
* `vip`: Seleciona todo o parágrafo atual em modo visual.
* `yap`: Copia o parágrafo inteiro sem mover o cursor.

### Objetos de texto de código (Tree-sitter)
Entendem a estrutura da linguagem, então funcionam igual em Lua, Python, TS, Rust, C etc. Se o cursor não estiver dentro do alvo, eles pulam para o próximo na linha (*lookahead*).

| Objeto | Seleciona | Exemplo |
|---|---|---|
| `af` / `if` | Função inteira / corpo da função | `daf` apaga a função, `yif` copia o corpo |
| `ac` / `ic` | Classe / corpo da classe | `vac` seleciona a classe |
| `aa` / `ia` | Argumento (com a vírgula / só o valor) | `daa` remove um argumento da lista, `cia` troca o valor |
| `ao` / `io` | Laço (`for`, `while`) | `yao` copia o laço |
| `ai` / `ii` | Condicional (`if`) | `dai` remove o `if` inteiro |

Em arquivos `.tex`, `ac`/`ic` continuam sendo os de comando do VimTeX (ver seção 8).

### Movimentos entre funções e classes
* **`]f` / `[f`**: Início da próxima / anterior função.
* **`]F` / `[F`**: Fim da próxima / anterior função.
* **`]k` / `[k`**: Próxima / anterior classe.
* Todos entram na *jumplist*: **`<C-o>`** volta para onde você estava.

---

## 10. Claude Code

Integração com o Claude Code via `claudecode.nvim`, que usa o mesmo protocolo da extensão oficial do VS Code: o Claude enxerga o arquivo aberto e o trecho selecionado, e as edições que ele propõe abrem como **diff no Neovim** para você aceitar ou rejeitar.

### Dois jeitos de usar
* **Dentro do Neovim**: **`<leader>ac`** abre o `claude` num split à direita (40% da largura). Aperte de novo para esconder; a sessão continua rodando.
* **Num painel do tmux**: Rode `claude` em outro painel, na mesma pasta do projeto, e digite **`/ide`** para conectar a este Neovim (ou abra direto com `claude --ide`). O servidor sobe junto com o Neovim, então funciona a qualquer momento.

### Atalhos
* **`<leader>ac`**: Abre / esconde o Claude.
* **`<leader>af`**: Foca a janela do Claude (abre se estiver fechada).
* **`<leader>ar`**: Escolhe uma sessão anterior para retomar (`claude --resume`).
* **`<leader>aC`**: Continua a última sessão (`claude --continue`).
* **`<leader>am`**: Escolhe o modelo.
* **`<leader>ab`**: Adiciona o arquivo atual ao contexto da conversa.
* **`<leader>as`** (modo visual): Envia a seleção ao Claude. No Neo-tree, adiciona o arquivo sob o cursor.

### Revisando as edições
Quando o Claude propõe uma mudança, ela abre como diff (original × proposta). Você pode editar a proposta antes de decidir:
* **`<leader>aa`**: Aceita o diff (o arquivo é salvo com a mudança).
* **`<leader>ad`**: Rejeita o diff (o Claude é avisado e pode tentar outra abordagem).

### Dentro da janela do Claude (modo terminal)
As teclas vão para o Claude, inclusive `<Esc>`. Para sair:
* **`<C-h>`**: Sai do terminal e vai para a janela (ou o painel do tmux) à esquerda.
* **`<C-q>`**: Sai do modo terminal e fica na janela do Claude (para rolar e copiar com os movimentos do Vim). **`i`** volta a digitar.
* **`<C-\><C-n>`**: O jeito nativo do Neovim de sair do modo terminal, sempre funciona.
* `<C-j>`, `<C-k>` e `<C-l>` continuam com o Claude (nova linha, apagar até o fim, redesenhar).

### Diagnóstico
* **`:ClaudeCodeStatus`**: Mostra se o servidor está rodando e se há um Claude conectado.
