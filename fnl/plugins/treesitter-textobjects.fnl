;; code-aware text objects and motions (nvim-treesitter `main` API)
(fn select [capture]
  #((. (require :nvim-treesitter-textobjects.select) :select_textobject) capture :textobjects))

(fn move [direction capture]
  #((. (require :nvim-treesitter-textobjects.move) direction) capture :textobjects))

(fn obj [lhs capture desc]
  {1 lhs 2 (select capture) :mode [:x :o] :desc desc})

(fn jump [lhs direction capture desc]
  {1 lhs 2 (move direction capture) :mode [:n :x :o] :desc desc})

[{1 :nvim-treesitter/nvim-treesitter-textobjects
  :branch :main
  :dependencies [:nvim-treesitter/nvim-treesitter]
  :opts {:select {:lookahead true
                  :selection_modes {"@function.outer" :V "@class.outer" :V}}
         :move {:set_jumps true}}
  :keys [(obj :af "@function.outer" "around function")
         (obj :if "@function.inner" "inside function")
         (obj :ac "@class.outer" "around class")
         (obj :ic "@class.inner" "inside class")
         (obj :aa "@parameter.outer" "around argument")
         (obj :ia "@parameter.inner" "inside argument")
         (obj :ao "@loop.outer" "around loop")
         (obj :io "@loop.inner" "inside loop")
         (obj :ai "@conditional.outer" "around if")
         (obj :ii "@conditional.inner" "inside if")
         (jump "]f" :goto_next_start "@function.outer" "Next function")
         (jump "[f" :goto_previous_start "@function.outer" "Previous function")
         (jump "]F" :goto_next_end "@function.outer" "Next function end")
         (jump "[F" :goto_previous_end "@function.outer" "Previous function end")
         (jump "]k" :goto_next_start "@class.outer" "Next class")
         (jump "[k" :goto_previous_start "@class.outer" "Previous class")]}]
