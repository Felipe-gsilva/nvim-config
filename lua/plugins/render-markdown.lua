-- [nfnl] fnl/plugins/render-markdown.fnl
return {{"MeanderingProgrammer/render-markdown.nvim", dependencies = {"nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons"}, ft = {"markdown"}, keys = {{"<leader>m", "<cmd>RenderMarkdown toggle<CR>", ft = "markdown", desc = "Toggle markdown render"}}, opts = {latex = {enabled = true}}}}
