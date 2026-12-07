-- ansi-bold: a colorscheme that only uses the terminal's own 16-color palette.
--
-- Nothing here is a hex color, and the background is left to the terminal, so
-- Neovim looks like part of whatever terminal theme is active (light or dark)
-- and follows it when the theme changes. Used when running inside Rex; see
-- lua/plugins/rosepine.lua. Same idea as fish's "ANSI Bold" theme.
--
-- Palette slots: 1 red, 2 green, 3 yellow, 4 blue, 5 magenta, 6 cyan,
-- 8 bright black (gray). 0/7/15 are only used as backgrounds, because they are
-- near-black or near-white depending on the terminal theme.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = false -- use palette slots, not 24-bit colors
vim.g.colors_name = "ansi-bold"

-- Neovim asks the terminal whether its background is light or dark and reloads
-- this file when the answer changes, so `subtle` always suits the theme.
local light = vim.o.background == "light"
local subtle = light and 7 or 0 -- a faint background for cursor line, floats, menus

local red, green, yellow, blue, magenta, cyan, gray = 1, 2, 3, 4, 5, 6, 8

local groups = {
	-- editor
	Normal = {},
	NormalFloat = { ctermbg = subtle },
	FloatBorder = { ctermfg = gray, ctermbg = subtle },
	FloatTitle = { ctermfg = magenta, ctermbg = subtle, bold = true },
	CursorLine = { ctermbg = subtle },
	CursorColumn = { ctermbg = subtle },
	ColorColumn = { ctermbg = subtle },
	LineNr = { ctermfg = gray },
	CursorLineNr = { ctermfg = magenta, bold = true },
	SignColumn = {},
	FoldColumn = { ctermfg = gray },
	Folded = { ctermfg = gray, ctermbg = subtle, italic = true },
	WinSeparator = { ctermfg = gray },
	VertSplit = { ctermfg = gray },
	StatusLine = { ctermbg = subtle, bold = true },
	StatusLineNC = { ctermfg = gray, ctermbg = subtle },
	WinBar = { bold = true },
	WinBarNC = { ctermfg = gray },
	TabLine = { ctermfg = gray, ctermbg = subtle },
	TabLineFill = { ctermbg = subtle },
	TabLineSel = { ctermfg = magenta, bold = true },
	NonText = { ctermfg = gray },
	Whitespace = { ctermfg = gray },
	EndOfBuffer = { ctermfg = gray },
	SpecialKey = { ctermfg = gray },
	Conceal = { ctermfg = gray },
	Directory = { ctermfg = cyan, bold = true },
	Title = { ctermfg = magenta, bold = true },
	MatchParen = { ctermfg = magenta, bold = true, underline = true },

	-- Selections and matches: a colored block with the terminal background
	-- color as text (reverse swaps the two), readable on light and dark.
	Visual = { ctermfg = magenta, reverse = true },
	Search = { ctermfg = yellow, reverse = true },
	CurSearch = { ctermfg = red, reverse = true, bold = true },
	IncSearch = { ctermfg = red, reverse = true, bold = true },
	Substitute = { ctermfg = red, reverse = true },
	QuickFixLine = { ctermbg = subtle, bold = true },

	-- popup menu
	Pmenu = { ctermbg = subtle },
	PmenuSel = { ctermfg = magenta, reverse = true, bold = true },
	PmenuKind = { ctermfg = cyan, ctermbg = subtle },
	PmenuExtra = { ctermfg = gray, ctermbg = subtle },
	PmenuMatch = { ctermfg = magenta, ctermbg = subtle, bold = true },
	PmenuSbar = { ctermbg = subtle },
	PmenuThumb = { ctermbg = gray },
	WildMenu = { ctermfg = magenta, reverse = true, bold = true },

	-- messages
	ModeMsg = { bold = true },
	MoreMsg = { ctermfg = green, bold = true },
	Question = { ctermfg = green, bold = true },
	ErrorMsg = { ctermfg = red, bold = true },
	WarningMsg = { ctermfg = yellow, bold = true },

	-- syntax
	Comment = { ctermfg = gray, italic = true },
	Constant = { ctermfg = yellow },
	String = { ctermfg = green },
	Character = { ctermfg = green },
	Number = { ctermfg = yellow },
	Float = { ctermfg = yellow },
	Boolean = { ctermfg = yellow, bold = true },
	Identifier = {},
	Function = { ctermfg = blue, bold = true },
	Statement = { ctermfg = magenta, bold = true },
	Keyword = { ctermfg = magenta, bold = true },
	Conditional = { ctermfg = magenta, bold = true },
	Repeat = { ctermfg = magenta, bold = true },
	Exception = { ctermfg = magenta, bold = true },
	Label = { ctermfg = magenta },
	Operator = { ctermfg = cyan },
	PreProc = { ctermfg = magenta },
	Include = { ctermfg = magenta, bold = true },
	Define = { ctermfg = magenta },
	Macro = { ctermfg = blue },
	Type = { ctermfg = cyan, bold = true },
	StorageClass = { ctermfg = magenta, bold = true },
	Structure = { ctermfg = cyan, bold = true },
	Typedef = { ctermfg = cyan, bold = true },
	Special = { ctermfg = cyan },
	SpecialChar = { ctermfg = yellow, bold = true },
	SpecialComment = { ctermfg = gray, bold = true },
	Delimiter = { ctermfg = gray },
	Tag = { ctermfg = magenta },
	Underlined = { underline = true },
	Todo = { ctermfg = yellow, reverse = true, bold = true },
	Error = { ctermfg = red, bold = true },

	-- treesitter: most captures already link to the groups above
	["@variable"] = {},
	["@variable.builtin"] = { ctermfg = magenta, italic = true }, -- self, this
	["@variable.parameter"] = { italic = true },
	["@module"] = { italic = true }, -- namespaces such as std::env
	["@constructor"] = { ctermfg = cyan },
	["@keyword.import"] = { ctermfg = magenta, bold = true },
	["@punctuation.special"] = { ctermfg = cyan },
	["@string.escape"] = { ctermfg = yellow, bold = true },
	["@markup.heading"] = { ctermfg = magenta, bold = true },
	["@markup.link"] = { ctermfg = blue, underline = true },
	["@markup.raw"] = { ctermfg = green },

	-- diagnostics
	DiagnosticError = { ctermfg = red },
	DiagnosticWarn = { ctermfg = yellow },
	DiagnosticInfo = { ctermfg = blue },
	DiagnosticHint = { ctermfg = cyan },
	DiagnosticOk = { ctermfg = green },
	DiagnosticUnderlineError = { ctermfg = red, underline = true },
	DiagnosticUnderlineWarn = { ctermfg = yellow, underline = true },
	DiagnosticUnderlineInfo = { underline = true },
	DiagnosticUnderlineHint = { underline = true },
	DiagnosticUnnecessary = { ctermfg = gray },

	-- diffs and spelling
	Added = { ctermfg = green },
	Changed = { ctermfg = yellow },
	Removed = { ctermfg = red },
	DiffAdd = { ctermfg = green },
	DiffChange = { ctermfg = yellow },
	DiffDelete = { ctermfg = red },
	DiffText = { ctermfg = yellow, reverse = true },
	SpellBad = { ctermfg = red, underline = true },
	SpellCap = { underline = true },
	SpellRare = { underline = true },
	SpellLocal = { underline = true },
}

for name, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, name, spec)
end
