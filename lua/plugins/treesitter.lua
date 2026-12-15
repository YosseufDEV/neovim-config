return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	version = false,
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile", "BufWritePre", "VeryLazy" },
	cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
	opts_extend = { "ensure_installed" },
	opts = {
		highlight = {
			enable = true,
        },
		ensure_installed = { "svelte", "typescript", "javascript", "css" },
	},
}
