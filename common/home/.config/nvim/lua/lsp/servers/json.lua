vim.lsp.config("jsonls", {
    cmd = { "vscode-json-language-server", "--stdio" },
    filetypes = { "json", "jsonc" },
    init_options = {
        provideFormatter = false,
        -- форматирование отдаём conform.nvim (prettier), не дублируем
    },
    settings = {
        json = {
            validate = { enable = true },
        },
    },
})
