if not vim.g.vscode then
	-- OPTIONS
        vim.opt.mouse = ""
	vim.opt.splitright = true
	vim.opt.splitbelow = true

	vim.opt.number = true
	vim.opt.relativenumber = true

	vim.opt.expandtab = true
	vim.opt.shiftwidth = 4
	vim.opt.softtabstop = 4
	vim.opt.tabstop = 4
	vim.opt.smarttab = true

	vim.opt.foldmethod = "expr"
	vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

	vim.opt.foldenable = false
	vim.opt.foldlevel = 99
	vim.opt.foldlevelstart = 99

	-- vim.opt.winborder = 'single'

	vim.diagnostic.config({
		-- Enable/disable inline virtual text at the end of the line
		virtual_text = true,

		-- Show signs in the gutter (left sidebar next to line numbers)
		signs = true,

		-- Underline the problematic code
		underline = true,

		-- Keep error highlights updated while typing in Insert mode
		update_in_insert = false,

		-- Customize the floating window appearance
		float = {
			focused = false,
			style = "minimal",
			border = "rounded",
			source = true, -- Shows the name of the LSP source (e.g., tsserver, pyright)
			header = "",
			prefix = "",
		},
	})

	-- BINDS
	vim.g.mapleader = " "
	vim.keymap.set("n", "<leader>p", "<cmd>Telescope find_files<cr>", { desc = "Telescope find_files" })
	vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Telescope live_grep" })
	vim.keymap.set("n", "<leader>/", "<cmd>Telescope keymaps<cr>", { desc = "Telescope keymaps" })

	vim.keymap.set("n", "<leader>`", function()
		local ok, sshfs = pcall(require, "sshfs.api")
		if ok and sshfs.has_active() then
			sshfs.ssh_terminal()
		else
			vim.cmd("terminal")
		end
	end, { desc = "Open local or SSH terminal" })
	vim.keymap.set("t", "<leader><Esc>", [[<C-\><C-n>]], { noremap = true, desc = "Unfocus terminal" })

	vim.keymap.set("n", "<Tab>", "<C-W>w", { noremap = true, desc = "Focus next split" })
	vim.keymap.set("n", "<S-Tab>", "<C-W>W", { noremap = true, desc = "Focus previous split" })
	vim.keymap.set("n", "<leader>sh", "<C-W>s", { noremap = true, desc = "Create horizontal split" })
	vim.keymap.set("n", "<leader>sv", "<C-W>v", { noremap = true, desc = "Create vertical split" })
	vim.keymap.set("n", "<leader>sq", "<C-W>c", { noremap = true, desc = "Close focused split" })

	vim.keymap.set("n", "<C-h>", "<C-W>h", { noremap = true, desc = "Focus split right" })
	vim.keymap.set("n", "<C-j>", "<C-W>j", { noremap = true, desc = "Focus split down" })
	vim.keymap.set("n", "<C-k>", "<C-W>k", { noremap = true, desc = "Focus split up" })
	vim.keymap.set("n", "<C-l>", "<C-W>l", { noremap = true, desc = "Focus split left" })

	vim.keymap.set("n", "<leader>q", "<cmd>b#|bd#<cr>", { desc = "Close focused buffer" })

	vim.keymap.set("n", "<leader>b.", "<cmd>bnext<cr>", { desc = "Focus next buffer" })
	vim.keymap.set("n", "<leader>b,", "<cmd>bprev<cr>", { desc = "Focus previous buffer" })
	vim.keymap.set("n", "<leader>b/", "<cmd>b#<cr>", { desc = "Focus alternate buffer" })

	vim.keymap.set("n", "<leader>t.", "<cmd>tabnext<cr>", { desc = "Focus next tab" })
	vim.keymap.set("n", "<leader>t,", "<cmd>tabprevious<cr>", { desc = "Focus previous tab" })
	vim.keymap.set("n", "<leader>t/", "<cmd>tabnew<cr>", { desc = "Create new tab" })
	vim.keymap.set("n", "<leader>tq", "<cmd>tabclose<cr>", { desc = "Close focused tab" })

	vim.keymap.set("n", "<leader>hp", "<cmd>Gitsigns preview_hunk<CR>", { desc = "Preview hunk (popup)" })
	vim.keymap.set("n", "<leader>hi", "<cmd>Gitsigns preview_hunk_inline<CR>", { desc = "Preview hunk (inline)" })

	-- PLUGINS
	require("config.lazy")
	vim.lsp.enable("lua_ls")
	require("conform").setup({
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
		formatters_by_ft = {
			lua = { "stylua" },
		},
	})
	require("sshfs").setup({
		-- Your configuration here
		hooks = {
			on_exit = {
				auto_unmount = true, -- auto-disconnect all mounts on :q or exit
				clean_mount_folders = true, -- optionally clean up mount folders after disconnect
			},
			on_mount = {
				auto_change_to_dir = true, -- auto-change current directory to mount point
				auto_run = "none", -- "find" (default), "grep", "live_find", "live_grep", "terminal", "none", or a custom function(ctx)
			},
		},
	})
end

-- EDITORS
vim.api.nvim_create_autocmd("UIEnter", {
	callback = function()
		if vim.g.neovide then
			vim.o.guifont = "Hack Nerd Font:h11.2"
			vim.g.neovide_cursor_trail_size = 0.2
			vim.keymap.set({ "n", "x" }, "<C-S-C>", '"+y', { desc = "Copy to system clipboard" })
			vim.keymap.set({ "i" }, "<C-S-V>", '<Esc>"+pi', { desc = "Paste from system clipboard" })
			vim.keymap.set({ "t" }, "<C-S-V>", [[<C-\><C-n>"+pi]], { desc = "Paste from system clipboard" })
		end
	end,
})

if vim.g.vscode then
	local vscode = require("vscode")
	vim.keymap.set("n", "K", function()
		vscode.action("editor.action.showHover")
	end)
	vim.keymap.set("n", "gd", function()
		vscode.action("editor.action.revealDefinition")
	end)
	vim.keymap.set("n", "<leader>ca", function()
		vscode.action("editor.action.quickFix")
	end)
end
