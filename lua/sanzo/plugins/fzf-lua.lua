-- ----------------------------------------------------------------------------
-- Sanzo: fzf-lua
-- ----------------------------------------------------------------------------

return function(p)
    local h = {}
    local function set(list, o) for _, g in ipairs(list) do h[g] = o end end

    -- window chrome -----------------------------------------------------------
    -- fzf-lua links most of these to Normal/CursorLine by default, but
    -- sanzo's CursorLine has no background (invisible `bg+` selection), so
    -- the current entry uses `sel` instead, as in PmenuSel.
    set({
        "FzfLuaNormal",
        "FzfLuaHelpNormal",
        "FzfLuaPreviewNormal"
    }, { fg = p.fg, bg = "NONE" })

    set({
        "FzfLuaBorder",
        "FzfLuaHelpBorder",
        "FzfLuaPreviewBorder",
        "FzfLuaScrollBorderEmpty",
        "FzfLuaScrollBorderFull"
    }, { fg = p.punc_grey, bg = "NONE" })

    h.FzfLuaBackdrop     = { bg = p.bg }
    h.FzfLuaTitle        = { fg = p.role_fn, bg = "NONE", bold = true }
    h.FzfLuaTitleFlags   = { fg = p.role_keyword, bg = "NONE", bold = true }
    h.FzfLuaPreviewTitle = { fg = p.role_keyword, bg = "NONE" }

    h.FzfLuaCursor       = { fg = p.bg, bg = p.fg }
    h.FzfLuaCursorLine   = { fg = p.role_fn, bg = p.sel, bold = true }
    h.FzfLuaCursorLineNr = { fg = p.fg, bg = p.sel }
    h.FzfLuaSearch       = { fg = p.bg, bg = p.role_fn } -- mirrors IncSearch

    h.FzfLuaScrollFloatEmpty = { bg = "NONE" } -- PmenuSbar
    h.FzfLuaScrollFloatFull  = { bg = p.grey } -- PmenuThumb

    -- entries -----------------------------------------------------------------
    h.FzfLuaDirIcon  = { fg = p.role_fn } -- Directory
    h.FzfLuaDirPart  = { fg = p.comment_grey } -- Comment
    h.FzfLuaFilePart = { fg = p.fg }

    -- groups fzf-lua colours with hardcoded ANSI names by default -------------
    h.FzfLuaHeaderBind = { fg = p.role_fn }
    h.FzfLuaHeaderText = { fg = p.role_keyword }
    h.FzfLuaLivePrompt = { fg = p.role_fn }
    h.FzfLuaLiveSym    = { fg = p.role_fn }
    h.FzfLuaPathLineNr = { fg = p.role_string }
    h.FzfLuaPathColNr  = { fg = p.role_def }

    -- buffers / tabs / commands -----------------------------------------------
    h.FzfLuaBufId      = { fg = p.grey, bg = "NONE" } -- TabLine
    h.FzfLuaBufName    = { fg = p.role_fn } -- Directory
    h.FzfLuaBufLineNr  = { fg = p.grey_ui, bg = "NONE" } -- LineNr
    h.FzfLuaBufNr      = { fg = p.role_def }
    h.FzfLuaBufFlagCur = { fg = p.role_const }
    h.FzfLuaBufFlagAlt = { fg = p.role_def }
    h.FzfLuaTabTitle   = { fg = p.role_keyword, bold = true }
    h.FzfLuaTabMarker  = { fg = p.role_fn, bold = true }
    h.FzfLuaCmdEx      = { fg = p.role_keyword } -- Statement
    h.FzfLuaCmdBuf     = { fg = p.role_string } -- Added
    h.FzfLuaCmdGlobal  = { fg = p.role_fn } -- Directory

    -- fzf terminal ------------------------------------------------------------
    -- Source of the generated `fzf --color` when `fzf_colors = true`, so
    -- keep explicit backgrounds here instead of "NONE".
    h.FzfLuaFzfNormal     = { fg = p.fg, bg = p.bg }
    h.FzfLuaFzfBorder     = { fg = p.punc_grey, bg = p.bg }
    h.FzfLuaFzfCursorLine = { fg = p.role_fn, bg = p.sel, bold = true }
    h.FzfLuaFzfMatch      = { fg = p.role_fn, bold = true }
    h.FzfLuaFzfPrompt     = { fg = p.role_fn }
    h.FzfLuaFzfPointer    = { fg = p.role_fn, bold = true }
    h.FzfLuaFzfMarker     = { fg = p.role_string }
    h.FzfLuaFzfSpinner    = { fg = p.role_fn }
    h.FzfLuaFzfInfo       = { fg = p.comment_grey }
    h.FzfLuaFzfHeader     = { fg = p.role_keyword }
    h.FzfLuaFzfScrollbar  = { fg = p.punc_grey }
    h.FzfLuaFzfSeparator  = { fg = p.punc_grey }
    h.FzfLuaFzfGutter     = { fg = p.fg, bg = p.bg }
    h.FzfLuaFzfQuery      = { fg = p.fg, bg = p.bg }

    -- legacy fzf.vim groups fzf-lua still seeds with bright pink/green --------
    h.fzf1 = { fg = p.role_const, bg = p.sel }
    h.fzf2 = { fg = p.role_string, bg = p.sel }
    h.fzf3 = { fg = p.fg, bg = p.sel }

    return h
end
