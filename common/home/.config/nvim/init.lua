local modules = {
    {
        -- Vanilla
        path = nil,
        modules = {"options", "filetypes", "diagnostics"}
    },
    {
        -- Plugins
        path = nil,
        modules = {"file-menu", "autocompletion", "colorscheme", "telescope-setup"}
    },
    {
        -- LSP init
        path = "lsp.",
        modules = {"mason-setup"}
    },
    {
        -- LSP servers
        path = "lsp.servers.",
        modules = {"basedpyright", "json", "ruff", "lua", "lua", "html", "css", "typescript", "emmet"}
    },
    {
        -- Keybindings
        path = nil,
        modules = {"keymap"}
    }
}

for _, m in ipairs(modules) do
  for _, m_mod in ipairs(m.modules) do
    local ok, err = pcall(require, (m.path or "") .. m_mod)
    if not ok then
      vim.notify(("Failed to load %s: %s"):format(m_mod, err), vim.log.levels.ERROR)
    end
  end
end
