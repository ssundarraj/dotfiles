return {
	{
		-- Highlight, edit, and navigate code
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		-- [[ Configure Treesitter ]] See `:help nvim-treesitter`
		config = function()
			require("nvim-treesitter").setup()
			require("nvim-treesitter").install({
				"astro",
				"bash",
				"c",
				"cpp",
				"diff",
				"html",
				"go",
				"javascript",
				"json",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"query",
				"python",
				"ron",
				"rust",
				"typescript",
				"tsx",
				"vim",
				"vimdoc",
			})
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter-highlight", { clear = true }),
				callback = function(event)
					local lang = vim.treesitter.language.get_lang(vim.bo[event.buf].filetype)
					if lang and vim.treesitter.language.add(lang) then
						vim.treesitter.start(event.buf, lang)
					end
				end,
			})
		end,
		--    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		lazy = false,
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = {
					lookahead = true,
				},
			})
			for key, capture in pairs({
				aa = "@parameter.outer",
				ia = "@parameter.inner",
				af = "@function.outer",
				["if"] = "@function.inner",
				ac = "@class.outer",
				ic = "@class.inner",
			}) do
				vim.keymap.set({ "x", "o" }, key, function()
					require("nvim-treesitter-textobjects.select").select_textobject(capture, "textobjects")
				end, { desc = "Select " .. capture })
			end
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = "VeryLazy",
		opts = { mode = "cursor", max_lines = 0, multiline_threshold = 3 },
		config = function(_, opts)
			local context = require("treesitter-context")
			context.setup(opts)

			-- Diffview revision buffers do not emit BufReadPost.
			vim.api.nvim_create_autocmd("User", {
				group = vim.api.nvim_create_augroup("treesitter-context-diffview", { clear = true }),
				pattern = "DiffviewDiffBufRead",
				callback = function()
					if context.enabled() then
						context.enable()
					end
				end,
			})
		end,
	},
}
