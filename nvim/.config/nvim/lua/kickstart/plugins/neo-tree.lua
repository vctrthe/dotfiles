-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  filesystem = {
    filtered_items = {
      visible = true,           -- file tersaring tetap tampil (redup) dan bisa dipilih
      hide_dotfiles = false,
      hide_gitignored = true,   -- tetap ditandai sebagai gitignored (warna redup)
      never_show = { '.git', '.DS_Store' },
    },
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}
