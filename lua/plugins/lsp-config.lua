return {
    'neovim/nvim-lspconfig',
    config = function(_, opts)
        vim.lsp.config("clangd", {
            cmd = { "clangd", "--background-index" },
            filetypes = {"c"}
        })


        vim.lsp.config('arduino_language_server', {
          cmd = {
            "arduino-language-server",
            "-cli-config", vim.fn.expand("C:\\Users\\Yosseuf\\AppData\\Local\\Arduino15\\arduino-cli.yaml"), -- Update path if on Windows/macOS
            "-cli", "arduino-cli",
            "-clangd", "clangd",
            "-fqbn", "esp32:esp32:esp32" -- Or your target board FQBN (e.g., arduino:avr:uno)
          },
          capabilities = {
            textDocument = { semanticTokens = vim.NIL },
            workspace = { semanticTokens = vim.NIL },
          }
        })
        vim.lsp.enable('arduino_language_server')


        vim.lsp.enable("typescript-language-server")

        vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
        vim.keymap.set('n', '<leader>gi', vim.lsp.buf.implementation, { desc = 'Go to implementation' })

        vim.keymap.set('n', '<leader>pl', vim.diagnostic.open_float, { desc = 'Go to implementation' })

        vim.diagnostic.config({ virtual_text = true })
    end
}
