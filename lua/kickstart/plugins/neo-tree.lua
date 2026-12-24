-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

-- In an oil buffer the name is `oil:///path/`, which neo-tree can't reveal; open oil's folder instead.
vim.keymap.set('n', '\\', function()
  local dir = vim.bo.filetype == 'oil' and require('oil').get_current_dir()
  if dir then return vim.cmd('Neotree dir=' .. vim.fn.fnameescape(dir)) end
  vim.cmd 'Neotree reveal'
end, { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  filesystem = {
    -- `nvim .` opens the folder in oil (one window); neo-tree only via `\`.
    hijack_netrw_behavior = 'disabled',
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}
