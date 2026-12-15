return {
    'nvim-lualine/lualine.nvim',
    config=function()
        require('lualine').setup {
            options = {
                theme = 'horizon',
                component_separators = '|',
                section_separators = '',
            },
        }
    end
}
