return {
    'neovim/nvim-lspconfig',
    dependencies = { 'hrsh7th/nvim-cmp' },
    config = function()
        vim.lsp.config("clangd", {
            cmd= { "clangd", "--background-index"}
        })

        vim.lsp.enable("prismals")

        local cmp = require("cmp")
        vim.diagnostic.config({virtual_text = true, virtual_lines = { current_line = true } })
        cmp.setup({
            sources = {
                { name = "nvim_lsp" }
              },
            mapping = cmp.mapping.preset.insert({
                ['<C-p>'] = cmp.mapping.select_prev_item({behavior = 'select'}),
                ['<C-n>'] = cmp.mapping.select_next_item({behavior = 'select'}),

                -- `Enter` key to confirm completion
                ['<CR>'] = cmp.mapping.confirm({select = false}),

                -- Ctrl+Space to trigger completion menu
                ['<C-Space>'] = cmp.mapping.complete(),

                -- Scroll up and down in the completion documentation
                ['<C-u>'] = cmp.mapping.scroll_docs(-4),
                ['<C-d>'] = cmp.mapping.scroll_docs(4),
              }),
              snippet = {
                expand = function(args)
                  vim.snippet.expand(args.body)
                end,
              }
            })
    end
}
