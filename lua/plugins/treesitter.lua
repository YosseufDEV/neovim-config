return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "master",
	version = false,
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile", "BufWritePre", "VeryLazy" },
	cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
	opts_extend = { "ensure_installed" },
	opts = {
		highlight = {
			enable = true,
        },
		ensure_installed = { "svelte", "typescript", "javascript", "html", "css" },
	},
    config = function(_, opts)
        require("nvim-treesitter.configs").setup(opts)
    end,
}
