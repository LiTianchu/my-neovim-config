require("mason").setup({})
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls", -- Lua
		"ts_ls", -- Typescript
		"cssls", -- CSS
		"tailwindcss", -- Tailwind
		"html", -- HTML
		"svelte", -- Svelte
		"omnisharp", -- C#
		"rust_analyzer", -- Rust
		"pyright", -- Python
		"clangd", -- C/C++
		"jdtls", -- Java
		"yamlls", -- YAML
		"jsonls", -- JSON
		"dockerls", -- Docker
		"sqlls", -- SQL
		"graphql", -- GraphQL
		"marksman", -- Markdown
		"eslint", -- ESLint
		"bashls", -- Bash
		"prismals", -- Prisma
		"gopls", -- Go
		"hls", -- Haskell (need to install ghcup on the system first if not will fail to install)
		"ols",
		"slangd",
		"wgsl_analyzer", -- WGSL
		"glsl_analyzer", -- GLSL
		"zls",
		-- "ocamllsp", -- OCaml (need to install opam handled seprately to use opam)
	},
	handlers = {
		function() end, -- no-op default handler: prevents auto-setup of all servers
	},
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- LSP settings for various languages
-- Lua
vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
		},
	},
	on_attach = function(client, _)
		-- Disable lua_ls formatting, use stylua
		client.server_capabilities.documentFormattingProvider = false
	end,
})

vim.lsp.enable("lua_ls")

-- CSS
vim.lsp.config("cssls", {
	capabilities = capabilities,
	settings = {
		css = { validate = true },
		scss = { validate = true },
	},
})
vim.lsp.enable("cssls")

-- Tailwind CSS
vim.lsp.config("tailwindcss", {
	settings = {
		tailwindCSS = {
			includeLanguages = {
				typescript = "javascript",
				typescriptreact = "javascript",
				html = "html",
				css = "css",
				svelte = "html",
				vue = "html",
			},
		},
	},
	capabilities = capabilities,
})

vim.lsp.enable("tailwindcss")

-- TypeScript/JavaScript
vim.lsp.config("ts_ls", {
	capabilities = capabilities,
	settings = {
		typescript = {
			inlayHints = {
				includeInlayParameterNameHints = "all",
				includeInlayParameterNameHintsWhenArgumentMatchesName = false,
				includeInlayFunctionParameterTypeHints = true,
				includeInlayVariableTypeHints = true,
				includeInlayPropertyDeclarationTypeHints = true,
				includeInlayFunctionLikeReturnTypeHints = true,
				includeInlayEnumMemberValueHints = true,
			},
		},
	},
	on_attach = function(client, _)
		-- Disable ts_ls formatting, use prettierd instead
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
	end,
	filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
})
vim.lsp.enable("ts_ls")

-- Svelte
vim.lsp.config("svelte", {
	capabilities = capabilities,
	filetypes = { "svelte" },
	settings = {
		svelte = {
			plugin = {
				typescript = { enable = true },
				css = { enable = true },
				svelte = { format = { enable = false } }, -- Disable built-in formatter to use prettierd
			},
		},
	},
})
vim.lsp.enable("svelte")

-- Rust
vim.lsp.config("rust_analyzer", {
	capabilities = capabilities,
})

vim.lsp.enable("rust_analyzer")

-- C#
vim.lsp.config("omnisharp", {
	capabilities = capabilities,
})
vim.lsp.enable("omnisharp")

-- HTML
vim.lsp.config("html", {
	capabilities = capabilities,
})
vim.lsp.enable("html")

-- Python
vim.lsp.config("pyright", {
	capabilities = capabilities,
})
vim.lsp.enable("pyright")

-- C/C++
vim.lsp.config("clangd", {
	capabilities = capabilities,
})
vim.lsp.enable("clangd")

-- Java
vim.lsp.config("jdtls", {
	capabilities = capabilities,
})
vim.lsp.enable("jdtls")

-- YAML
vim.lsp.config("yamlls", {
	capabilities = capabilities,
})
vim.lsp.enable("yamlls")

-- JSON
vim.lsp.config("jsonls", {
	capabilities = capabilities,
})
vim.lsp.enable("jsonls")

-- Docker
vim.lsp.config("dockerls", {
	capabilities = capabilities,
})
vim.lsp.enable("dockerls")

-- SQL
vim.lsp.config("sqlls", {
	capabilities = capabilities,
})
vim.lsp.enable("sqlls")

-- GraphQL
vim.lsp.config("graphql", {
	capabilities = capabilities,
})
vim.lsp.enable("graphql")

-- Markdown
vim.lsp.config("marksman", {
	capabilities = capabilities,
})
vim.lsp.enable("marksman")

-- ESLint
vim.lsp.config("eslint", {
	capabilities = capabilities,
	settings = {
		experimental = {
			useFlatConfig = true, -- Set this to true for eslint.config.js
		},
	},
})
vim.lsp.enable("eslint")

-- Bash
vim.lsp.config("bashls", {
	capabilities = capabilities,
})
vim.lsp.enable("bashls")

vim.lsp.config("ocaml-lsp", {
	cmd = { "opam", "exec", "--", "ocamllsp" },
	filetypes = { "ocaml", "ocaml.menhir", "ocaml.interface", "ocaml.ocamllex", "reason", "dune" },
	capabilities = capabilities,
})

vim.lsp.enable("ocaml-lsp")

vim.lsp.config("prismals", {
	capabilities = capabilities,
})
vim.lsp.enable("prismals")

local function godot_lsp_cmd()
	if vim.fn.has("win32") == 1 then
		return { "ncat", "localhost", "6005" }
	else
		return vim.lsp.rpc.connect("127.0.0.1", 6005)
	end
end

local gdscript_config = {
	capabilities = capabilities,
	cmd = godot_lsp_cmd(),
	filetypes = { "gdscript" },
	root_dir = function(bufnr, cb)
		cb(vim.fs.root(bufnr, { "project.godot" }))
	end,
}

vim.lsp.config("gdscript", gdscript_config)
vim.lsp.enable("gdscript")

vim.lsp.config("gopls", {
	capabilities = capabilities,
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
				shadow = true,
			},
			staticcheck = true,
			gofumpt = true, -- stricter formatting (needs gofumpt installed)
		},
	},
})
vim.lsp.enable("gopls")

-- Haskell
vim.lsp.config("hls", {
	capabilities = capabilities,
	cmd = { "haskell-language-server-wrapper", "--lsp" },
	filetypes = { "haskell", "lhaskell" },
})
vim.lsp.enable("hls")

-- Odin
vim.lsp.config("ols", {
	capabilities = capabilities,
})
vim.lsp.enable("ols")

vim.lsp.config("slangd", {
	capabilities = capabilities,
})

vim.lsp.enable("slangd")

vim.lsp.config("wgsl_analyzer", {
	capabilities = capabilities,
})
vim.lsp.enable("wgsl_analyzer")

vim.lsp.config("glsl_analyzer", {
	capabilities = capabilities,
})

vim.lsp.enable("glsl_analyzer")

-- Prolog
-- Need to install SWI-Prolog 10.0 or higher https://www.swi-prolog.org/build/PPA.html
-- Then install the LSP server using the following command in SWI-Prolog:
-- swipl pack install lsp_server
local prolog_config = {
	capabilities = capabilities,
	cmd = {
		"swipl",
		"-g",
		"use_module(library(lsp_server))",
		"-g",
		"lsp_server:main",
		"-t",
		"halt",
		"--",
		"stdio",
	},
	root_markers = { ".git" },
	filetypes = { "prolog" },
}
vim.lsp.config("prolog", prolog_config)
vim.lsp.enable("prolog")

vim.lsp.config("zls", {
	capabilities = capabilities,
})
vim.lsp.enable("zls")
