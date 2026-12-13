-- elflord_refined: jsuarez's elflord variant (github.com/jsuarez5341/Config),
-- tuned for comfort. Same idea, same roles: cyan text on dark teal, red for
-- keywords and preprocessor, blue for identifiers, white for constants and
-- functions. The pure Cyan / Red / Blue / White of the original are replaced
-- with softer versions of each hue, and comments are dimmed instead of white.
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "elflord_refined"
vim.o.background = "dark"
vim.o.termguicolors = true

local c = {
	-- Deep teal water, rising in brightness
	bg = "#061a1a", -- jsuarez's background
	bg_float = "#092020",
	bg_alt = "#0b2424", -- cursor line
	bg_soft = "#0f3030", -- bars, menus
	selection = "#1a4f4c",
	line = "#16403f",
	ghost = "#1f4a49", -- indent guides, non-text
	muted = "#3f7a78", -- borders

	-- Cyan text
	fg = "#9fe0dc", -- Normal, was Cyan
	fg_dim = "#6fb3b0",
	fg_bright = "#edf6f5", -- was White
	comment = "#629f9c",

	-- Red family
	red = "#e26d66", -- keywords, was Red
	salmon = "#ec9c8e", -- types
	orange = "#e6a97a", -- warnings

	-- Blue family
	blue = "#7fb3ea", -- identifiers, was Blue
	blue_dim = "#5389c0", -- punctuation, line numbers
	sky = "#9ecdf2", -- preprocessor highlights, links

	-- Interface accents
	cyan = "#4fd6d0", -- cursor, selection highlight
	yellow = "#e8d48a", -- search, todo
	green = "#8ad9a3", -- additions, hints

	-- Coloured backgrounds
	add_bg = "#0c2a20",
	change_bg = "#26290f",
	delete_bg = "#2e1816",
	warn_bg = "#2b2113",
	diff_text_bg = "#3a4a2a",
}

local hl = {
	-- Editor
	Normal = { fg = c.fg, bg = c.bg },
	NormalNC = { fg = c.fg, bg = c.bg },
	Terminal = { fg = c.fg, bg = c.bg },
	Cursor = { fg = c.bg, bg = c.cyan },
	CursorIM = { fg = c.bg, bg = c.cyan },
	CursorLine = { bg = c.bg_alt },
	CursorColumn = { bg = c.bg_alt },
	CursorLineFold = { bg = c.bg_alt },
	CursorLineSign = { bg = c.bg_alt },
	ColorColumn = { bg = c.bg_alt },
	LineNr = { fg = c.blue_dim },
	CursorLineNr = { fg = c.cyan, bg = c.bg_alt, bold = true },
	SignColumn = { fg = c.muted, bg = c.bg },
	FoldColumn = { fg = c.muted, bg = c.bg },
	Folded = { fg = c.fg_dim, bg = c.bg_soft },
	Conceal = { fg = c.muted },
	WinSeparator = { fg = c.line, bg = c.bg },
	VertSplit = { fg = c.line, bg = c.bg },
	NonText = { fg = c.ghost },
	Whitespace = { fg = c.ghost },
	SpecialKey = { fg = c.muted },
	EndOfBuffer = { fg = c.bg },

	-- Bars
	StatusLine = { fg = c.fg, bg = c.bg_soft },
	StatusLineNC = { fg = c.fg_dim, bg = c.bg_alt },
	StatusLineTerm = { fg = c.fg, bg = c.bg_soft },
	StatusLineTermNC = { fg = c.fg_dim, bg = c.bg_soft },
	WinBar = { fg = c.fg, bg = c.bg_alt },
	WinBarNC = { fg = c.fg_dim, bg = c.bg_alt },
	TabLine = { fg = c.fg_dim, bg = c.bg_alt },
	TabLineFill = { bg = c.bg },
	TabLineSel = { fg = c.bg, bg = c.fg, bold = true },

	-- Floating windows
	NormalFloat = { fg = c.fg, bg = c.bg_float },
	FloatBorder = { fg = c.blue_dim, bg = c.bg_float },
	FloatTitle = { fg = c.fg_bright, bg = c.bg_float, bold = true },

	-- Menus
	Pmenu = { fg = c.fg, bg = c.bg_float },
	PmenuSel = { fg = c.bg, bg = c.fg, bold = true },
	PmenuMatch = { fg = c.blue, bold = true },
	PmenuMatchSel = { fg = c.bg, bg = c.fg, bold = true },
	PmenuKind = { fg = c.fg_dim, bg = c.bg_float },
	PmenuKindSel = { fg = c.bg, bg = c.fg },
	PmenuExtra = { fg = c.muted, bg = c.bg_float },
	PmenuExtraSel = { fg = c.bg, bg = c.fg },
	PmenuSbar = { bg = c.bg_soft },
	PmenuThumb = { bg = c.muted },
	WildMenu = { fg = c.bg, bg = c.fg, bold = true },

	-- Selection / search
	Visual = { bg = c.selection },
	VisualNOS = { bg = c.selection },
	Search = { fg = c.bg, bg = c.yellow },
	IncSearch = { fg = c.bg, bg = c.orange },
	CurSearch = { fg = c.bg, bg = c.orange, bold = true },
	MatchParen = { fg = c.blue, bold = true },
	QuickFixLine = { bg = c.bg_soft },

	-- Messages
	Directory = { fg = c.blue, bold = true },
	Title = { fg = c.fg_bright, bold = true },
	Question = { fg = c.green },
	MoreMsg = { fg = c.green },
	ModeMsg = { fg = c.fg_bright, bold = true },
	ErrorMsg = { fg = c.red, bold = true },
	WarningMsg = { fg = c.orange },
	MsgArea = { fg = c.fg, bg = c.bg },
	MsgSeparator = { fg = c.line, bg = c.bg },

	-- Syntax (Vim groups)
	Comment = { fg = c.comment, italic = true },
	Constant = { fg = c.fg_bright },
	Identifier = { fg = c.blue },
	Function = { fg = c.fg_bright },
	Statement = { fg = c.red, bold = true },
	Repeat = { fg = c.red },
	Conditional = { fg = c.red },
	Operator = { fg = c.fg },
	PreProc = { fg = c.red },
	Type = { fg = c.salmon },
	Special = { fg = c.blue },
	Underlined = { fg = c.blue, underline = true },
	Ignore = { fg = c.muted },
	Error = { fg = c.red, bold = true },
	Todo = { fg = c.yellow, bold = true },
	ParenHighlight = { fg = c.blue_dim },

	-- Diff
	DiffAdd = { fg = c.green, bg = c.add_bg },
	DiffChange = { fg = c.yellow, bg = c.change_bg },
	DiffDelete = { fg = c.red, bg = c.delete_bg },
	DiffText = { fg = c.fg_bright, bg = c.diff_text_bg, bold = true },
	Added = { fg = c.green },
	Changed = { fg = c.yellow },
	Removed = { fg = c.red },

	-- Diagnostics
	DiagnosticError = { fg = c.red },
	DiagnosticWarn = { fg = c.orange },
	DiagnosticInfo = { fg = c.cyan },
	DiagnosticHint = { fg = c.green },
	DiagnosticOk = { fg = c.green },
	DiagnosticUnderlineError = { sp = c.red, undercurl = true },
	DiagnosticUnderlineWarn = { sp = c.orange, undercurl = true },
	DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
	DiagnosticUnderlineHint = { sp = c.green, undercurl = true },
	DiagnosticVirtualTextError = { fg = c.red, bg = c.delete_bg },
	DiagnosticVirtualTextWarn = { fg = c.orange, bg = c.warn_bg },
	DiagnosticVirtualTextInfo = { fg = c.cyan, bg = c.bg_soft },
	DiagnosticVirtualTextHint = { fg = c.green, bg = c.add_bg },
	LspReferenceText = { bg = c.selection },
	LspReferenceRead = { bg = c.selection },
	LspReferenceWrite = { bg = c.selection, underline = true },

	-- Syntax (Treesitter)
	["@variable"] = { fg = c.blue },
	["@variable.builtin"] = { fg = c.blue, italic = true },
	["@variable.parameter"] = { fg = c.blue, italic = true },
	["@constant"] = { fg = c.fg_bright },
	["@constant.builtin"] = { fg = c.fg_bright, bold = true },
	["@module"] = { fg = c.blue },
	["@label"] = { fg = c.red },
	["@string"] = { fg = c.fg_bright },
	["@string.escape"] = { fg = c.blue },
	["@string.special"] = { fg = c.blue },
	["@character"] = { fg = c.fg_bright },
	["@number"] = { fg = c.fg_bright },
	["@boolean"] = { fg = c.fg_bright, bold = true },
	["@function"] = { fg = c.fg_bright },
	["@function.builtin"] = { fg = c.sky },
	["@function.call"] = { fg = c.fg_bright },
	["@constructor"] = { fg = c.salmon },
	["@keyword"] = { fg = c.red, bold = true },
	["@keyword.function"] = { fg = c.red, bold = true },
	["@keyword.operator"] = { fg = c.red },
	["@keyword.return"] = { fg = c.red },
	["@keyword.directive"] = { fg = c.red, italic = true },
	["@operator"] = { fg = c.fg },
	["@type"] = { fg = c.salmon },
	["@type.builtin"] = { fg = c.salmon, italic = true },
	["@type.qualifier"] = { fg = c.red },
	["@property"] = { fg = c.fg },
	["@field"] = { fg = c.fg },
	["@variable.member"] = { fg = c.fg },
	["@punctuation"] = { fg = c.blue_dim },
	["@punctuation.bracket"] = { fg = c.blue_dim },
	["@punctuation.delimiter"] = { fg = c.blue_dim },
	["@comment"] = { fg = c.comment, italic = true },
	["@comment.error"] = { fg = c.red, bold = true },
	["@comment.warning"] = { fg = c.orange, bold = true },
	["@comment.todo"] = { fg = c.yellow, bold = true },
	["@comment.note"] = { fg = c.blue, bold = true },
	["@tag"] = { fg = c.blue },
	["@tag.attribute"] = { fg = c.fg },
	["@tag.delimiter"] = { fg = c.blue_dim },
	["@markup.heading"] = { fg = c.red, bold = true },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.link"] = { fg = c.blue, underline = true },
	["@markup.list"] = { fg = c.red },
	["@markup.raw"] = { fg = c.fg_bright },

	-- blink.cmp
	BlinkCmpMenu = { fg = c.fg, bg = c.bg_float },
	BlinkCmpMenuBorder = { fg = c.blue_dim, bg = c.bg_float },
	BlinkCmpMenuSelection = { fg = c.fg_bright, bg = c.selection, bold = true },
	BlinkCmpLabel = { fg = c.fg },
	BlinkCmpLabelMatch = { fg = c.blue, bold = true },
	BlinkCmpLabelDetail = { fg = c.muted },
	BlinkCmpLabelDescription = { fg = c.fg_dim },
	BlinkCmpLabelDeprecated = { fg = c.muted, strikethrough = true },
	BlinkCmpSource = { fg = c.muted },
	BlinkCmpKind = { fg = c.salmon },
	BlinkCmpScrollBarThumb = { bg = c.muted },
	BlinkCmpScrollBarGutter = { bg = c.bg_soft },
	BlinkCmpDoc = { fg = c.fg, bg = c.bg_float },
	BlinkCmpDocBorder = { fg = c.blue_dim, bg = c.bg_float },
	BlinkCmpDocCursorLine = { bg = c.bg_soft },
	BlinkCmpDocSeparator = { fg = c.line },
	BlinkCmpSignatureHelp = { fg = c.fg, bg = c.bg_float },
	BlinkCmpSignatureHelpBorder = { fg = c.blue_dim, bg = c.bg_float },
	BlinkCmpSignatureHelpActiveParameter = { fg = c.blue, bold = true },
	BlinkCmpGhostText = { fg = c.ghost },
	CmpItemAbbr = { fg = c.fg },
	CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = true },
	CmpItemAbbrMatch = { fg = c.blue, bold = true },
	CmpItemAbbrMatchFuzzy = { fg = c.blue, bold = true },
	CmpItemKind = { fg = c.salmon },
	CmpItemMenu = { fg = c.muted },

	-- gitsigns
	GitSignsAdd = { fg = c.green, bg = c.bg },
	GitSignsChange = { fg = c.yellow, bg = c.bg },
	GitSignsDelete = { fg = c.red, bg = c.bg },
	GitSignsChangedelete = { fg = c.orange, bg = c.bg },
	GitSignsTopdelete = { fg = c.red, bg = c.bg },
	GitSignsUntracked = { fg = c.blue, bg = c.bg },
	GitSignsAddLn = { bg = c.add_bg },
	GitSignsChangeLn = { bg = c.change_bg },
	GitSignsCurrentLineBlame = { fg = c.muted },
	GitSignsAddPreview = { bg = c.add_bg },
	GitSignsDeletePreview = { bg = c.delete_bg },

	-- neo-tree
	NeoTreeNormal = { fg = c.fg, bg = c.bg },
	NeoTreeNormalNC = { fg = c.fg, bg = c.bg },
	NeoTreeWinSeparator = { fg = c.line, bg = c.bg },
	NeoTreeEndOfBuffer = { fg = c.bg },
	NeoTreeCursorLine = { bg = c.bg_alt },
	NeoTreeDirectoryName = { fg = c.blue },
	NeoTreeDirectoryIcon = { fg = c.blue },
	NeoTreeFileName = { fg = c.fg },
	NeoTreeFileNameOpened = { fg = c.fg_bright },
	NeoTreeRootName = { fg = c.fg_bright, bold = true },
	NeoTreeIndentMarker = { fg = c.ghost },
	NeoTreeExpander = { fg = c.muted },
	NeoTreeSymbolicLinkTarget = { fg = c.sky },
	NeoTreeDotfile = { fg = c.muted },
	NeoTreeGitAdded = { fg = c.green },
	NeoTreeGitModified = { fg = c.yellow },
	NeoTreeGitDeleted = { fg = c.red },
	NeoTreeGitRenamed = { fg = c.sky },
	NeoTreeGitUntracked = { fg = c.blue },
	NeoTreeGitConflict = { fg = c.red, bold = true },
	NeoTreeGitIgnored = { fg = c.muted },

	-- LazyVim pickers / notifications / misc
	SnacksPicker = { fg = c.fg, bg = c.bg_float },
	SnacksPickerListCursorLine = { bg = c.bg_soft },
	SnacksPickerInput = { fg = c.fg, bg = c.bg_float },
	SnacksPickerMatch = { fg = c.blue, bold = true },
	SnacksPickerDir = { fg = c.blue },
	SnacksPickerDimmed = { fg = c.muted },
	SnacksPickerSelected = { fg = c.blue, bold = true },
	SnacksIndent = { fg = c.line },
	SnacksIndentScope = { fg = c.muted },
	SnacksNotifierBorder = { fg = c.line, bg = c.bg_float },
	SnacksNotifierTitle = { fg = c.fg_bright, bg = c.bg_float, bold = true },
	TroubleText = { fg = c.fg },
	TroubleFilename = { fg = c.fg_dim },
	TroubleCount = { fg = c.muted },
	FlashLabel = { fg = c.bg, bg = c.yellow, bold = true },
	FlashMatch = { fg = c.fg_bright, bg = c.selection },
	FlashCurrent = { fg = c.fg_bright, bg = c.bg_soft },
	FlashBackdrop = { fg = c.muted },
	WhichKeyDesc = { fg = c.blue },
	WhichKeyGroup = { fg = c.red, bold = true },
	WhichKeySeparator = { fg = c.muted },
	WhichKeyValue = { fg = c.fg_dim },
	TodoFgFix = { fg = c.red },
	TodoFgTodo = { fg = c.yellow },
	TodoFgHack = { fg = c.green },
	TodoFgNote = { fg = c.blue },
	TodoFgWarn = { fg = c.orange },
	TodoFgPerformance = { fg = c.salmon },

	-- eyeliner.nvim
	EyelinerPrimary = { fg = c.blue, bold = true },
	EyelinerSecondary = { fg = c.fg_bright },
	EyelinerDimmed = { fg = c.muted },
}

for group, opts in pairs(hl) do
	vim.api.nvim_set_hl(0, group, opts)
end

local links = {
	qfLineNr = "LineNr",
	qfFileName = "Directory",
	Substitute = "Search",
	FloatShadow = "NormalFloat",
	FloatShadowThrough = "NormalFloat",
	SpellBad = "DiagnosticUnderlineError",
	SpellCap = "DiagnosticUnderlineWarn",
	SpellRare = "DiagnosticUnderlineInfo",
	SpellLocal = "DiagnosticUnderlineHint",
	LineNrAbove = "LineNr",
	LineNrBelow = "LineNr",
	String = "Constant",
	Character = "Constant",
	Number = "Constant",
	Boolean = "Constant",
	Float = "Number",
	Label = "Statement",
	Keyword = "Statement",
	Exception = "Statement",
	Include = "PreProc",
	Define = "PreProc",
	Macro = "PreProc",
	PreCondit = "PreProc",
	StorageClass = "Type",
	Structure = "Type",
	Typedef = "Type",
	Tag = "Special",
	SpecialChar = "Special",
	Delimiter = "Special",
	SpecialComment = "Special",
	Debug = "Special",
}

for from, to in pairs(links) do
	vim.api.nvim_set_hl(0, from, { link = to })
end

local ansi = {
	"#061a1a", -- black
	"#e26d66", -- red
	"#8ad9a3", -- green
	"#e8d48a", -- yellow
	"#7fb3ea", -- blue
	"#ec9c8e", -- magenta
	"#9fe0dc", -- cyan
	"#edf6f5", -- white
	"#3f7a78", -- bright black
	"#f08b84", -- bright red
	"#a8e8ba", -- bright green
	"#f4e6a8", -- bright yellow
	"#9ecdf2", -- bright blue
	"#f4b8ad", -- bright magenta
	"#c6f2ef", -- bright cyan
	"#ffffff", -- bright white
}
for i, color in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = color
end

local paren_pattern = [=[[\\.,+*={}()\[\]-]]=]

local function highlight_parens()
	for _, m in ipairs(vim.fn.getmatches()) do
		if m.group == "ParenHighlight" then
			return
		end
	end
	vim.fn.matchadd("ParenHighlight", paren_pattern)
end

highlight_parens()
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
	group = vim.api.nvim_create_augroup("elflord_refined_parens", { clear = true }),
	callback = highlight_parens,
})

vim.g["semshi#excluded_hl_groups"] = { "local", "global", "free", "attribute" }

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("elflord_refined_semshi", { clear = true }),
	pattern = "python",
	callback = function()
		vim.api.nvim_set_hl(0, "semshiImported", { fg = c.fg_dim, bold = true })
		vim.api.nvim_set_hl(0, "semshiParameter", { fg = c.fg_dim })
		vim.api.nvim_set_hl(0, "semshiParameterUnused", { fg = c.fg_dim, underline = true })
		vim.api.nvim_set_hl(0, "semshiBuiltin", { fg = c.sky })
		vim.api.nvim_set_hl(0, "semshiSelf", { fg = c.green })
		vim.api.nvim_set_hl(0, "semshiUnresolved", { fg = c.yellow, underline = true })
		vim.api.nvim_set_hl(0, "semshiSelected", { fg = c.fg_bright, bg = c.selection, bold = true })
		vim.api.nvim_set_hl(0, "semshiErrorSign", { fg = c.yellow, bg = c.bg })
		vim.api.nvim_set_hl(0, "semshiErrorChar", { fg = c.yellow, bg = c.bg })
		vim.cmd("sign define semshiError text=E texthl=semshiErrorSign")
	end,
})

vim.cmd("syntax enable")
