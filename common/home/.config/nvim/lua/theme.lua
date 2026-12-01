vim.cmd.highlight('clear')
vim.g.colors_name = 'mytheme'
vim.o.termguicolors = true
vim.o.background = 'dark'

local c = {
  bg = '#1e1e2e', fg = '#cdd6f4', dim = '#6c7086',
  red = '#f38ba8', green = '#a6e3a1', yellow = '#f9e2af',
  blue = '#89b4fa', purple = '#cba6f7', cyan = '#94e2d5',
  sel = '#313244',
}
local hl = vim.api.nvim_set_hl

hl(0, 'Normal',       { fg = c.fg, bg = c.bg })
hl(0, 'Comment',      { fg = c.dim, italic = true })
hl(0, 'String',       { fg = c.green })
hl(0, 'Function',     { fg = c.blue })
hl(0, 'Keyword',      { fg = c.purple })
hl(0, 'Type',         { fg = c.yellow })
hl(0, 'Constant',     { fg = c.cyan })
hl(0, 'Visual',       { bg = c.sel })
hl(0, 'CursorLine',   { bg = c.sel })
hl(0, 'LineNr',       { fg = c.dim })
hl(0, 'DiagnosticError', { fg = c.red })
hl(0, 'DiagnosticWarn',  { fg = c.yellow })
