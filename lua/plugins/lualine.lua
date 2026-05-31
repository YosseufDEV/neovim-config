return {
    'nvim-lualine/lualine.nvim',
    config=function()
        require('lualine').setup {
            options = {
                theme = 'gruvbox-material',
                component_separators = '|',
                section_separators = '',
            },
        }
    end
}
