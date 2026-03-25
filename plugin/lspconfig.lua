local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local on_attach = function(client, bufnr)
	if client.server_capabilities.documentFormattingProvider then
		vim.api.nvim_command [[augroup Format]]
		vim.api.nvim_command [[autocmd! * <buffer>]]
		vim.api.nvim_command [[augroup END]]
	end
end

vim.lsp.config.typescripttools = {
	on_attach = on_attach,
	filetypes = { "javascript", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
	capabilities = capabilities,
}

vim.lsp.config.lua_ls = {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {'vim'},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
}

vim.lsp.config.cssmodules_ls = {}

vim.lsp.config.cssls = {
	capabilities = capabilities,
}

vim.lsp.config.marksman = {}

vim.lsp.enable('typescripttools')
vim.lsp.enable('lua_ls')
vim.lsp.enable('cssmodules_ls')
vim.lsp.enable('cssls')
vim.lsp.enable('marksman')
