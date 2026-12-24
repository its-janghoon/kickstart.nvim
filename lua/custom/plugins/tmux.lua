-- tmux: <C-h/j/k/l> moves between Neovim splits AND tmux panes as one grid.
-- Pair with ../../../tmux.conf in this repo: ln -sf ~/.config/nvim/tmux.conf ~/.tmux.conf
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'christoomey/vim-tmux-navigator' }

-- The plugin defines its own <C-h/j/k/l> maps; override kickstart's plain window maps.
vim.keymap.set('n', '<C-h>', '<Cmd>TmuxNavigateLeft<CR>', { desc = 'Move focus left (tmux-aware)' })
vim.keymap.set('n', '<C-j>', '<Cmd>TmuxNavigateDown<CR>', { desc = 'Move focus down (tmux-aware)' })
vim.keymap.set('n', '<C-k>', '<Cmd>TmuxNavigateUp<CR>', { desc = 'Move focus up (tmux-aware)' })
vim.keymap.set('n', '<C-l>', '<Cmd>TmuxNavigateRight<CR>', { desc = 'Move focus right (tmux-aware)' })
