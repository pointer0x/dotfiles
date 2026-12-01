vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
})

require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {
        -- Python
        "basedpyright", "ruff",
        -- Front-end
         "ts_ls", "html", "emmet_ls", "cssls",
        -- Other
         "lua_ls", "jsonls"
     },
})
