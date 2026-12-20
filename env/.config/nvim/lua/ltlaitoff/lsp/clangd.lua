-- Leaving this empty will use the default options from the
-- `nvim-lspconfig` plugin. See |:h vim.lsp.Config| for all
-- available fields, and see below for more customization.
local config = {}

vim.lsp.config('clangd', config)
vim.lsp.enable('clangd')

local fixed_width_int_types = {
	"int8",          "int16",          "int32",          "int64",    "int128",
	"uint8",         "uint16",         "uint32",         "uint64",   "uint128",
	"int8_t",        "int16_t",        "int32_t",        "int64_t",  "int128_t",
	"uint8_t",       "uint16_t",       "uint32_t",       "uint64_t", "uint128_t",
	"int_fast8_t",   "int_fast16_t",   "int_fast32_t",   "int_fast64_t",
	"uint_fast8_t",  "uint_fast16_t",  "uint_fast32_t",  "uint_fast64_t",
	"int_least8_t",  "int_least16_t",  "int_least32_t",  "int_least64_t",
	"uint_least8_t", "uint_least16_t", "uint_least32_t", "uint_least64_t",
}

local fixed_width_int_type_set = {}
for _, name in ipairs(fixed_width_int_types) do
	fixed_width_int_type_set[name] = true
end

-- clangd semantic tokens have higher priority than tree-sitter. Override
-- tokens for fixed-width integer typedef names so they keep the built-in type
-- color instead of looking like user-defined types.
vim.api.nvim_create_autocmd("LspTokenUpdate", {
	callback = function(ev)
		local ft = vim.bo[ev.buf].filetype
		if ft ~= "c" and ft ~= "cpp" then
			return
		end

		local token = ev.data.token
		local type_tokens = {
			type = true,
			class = true,
			struct = true,
			enum = true,
			typeAlias = true,
		}
		if not type_tokens[token.type] then
			return
		end

		local line = vim.api.nvim_buf_get_lines(ev.buf, token.line, token.line + 1, false)[1]
		if not line then
			return
		end

		local name = line:sub(token.start_col + 1, token.end_col)
		if fixed_width_int_type_set[name] then
			vim.lsp.semantic_tokens.highlight_token(
				token,
				ev.buf,
				ev.data.client_id,
				"@type.builtin"
			)
		end
	end,
})
