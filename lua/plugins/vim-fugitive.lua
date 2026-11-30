-- [nfnl] fnl/plugins/vim-fugitive.fnl
return {{"tpope/vim-fugitive", cmd = {"Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "GBrowse"}, keys = {{"<leader>gg", "<cmd>Git<CR>", desc = "Git status (fugitive)"}, {"<leader>gd", "<cmd>Gvdiffsplit<CR>", desc = "Git diff of current file"}, {"<leader>gB", "<cmd>Git blame<CR>", desc = "Git blame (whole file)"}}}}
