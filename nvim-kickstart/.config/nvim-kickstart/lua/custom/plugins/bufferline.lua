-- Baris tab buffer ala VSCode
-- https://github.com/akinsho/bufferline.nvim

vim.pack.add {
  { src = 'https://github.com/akinsho/bufferline.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-tree/nvim-web-devicons',
}

-- Warna dari integrasi Catppuccin (nama fungsinya berbeda antar versi)
local highlights
local ok, ctp = pcall(require, 'catppuccin.groups.integrations.bufferline')
if ok then
  local get = ctp.get_theme or ctp.get
  if get then highlights = get() end
end

require('bufferline').setup {
  highlights = highlights,
  options = {
    mode = 'buffers',
    always_show_bufferline = true,
    diagnostics = 'nvim_lsp',
    show_buffer_close_icons = true,
    modified_icon = '●',
    separator_style = 'thin',
    offsets = {
      { filetype = 'neo-tree', text = 'Explorer', highlight = 'Directory', text_align = 'left' },
    },
  },
}
