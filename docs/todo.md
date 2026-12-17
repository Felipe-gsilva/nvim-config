# Neovim Configuration TODOs

## High Priority Enhancements

### Git Integration
- [X] Add gitsigns.nvim for inline git information
  - Inline blame
  - File changes in sign column
  - Stage/unstage hunks
- [X] Add vim-fugitive for git commands
  - Branch management
  - Commit interface
  - Merge conflict resolution

### UI Improvements
- [X] Add nvim-colorizer.lua for color highlighting
- [X] Add indent-blankline.nvim for indent guides & scope highlighting
- [X] Images inside nvim (snacks.image) and pdf/images from neo-tree to zathura/feh

### Navigation & Motion Enhancements
- [X] Add aerial.nvim for code outline/symbol navigation
- [X] Add oil.nvim to edit directories as buffers
- [X] Add flash.nvim for high-speed motions and treesitter selection
- [X] Add telescope-fzf-native.nvim for fast C-based fuzzy matching

## Medium Priority Features

### Editing & Delimiters
- [X] Add nvim-surround for fast delimiter manipulation
- [X] Add conform.nvim for asynchronous formatting (Prettier, Biome, Stylua, Black, Latexindent)

### Terminal Integration
- [ ] Terminal integration (Using tmux via vim-tmux-navigator; toggleterm intentionally omitted)

### Testing Support
- [X] Set up neotest framework
  - [X] Configure test runners (neotest-jest)
  - [X] Add test result visualization & summary panel

### Project Management & Diagnostics
- [X] Install todo-comments.nvim
- [X] Add trouble.nvim for diagnostics & problem management

## Future Considerations

### Documentation & Note Taking
- [X] In-buffer Markdown & LaTeX rendering (render-markdown.nvim + nabla.nvim)
- [X] LaTeX continuous compilation & SyncTeX with Zathura (vimtex)

### Quality of Life
- [X] Add highlight on yank and centered navigation keymaps
- [X] Add session management (persistence.nvim)
- [X] LaTeX snippets + autosnippets (fnl/snippets/tex.fnl)
- [X] Improve startup time (lazy-loading: 29 -> 12 plugins at startup)
- [ ] Create custom statusline

## Maintenance
- [X] Document all custom keybindings and advanced cheatsheet
- [X] Plugin update checks (lazy.nvim checker, daily)
- [ ] Configuration cleanup
  - [X] coc.nvim replaced by native ltex_plus
