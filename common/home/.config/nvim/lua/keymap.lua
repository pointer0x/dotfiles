local function format_buff()
    local clients = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/formatting" })

    if #clients > 0 then
        vim.lsp.buf.format({ async = false, timeout_ms = 2 })
    end
end

local function format_and_save()
    format_buff()
    vim.cmd.update()
end

local function format_and_exit()
    format_buff()
    vim.cmd.xit()
end

vim.g.mapleader = " "        -- пробел как leader
vim.g.maplocalleader = "\\"  -- local leader (для плагинов/буферов), опционально

vim.keymap.set({ "n", "v" }, "<leader>w", format_and_save, { desc = "Format buffer and save" })
vim.keymap.set({ "n", "v" }, "<leader>x", format_and_exit, { desc = "Format buffer and exit" })
vim.keymap.set({ "n", "v" }, "<leader>X", vim.cmd.xa, { desc = "Save all and exit" })
vim.keymap.set("n", "<leader>e", vim.cmd.NvimTreeToggle)
vim.keymap.set({ "n", "i" }, "<M-h>", "<cmd>%s/", { desc = "Replace" })

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
