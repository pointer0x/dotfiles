vim.lsp.config('emmet_ls', {
  cmd = { 'emmet-ls', '--stdio' },
  filetypes = {
    'html', 'css', 'scss', 'sass', 'less',
    'javascriptreact', 'typescriptreact', 'vue', 'svelte',
  },
})

