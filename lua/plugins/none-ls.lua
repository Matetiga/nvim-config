return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")
		null_ls.setup({
			sources = {
        -- open Mason with ":Mason" and search for the formatter
        -- https://youtu.be/SxuwQJ0JHMU?si=4PQ4TjcaXCBeUGM0

        -- for Lua
				null_ls.builtins.formatting.stylua,

        -- for JavaScript, html, css, jsx
				null_ls.builtins.formatting.prettier,
				-- null_ls.builtins.diagnostics.eslint_d,
			},
		})

		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
