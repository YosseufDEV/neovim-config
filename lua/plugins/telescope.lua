return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = { 'nvim-lua/plenary.nvim', { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' } },
    config = function()
        require('telescope').load_extension('harpoon')
        require('telescope').load_extension('fzf')
	    local builtin = require('telescope.builtin')

		vim.keymap.set("n", "<space>fb", ":Telescope file_browser<CR>")
		vim.keymap.set("n", "<space>fc", ":Telescope file_browser path=%:p:h select_buffer=true<CR>")
		vim.keymap.set("n", "<leader>fh", ":Telescope harpoon marks<CR>")


		vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = 'Telescope find files' })
		vim.keymap.set('n', '<leader>ps', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end, { desc = 'Telescope grep string' })
		vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
		vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
        require('telescope').setup {
            defaults = {
                 file_ignore_patterns = { "node_modules", "dist", "build" },
            },
            pickers = {
                find_files = {
                    hidden = true
                }
            }
        }
    end
}



