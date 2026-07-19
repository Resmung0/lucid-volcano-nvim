-- Lucid Volcano
-- Neovim colorscheme convertido do tema VSCode "Lucid Volcano"
-- Gerado a partir de lucid-volcano-lava.json

if vim.g.colors_name then
  vim.cmd("hi clear")
end
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "lucid-volcano"

local c = {
  bg          = "#181b28",
  bg_dark     = "#1e2031",
  bg_darker   = "#252234",
  bg_lighter  = "#30354b",
  fg          = "#ffffff",
  fg_dim      = "#cccccc",
  fg_muted    = "#9299b8",
  comment     = "#474c60",
  border      = "#3a3554",
  pink        = "#f20d63",   -- keywords, storage, funções, statusline
  pink_dark   = "#b81e58",
  pink_bright = "#ff0060",
  purple      = "#891fff",   -- strings, números, atributos
  yellow      = "#cca700",   -- warnings
  gray        = "#8c8c8c",
  selection   = "#8d184b",
  none        = "NONE",
}

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Indicadores extras (setups modernos usam "signs")
hl("NvimTreeCopiedHL",           { bg = c.selection })
hl("NvimTreeCutHL",              { fg = c.pink, strikethrough = true })

-- =====================================================
-- Grupos base do editor
-- =====================================================
hl("Normal",        { fg = c.fg, bg = c.bg })
hl("NormalNC",       { fg = c.fg, bg = c.bg })
hl("NormalFloat",    { fg = c.fg, bg = c.bg_darker })
hl("FloatBorder",    { fg = c.border, bg = c.bg_darker })
hl("FloatTitle",     { fg = c.fg, bg = c.bg_darker, bold = true })
hl("Cursor",         { fg = c.bg, bg = c.pink })
hl("CursorLine",     { bg = "#1f2233" })
hl("CursorLineNr",   { fg = c.fg, bold = true })
hl("LineNr",         { fg = c.comment })
hl("SignColumn",     { fg = c.comment, bg = c.bg })
hl("ColorColumn",    { bg = c.bg_darker })
hl("Visual",         { bg = c.selection })
hl("VisualNOS",      { bg = c.selection })
hl("Search",         { fg = c.bg, bg = c.pink })
hl("IncSearch",      { fg = c.bg, bg = c.pink_bright })
hl("CurSearch",      { fg = c.bg, bg = c.pink_bright })
hl("Substitute",     { fg = c.bg, bg = c.purple })
hl("MatchParen",     { fg = c.fg, bg = c.none, bold = true, underline = true })
hl("Whitespace",     { fg = "#262a39" })
hl("NonText",        { fg = c.comment })
hl("EndOfBuffer",    { fg = c.bg })
hl("Folded",         { fg = c.fg_muted, bg = c.bg_darker })
hl("FoldColumn",     { fg = c.comment, bg = c.bg })
hl("VertSplit",      { fg = c.comment })
hl("WinSeparator",   { fg = c.comment })
hl("Pmenu",          { fg = c.fg, bg = c.bg_darker })
hl("PmenuSel",       { fg = c.fg, bg = c.pink })
hl("PmenuSbar",      { bg = c.bg_darker })
hl("PmenuThumb",     { bg = c.comment })
hl("WildMenu",       { fg = c.fg, bg = c.pink })
hl("Directory",      { fg = c.purple })
hl("Title",          { fg = c.fg, bold = true })
hl("ErrorMsg",       { fg = c.pink })
hl("WarningMsg",     { fg = c.yellow })
hl("ModeMsg",        { fg = c.fg })
hl("MoreMsg",        { fg = c.purple })
hl("Question",       { fg = c.purple })
hl("SpecialKey",     { fg = c.comment })
hl("SpellBad",       { sp = c.pink, undercurl = true })
hl("SpellCap",       { sp = c.purple, undercurl = true })
hl("SpellLocal",     { sp = c.purple, undercurl = true })
hl("SpellRare",      { sp = c.purple, undercurl = true })

-- =====================================================
-- Tabs / StatusLine
-- =====================================================
hl("TabLine",        { fg = "#8c8d94", bg = c.bg })
hl("TabLineFill",    { bg = c.bg })
hl("TabLineSel",     { fg = c.fg, bg = c.bg, bold = true })
hl("StatusLine",     { fg = c.fg, bg = c.pink })
hl("StatusLineNC",   { fg = c.fg_dim, bg = c.bg_dark })

-- =====================================================
-- Sintaxe (grupos vim tradicionais)
-- =====================================================
hl("Comment",        { fg = c.comment, italic = true })
hl("Constant",        { fg = c.purple })
hl("String",           { fg = c.purple })
hl("Character",        { fg = c.purple })
hl("Number",            { fg = c.purple })
hl("Boolean",            { fg = c.purple })
hl("Float",                { fg = c.purple })
hl("Identifier",     { fg = c.fg })
hl("Function",         { fg = c.pink })
hl("Statement",       { fg = c.pink })
hl("Conditional",       { fg = c.pink })
hl("Repeat",              { fg = c.pink })
hl("Label",                { fg = c.pink })
hl("Operator",           { fg = c.fg })
hl("Keyword",           { fg = c.pink })
hl("Exception",       { fg = c.pink })
hl("PreProc",         { fg = c.pink })
hl("Include",           { fg = c.pink })
hl("Define",             { fg = c.pink })
hl("Macro",               { fg = c.pink })
hl("PreCondit",       { fg = c.pink })
hl("Type",             { fg = c.fg })
hl("StorageClass",       { fg = c.pink })
hl("Structure",             { fg = c.fg })
hl("Typedef",             { fg = c.fg })
hl("Special",         { fg = c.purple })
hl("SpecialChar",       { fg = c.purple })
hl("Tag",                 { fg = c.fg })
hl("Delimiter",             { fg = c.fg })
hl("SpecialComment",       { fg = c.comment, italic = true })
hl("Debug",                { fg = c.pink })
hl("Underlined",     { fg = c.fg, underline = true })
hl("Ignore",          { fg = c.comment })
hl("Error",             { fg = c.pink })
hl("Todo",              { fg = c.purple, bold = true })

-- =====================================================
-- Diagnósticos (LSP)
-- =====================================================
hl("DiagnosticError",            { fg = c.pink })
hl("DiagnosticWarn",             { fg = c.yellow })
hl("DiagnosticInfo",             { fg = c.purple })
hl("DiagnosticHint",             { fg = c.fg_muted })
hl("DiagnosticOk",               { fg = c.purple })
hl("DiagnosticUnderlineError",   { sp = c.pink, undercurl = true })
hl("DiagnosticUnderlineWarn",    { sp = c.yellow, undercurl = true })
hl("DiagnosticUnderlineInfo",    { sp = c.purple, undercurl = true })
hl("DiagnosticUnderlineHint",    { sp = c.fg_muted, undercurl = true })
hl("DiagnosticVirtualTextError", { fg = c.pink, bg = "#2e1a2e" })
hl("DiagnosticVirtualTextWarn",  { fg = c.yellow, bg = "#2a2a2b" })
hl("DiagnosticVirtualTextInfo",  { fg = c.purple, bg = "#241b3e" })
hl("DiagnosticVirtualTextHint",  { fg = c.fg_muted, bg = c.bg_darker })
hl("LspReferenceText",           { bg = c.bg_lighter })
hl("LspReferenceRead",           { bg = c.bg_lighter })
hl("LspReferenceWrite",          { bg = c.bg_lighter })
hl("LspInlayHint",               { fg = c.comment, bg = c.bg_darker })

-- =====================================================
-- Treesitter
-- =====================================================
hl("@variable",             { fg = c.fg })
hl("@variable.builtin",     { fg = c.fg, italic = true })
hl("@variable.parameter",   { fg = c.fg })
hl("@variable.member",      { fg = c.fg })
hl("@constant",              { fg = c.purple })
hl("@constant.builtin",      { fg = c.purple })
hl("@constant.macro",        { fg = c.purple })
hl("@module",                 { fg = c.fg })
hl("@label",                    { fg = c.pink })
hl("@string",                    { fg = c.purple })
hl("@string.escape",              { fg = c.pink })
hl("@string.special",             { fg = c.purple })
hl("@character",                { fg = c.purple })
hl("@character.special",          { fg = c.pink })
hl("@number",                     { fg = c.purple })
hl("@boolean",                     { fg = c.purple })
hl("@float",                        { fg = c.purple })
hl("@function",                { fg = c.pink })
hl("@function.builtin",        { fg = c.pink })
hl("@function.macro",          { fg = c.pink })
hl("@function.method",         { fg = c.pink })
hl("@constructor",              { fg = c.fg })
hl("@parameter",                { fg = c.fg })
hl("@keyword",                { fg = c.pink })
hl("@keyword.function",        { fg = c.pink })
hl("@keyword.operator",        { fg = c.pink })
hl("@keyword.return",          { fg = c.pink })
hl("@keyword.import",          { fg = c.pink, italic = true })
hl("@conditional",              { fg = c.pink })
hl("@repeat",                     { fg = c.pink })
hl("@exception",                { fg = c.pink })
hl("@operator",                { fg = c.fg })
hl("@punctuation.delimiter",    { fg = c.fg })
hl("@punctuation.bracket",      { fg = c.fg })
hl("@punctuation.special",      { fg = c.pink })
hl("@comment",                { fg = c.comment, italic = true })
hl("@comment.documentation",    { fg = c.comment, italic = true })
hl("@type",                    { fg = c.fg })
hl("@type.builtin",             { fg = c.fg, italic = true })
hl("@type.definition",          { fg = c.fg })
hl("@attribute",                { fg = c.purple })
hl("@property",                  { fg = c.fg })
hl("@tag",                        { fg = c.fg })
hl("@tag.attribute",              { fg = c.purple })
hl("@tag.delimiter",              { fg = c.fg })
hl("@markup.heading",           { fg = c.fg, bold = true })
hl("@markup.strong",              { fg = c.purple, bold = true })
hl("@markup.italic",              { fg = c.pink, italic = true })
hl("@markup.link",                  { fg = c.purple, underline = true })
hl("@markup.raw",                    { fg = c.purple })
hl("@markup.list",                    { fg = c.pink })
hl("@none",                         { fg = c.fg })

-- =====================================================
-- Git / GitSigns
-- =====================================================
hl("GitSignsAdd",           { fg = c.purple })
hl("GitSignsChange",        { fg = c.purple })
hl("GitSignsDelete",        { fg = c.pink })
hl("GitSignsAddNr",         { fg = c.purple })
hl("GitSignsChangeNr",      { fg = c.purple })
hl("GitSignsDeleteNr",      { fg = c.pink })
hl("GitSignsAddLn",         { bg = "#261c43" })
hl("GitSignsChangeLn",      { bg = "#261c43" })
hl("GitSignsDeleteLn",      { bg = "#33192f" })
hl("DiffAdd",                 { bg = "#261c43" })
hl("DiffChange",              { bg = "#1f1b35" })
hl("DiffDelete",              { fg = c.pink, bg = "#33192f" })
hl("DiffText",                { bg = c.selection })
hl("NvimTreeGitDirty",           { fg = c.purple })
hl("NvimTreeGitStaged",          { fg = c.purple })
hl("NvimTreeGitMerge",           { fg = c.yellow })
hl("NvimTreeGitRenamed",         { fg = c.purple })
hl("NvimTreeGitNew",             { fg = c.purple })
hl("NvimTreeGitDeleted",         { fg = c.pink })
hl("NvimTreeGitIgnored",         { fg = c.comment })

-- =====================================================
-- Telescope
-- =====================================================
hl("TelescopeNormal",         { fg = c.fg, bg = c.bg_darker })
hl("TelescopeBorder",         { fg = c.border, bg = c.bg_darker })
hl("TelescopePromptNormal",   { fg = c.fg, bg = c.bg_lighter })
hl("TelescopePromptBorder",   { fg = c.border, bg = c.bg_lighter })
hl("TelescopePromptTitle",    { fg = c.bg, bg = c.pink, bold = true })
hl("TelescopePreviewTitle",   { fg = c.bg, bg = c.purple, bold = true })
hl("TelescopeResultsTitle",   { fg = c.bg, bg = c.fg_muted, bold = true })
hl("TelescopeSelection",      { fg = c.fg, bg = c.bg_lighter })
hl("TelescopeMatching",       { fg = c.pink, bold = true })

-- =====================================================
-- Neo-tree / NvimTree
-- =====================================================
hl("NeoTreeNormal",           { fg = c.fg, bg = c.bg_dark })
hl("NeoTreeNormalNC",         { fg = c.fg, bg = c.bg_dark })
hl("NeoTreeDirectoryIcon",    { fg = c.purple })
hl("NeoTreeDirectoryName",    { fg = c.fg })
hl("NeoTreeRootName",         { fg = c.pink, bold = true })
hl("NeoTreeFileName",         { fg = c.fg })
hl("NeoTreeIndentMarker",     { fg = c.comment })
hl("NeoTreeGitAdded",         { fg = c.purple })
hl("NeoTreeGitModified",      { fg = c.purple })
hl("NeoTreeGitDeleted",       { fg = c.pink })
hl("NvimTreeNormal",          { fg = c.fg, bg = c.bg_dark })
hl("NvimTreeNormalNC",        { fg = c.fg, bg = c.bg_dark })
hl("NvimTreeWinSeparator",    { fg = c.comment, bg = c.bg_dark })
hl("NvimTreeFolderIcon",      { fg = c.purple })
hl("NvimTreeFolderName",      { fg = c.fg })
hl("NvimTreeOpenedFolderName",{ fg = c.purple, bold = true })
hl("NvimTreeEmptyFolderName", { fg = c.fg_muted })
hl("NvimTreeIndentMarker",    { fg = c.comment })
hl("NvimTreeRootFolder",      { fg = c.pink, bold = true })
hl("NvimTreeSymlink",         { fg = c.purple, italic = true })
hl("NvimTreeSpecialFile",     { fg = c.pink, underline = true })
hl("NvimTreeExecFile",        { fg = c.purple, bold = true })
hl("NvimTreeImageFile",       { fg = c.fg })
hl("NvimTreeMarkdownFile",    { fg = c.fg })
hl("NvimTreeOpenedFile",      { fg = c.fg, bg = c.bg_lighter })
hl("NvimTreeCursorLine",      { bg = c.bg_lighter })
hl("NvimTreeStatuslineNC",    { fg = c.bg_dark, bg = c.bg_dark })

-- =====================================================
-- WhichKey / Cmp / Notify
-- =====================================================
hl("WhichKey",             { fg = c.pink })
hl("WhichKeyGroup",        { fg = c.purple })
hl("WhichKeyDesc",         { fg = c.fg })
hl("WhichKeySeparator",    { fg = c.comment })
hl("WhichKeyFloat",        { bg = c.bg_darker })

hl("CmpItemAbbr",             { fg = c.fg })
hl("CmpItemAbbrMatch",        { fg = c.pink, bold = true })
hl("CmpItemAbbrDeprecated",   { fg = c.comment, strikethrough = true })
hl("CmpItemKind",             { fg = c.purple })
hl("CmpItemMenu",             { fg = c.comment })

hl("NotifyERRORBorder", { fg = c.pink })
hl("NotifyWARNBorder",  { fg = c.yellow })
hl("NotifyINFOBorder",  { fg = c.purple })
hl("NotifyERRORTitle",  { fg = c.pink })
hl("NotifyWARNTitle",   { fg = c.yellow })
hl("NotifyINFOTitle",   { fg = c.purple })

-- =====================================================
-- Bufferline
-- =====================================================
hl("BufferLineIndicatorSelected", { fg = c.pink })
hl("BufferLineFill",              { bg = c.bg_dark })
