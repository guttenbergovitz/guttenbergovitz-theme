" Guttenbergovitz Color Scheme for Vim 8+
" Maintainer: Guttenbergovitz Theme
" License: MIT
" Version: 1.0.0

" Check for Vim version compatibility
if v:version < 800
    echohl ErrorMsg
    echomsg "guttenbergovitz.vim: This colorscheme requires Vim 8 or higher"
    echohl None
    finish
endif

" Check for termguicolors support
if !has('termguicolors') && !has('gui_running')
    echohl ErrorMsg
    echomsg "guttenbergovitz.vim: This colorscheme requires termguicolors or GUI support"
    echohl None
    finish
endif

" Reset colors
highlight clear
if exists('syntax_on')
    syntax reset
endif

" Determine variant: explicit g:guttenbergovitz_variant wins over 'background'
if exists('g:guttenbergovitz_variant') && index(['light', 'royal', 'como', 'como-monochrome', 'monochrome', 'light-monochrome', 'royal-monochrome'], g:guttenbergovitz_variant) >= 0
    let s:variant = g:guttenbergovitz_variant
elseif &background ==# 'light'
    let s:variant = 'light'
else
    let s:variant = 'dark'
endif

" Set colorscheme name
if s:variant ==# 'dark'
    let g:colors_name = 'guttenbergovitz'
else
    let g:colors_name = 'guttenbergovitz-' . s:variant
endif

" Enable true color support
if has('termguicolors')
    set termguicolors
endif

" Color palette
if s:variant ==# 'light'
    " >>> variant: light
        let s:colors = {
            \ 'bg': '#f5f3f0',
            \ 'bg_dark': '#eae8e5',
            \ 'bg_light': '#ffffff',
            \ 'fg': '#5a4a3a',
            \ 'fg_dark': '#7a6a5a',
            \ 'fg_light': '#3a2a1a',
            \ 'red': '#8b4c4a',
            \ 'green': '#6b8860',
            \ 'yellow': '#9c7d3e',
            \ 'blue': '#5e7ea5',
            \ 'orange': '#b8784c',
            \ 'purple': '#956d7e',
            \ 'cyan': '#6b958f',
            \ 'selection': '#e8e6e3',
            \ 'comment': '#a19f9e',
            \ 'cursor': '#5a4a3a',
            \ 'border': '#d8d6d3',
            \ 'error': '#cc6666',
            \ 'warn': '#de935f',
            \ 'info': '#5e7ea5',
            \ 'hint': '#6b958f',
            \ 'ok': '#6b8860',
            \ 'diff_add': '#e8f0e8',
            \ 'diff_delete': '#f0e8e8',
            \ 'diff_change': '#f0f0e8',
            \ 'diff_text': '#e8e8d8',
            \ 'git_add': '#6b8860',
            \ 'git_change': '#9c7d3e',
            \ 'git_delete': '#8b4c4a',
            \ 't_black': '#3a2a1a',
            \ 't_red': '#8b4c4a',
            \ 't_green': '#6b8860',
            \ 't_yellow': '#9c7d3e',
            \ 't_blue': '#5e7ea5',
            \ 't_magenta': '#956d7e',
            \ 't_cyan': '#6b958f',
            \ 't_white': '#7a6a5a',
            \ 't_bright_black': '#5a4a3a',
            \ 't_bright_red': '#cc6666',
            \ 't_bright_green': '#8ba168',
            \ 't_bright_yellow': '#d6b986',
            \ 't_bright_blue': '#81a2be',
            \ 't_bright_magenta': '#b294bb',
            \ 't_bright_cyan': '#8abeb7',
            \ 't_bright_white': '#f5f3f0',
            \ 'none': 'NONE'
        \ }
    " <<< variant: light
elseif s:variant ==# 'royal'
    " >>> variant: royal
        let s:colors = {
            \ 'bg': '#32243f',
            \ 'bg_dark': '#281c34',
            \ 'bg_light': '#3b2b4a',
            \ 'fg': '#e2d2bc',
            \ 'fg_dark': '#b4a2ad',
            \ 'fg_light': '#f0e0c8',
            \ 'red': '#c47f8a',
            \ 'green': '#9cb583',
            \ 'yellow': '#dcbe8c',
            \ 'blue': '#9aa2d0',
            \ 'orange': '#d29a72',
            \ 'purple': '#c79bcd',
            \ 'cyan': '#93b8b0',
            \ 'selection': '#473656',
            \ 'comment': '#6f6178',
            \ 'cursor': '#e2d2bc',
            \ 'border': '#473656',
            \ 'error': '#d87b87',
            \ 'warn': '#e3a874',
            \ 'info': '#8fa8d8',
            \ 'hint': '#9cc8c0',
            \ 'ok': '#b9c98b',
            \ 'diff_add': '#2f3d37',
            \ 'diff_delete': '#482c3c',
            \ 'diff_change': '#443a2e',
            \ 'diff_text': '#54462f',
            \ 'git_add': '#9cb583',
            \ 'git_change': '#dcbe8c',
            \ 'git_delete': '#c47f8a',
            \ 't_black': '#281c34',
            \ 't_red': '#c47f8a',
            \ 't_green': '#9cb583',
            \ 't_yellow': '#dcbe8c',
            \ 't_blue': '#9aa2d0',
            \ 't_magenta': '#c79bcd',
            \ 't_cyan': '#93b8b0',
            \ 't_white': '#e2d2bc',
            \ 't_bright_black': '#b4a2ad',
            \ 't_bright_red': '#c47f8a',
            \ 't_bright_green': '#9cb583',
            \ 't_bright_yellow': '#dcbe8c',
            \ 't_bright_blue': '#9aa2d0',
            \ 't_bright_magenta': '#c79bcd',
            \ 't_bright_cyan': '#93b8b0',
            \ 't_bright_white': '#f0e0c8',
            \ 'none': 'NONE'
        \ }
    " <<< variant: royal
elseif s:variant ==# 'como'
    " >>> variant: como
        let s:colors = {
            \ 'bg': '#0e2e34',
            \ 'bg_dark': '#092226',
            \ 'bg_light': '#163c42',
            \ 'fg': '#d6c4a4',
            \ 'fg_dark': '#a9aca0',
            \ 'fg_light': '#e6d6b4',
            \ 'red': '#c27268',
            \ 'green': '#93ad7e',
            \ 'yellow': '#d4b575',
            \ 'blue': '#7fa3c4',
            \ 'orange': '#d39362',
            \ 'purple': '#b58cb3',
            \ 'cyan': '#82b7b0',
            \ 'selection': '#1b444b',
            \ 'comment': '#596c6f',
            \ 'cursor': '#d6c4a4',
            \ 'border': '#1b444b',
            \ 'error': '#d47a72',
            \ 'warn': '#d9a56f',
            \ 'info': '#86a8c8',
            \ 'hint': '#91c2bb',
            \ 'ok': '#a8bd7e',
            \ 'diff_add': '#263d36',
            \ 'diff_delete': '#402f31',
            \ 'diff_change': '#3e3a2b',
            \ 'diff_text': '#4e4930',
            \ 'git_add': '#93ad7e',
            \ 'git_change': '#d4b575',
            \ 'git_delete': '#c27268',
            \ 't_black': '#092226',
            \ 't_red': '#c27268',
            \ 't_green': '#93ad7e',
            \ 't_yellow': '#d4b575',
            \ 't_blue': '#d39362',
            \ 't_magenta': '#c27268',
            \ 't_cyan': '#93ad7e',
            \ 't_white': '#d6c4a4',
            \ 't_bright_black': '#7c8c8b',
            \ 't_bright_red': '#c27268',
            \ 't_bright_green': '#93ad7e',
            \ 't_bright_yellow': '#d4b575',
            \ 't_bright_blue': '#d39362',
            \ 't_bright_magenta': '#c27268',
            \ 't_bright_cyan': '#93ad7e',
            \ 't_bright_white': '#d6c4a4',
            \ 'none': 'NONE',
        \ }
    " <<< variant: como
elseif s:variant ==# 'monochrome'
    " >>> variant: monochrome
        let s:colors = {
            \ 'bg': '#232326',
            \ 'bg_dark': '#1d1d20',
            \ 'bg_light': '#2a2a2d',
            \ 'fg': '#c3c3d0',
            \ 'fg_dark': '#9d9da8',
            \ 'fg_light': '#d2d2e3',
            \ 'red': '#7e7e93',
            \ 'green': '#9d9cae',
            \ 'yellow': '#b5b5ca',
            \ 'blue': '#8a8aa0',
            \ 'orange': '#a8a8c0',
            \ 'purple': '#908fa9',
            \ 'cyan': '#a3a2b6',
            \ 'selection': '#3a3a3f',
            \ 'comment': '#606067',
            \ 'cursor': '#c3c3d0',
            \ 'border': '#3a3a3f',
            \ 'error': '#8685a7',
            \ 'warn': '#a5a4c3',
            \ 'info': '#9999b1',
            \ 'hint': '#bbbbd1',
            \ 'ok': '#b1b1cd',
            \ 'diff_add': '#37363f',
            \ 'diff_delete': '#313137',
            \ 'diff_change': '#3a3a41',
            \ 'diff_text': '#494952',
            \ 'git_add': '#9d9cae',
            \ 'git_change': '#b5b5ca',
            \ 'git_delete': '#7e7e93',
            \ 't_black': '#1d1d20',
            \ 't_red': '#7e7e93',
            \ 't_green': '#9d9cae',
            \ 't_yellow': '#b5b5ca',
            \ 't_blue': '#aaaac2',
            \ 't_magenta': '#908fa9',
            \ 't_cyan': '#a3a2b6',
            \ 't_white': '#c3c3d0',
            \ 't_bright_black': '#6e6e76',
            \ 't_bright_red': '#8d8ca5',
            \ 't_bright_green': '#adadc2',
            \ 't_bright_yellow': '#cccce0',
            \ 't_bright_blue': '#bbbbd3',
            \ 't_bright_magenta': '#9c9bb7',
            \ 't_bright_cyan': '#afafc4',
            \ 't_bright_white': '#d2d2e3',
            \ 'none': 'NONE'
        \ }
    " <<< variant: monochrome
elseif s:variant ==# 'light-monochrome'
    " >>> variant: light-monochrome
        let s:colors = {
            \ 'bg': '#f5f3f0',
            \ 'bg_dark': '#eae8e5',
            \ 'bg_light': '#ffffff',
            \ 'fg': '#534c41',
            \ 'fg_dark': '#746e63',
            \ 'fg_light': '#342d21',
            \ 'red': '#6b5f4c',
            \ 'green': '#877c6b',
            \ 'yellow': '#8f816d',
            \ 'blue': '#7d6f5b',
            \ 'orange': '#958772',
            \ 'purple': '#837560',
            \ 'cyan': '#968a7a',
            \ 'selection': '#e9e6e2',
            \ 'comment': '#a29e98',
            \ 'cursor': '#534c41',
            \ 'border': '#d9d6d2',
            \ 'error': '#7f6b4d',
            \ 'warn': '#b7a588',
            \ 'info': '#867863',
            \ 'hint': '#968a78',
            \ 'ok': '#897b65',
            \ 'diff_add': '#f0ede8',
            \ 'diff_delete': '#edeae4',
            \ 'diff_change': '#f2efea',
            \ 'diff_text': '#ebe6e0',
            \ 'git_add': '#877c6b',
            \ 'git_change': '#8f816d',
            \ 'git_delete': '#6b5f4c',
            \ 't_black': '#342d21',
            \ 't_red': '#6b5f4c',
            \ 't_green': '#877c6b',
            \ 't_yellow': '#8f816d',
            \ 't_blue': '#7d6f5b',
            \ 't_magenta': '#837560',
            \ 't_cyan': '#968a7a',
            \ 't_white': '#746e63',
            \ 't_bright_black': '#534c41',
            \ 't_bright_red': '#98866b',
            \ 't_bright_green': '#9d907d',
            \ 't_bright_yellow': '#bcab92',
            \ 't_bright_blue': '#9c8d76',
            \ 't_bright_magenta': '#94846b',
            \ 't_bright_cyan': '#a99d8a',
            \ 't_bright_white': '#f5f3f0',
            \ 'none': 'NONE'
        \ }
    " <<< variant: light-monochrome
elseif s:variant ==# 'royal-monochrome'
    " >>> variant: royal-monochrome
        let s:colors = {
            \ 'bg': '#32243f',
            \ 'bg_dark': '#281c34',
            \ 'bg_light': '#3b2b4a',
            \ 'fg': '#d7d1de',
            \ 'fg_dark': '#aaa5b0',
            \ 'fg_light': '#e5deed',
            \ 'red': '#9b90a6',
            \ 'green': '#b3aabc',
            \ 'yellow': '#c6bcd1',
            \ 'blue': '#aa9fb7',
            \ 'orange': '#b1a5bd',
            \ 'purple': '#bbaec9',
            \ 'cyan': '#bcb3c7',
            \ 'selection': '#403d43',
            \ 'comment': '#6b676f',
            \ 'cursor': '#d7d1de',
            \ 'border': '#403d43',
            \ 'error': '#a494b4',
            \ 'warn': '#bfb0ce',
            \ 'info': '#ada2b9',
            \ 'hint': '#c3b9cd',
            \ 'ok': '#c8bbd6',
            \ 'diff_add': '#3c3742',
            \ 'diff_delete': '#39343e',
            \ 'diff_change': '#3e3943',
            \ 'diff_text': '#4b4552',
            \ 'git_add': '#b3aabc',
            \ 'git_change': '#c6bcd1',
            \ 'git_delete': '#9b90a6',
            \ 't_black': '#281c34',
            \ 't_red': '#9b90a6',
            \ 't_green': '#b3aabc',
            \ 't_yellow': '#c6bcd1',
            \ 't_blue': '#b1a5bd',
            \ 't_magenta': '#bbaec9',
            \ 't_cyan': '#bcb3c7',
            \ 't_white': '#d7d1de',
            \ 't_bright_black': '#97939c',
            \ 't_bright_red': '#ab9fb8',
            \ 't_bright_green': '#c3b9ce',
            \ 't_bright_yellow': '#ddd3e7',
            \ 't_bright_blue': '#cdc2da',
            \ 't_bright_magenta': '#b8abc6',
            \ 't_bright_cyan': '#c9bfd5',
            \ 't_bright_white': '#e5deed',
            \ 'none': 'NONE'
        \ }
    " <<< variant: royal-monochrome
elseif s:variant ==# 'como-monochrome'
    " >>> variant: como-monochrome
        let s:colors = {
            \ 'bg': '#0e2e34',
            \ 'bg_dark': '#092226',
            \ 'bg_light': '#163c42',
            \ 'fg': '#c9d6d8',
            \ 'fg_dark': '#9fa8aa',
            \ 'fg_light': '#d3e3e7',
            \ 'red': '#83979c',
            \ 'green': '#a0b0b4',
            \ 'yellow': '#aec3c8',
            \ 'blue': '#90a7ac',
            \ 'orange': '#96aeb2',
            \ 'purple': '#9cb8bd',
            \ 'cyan': '#a6babe',
            \ 'selection': '#3b3f40',
            \ 'comment': '#63696b',
            \ 'cursor': '#c9d6d8',
            \ 'border': '#3b3f40',
            \ 'error': '#80a0a6',
            \ 'warn': '#9cbbc2',
            \ 'info': '#94aaaf',
            \ 'hint': '#adc0c4',
            \ 'ok': '#a8c5cb',
            \ 'diff_add': '#323b3c',
            \ 'diff_delete': '#303839',
            \ 'diff_change': '#353c3e',
            \ 'diff_text': '#3f494b',
            \ 'git_add': '#a0b0b4',
            \ 'git_change': '#aec3c8',
            \ 'git_delete': '#83979c',
            \ 't_black': '#092226',
            \ 't_red': '#83979c',
            \ 't_green': '#a0b0b4',
            \ 't_yellow': '#aec3c8',
            \ 't_blue': '#96aeb2',
            \ 't_magenta': '#9cb8bd',
            \ 't_cyan': '#a6babe',
            \ 't_white': '#c9d6d8',
            \ 't_bright_black': '#8f9698',
            \ 't_bright_red': '#90a8ad',
            \ 't_bright_green': '#acc0c5',
            \ 't_bright_yellow': '#c4dbdf',
            \ 't_bright_blue': '#b1cad0',
            \ 't_bright_magenta': '#99b5ba',
            \ 't_bright_cyan': '#b0c7cb',
            \ 't_bright_white': '#d3e3e7',
            \ 'none': 'NONE',
        \ }
    " <<< variant: como-monochrome
else
    " >>> variant: dark
        let s:colors = {
            \ 'bg': '#232326',
            \ 'bg_dark': '#1d1d20',
            \ 'bg_light': '#2a2a2d',
            \ 'fg': '#d4be98',
            \ 'fg_dark': '#a69a88',
            \ 'fg_light': '#e0d2a6',
            \ 'red': '#a96b69',
            \ 'green': '#89a87d',
            \ 'yellow': '#d6b986',
            \ 'blue': '#7a9ec2',
            \ 'orange': '#d79969',
            \ 'purple': '#b194a3',
            \ 'cyan': '#89b4ac',
            \ 'selection': '#3a3a3d',
            \ 'comment': '#5e5e62',
            \ 'cursor': '#d4be98',
            \ 'border': '#3a3a3d',
            \ 'error': '#cc6666',
            \ 'warn': '#de935f',
            \ 'info': '#81a2be',
            \ 'hint': '#8abeb7',
            \ 'ok': '#b5bd68',
            \ 'diff_add': '#2d3c2d',
            \ 'diff_delete': '#3c2d2d',
            \ 'diff_change': '#3c3c2d',
            \ 'diff_text': '#4c4c2d',
            \ 'git_add': '#89a87d',
            \ 'git_change': '#d6b986',
            \ 'git_delete': '#a96b69',
            \ 't_black': '#1d1d20',
            \ 't_red': '#a96b69',
            \ 't_green': '#89a87d',
            \ 't_yellow': '#d6b986',
            \ 't_blue': '#7a9ec2',
            \ 't_magenta': '#b194a3',
            \ 't_cyan': '#89b4ac',
            \ 't_white': '#d4be98',
            \ 't_bright_black': '#a69a88',
            \ 't_bright_red': '#a96b69',
            \ 't_bright_green': '#89a87d',
            \ 't_bright_yellow': '#d6b986',
            \ 't_bright_blue': '#7a9ec2',
            \ 't_bright_magenta': '#b194a3',
            \ 't_bright_cyan': '#89b4ac',
            \ 't_bright_white': '#e0d2a6',
            \ 'none': 'NONE'
        \ }
    " <<< variant: dark
endif

" Helper function to set highlight groups
function! s:hi(group, fg, bg, attr, sp)
    let l:cmd = 'highlight ' . a:group
    if a:fg != ''
        let l:cmd .= ' guifg=' . a:fg
    endif
    if a:bg != ''
        let l:cmd .= ' guibg=' . a:bg
    endif
    if a:attr != ''
        let l:cmd .= ' gui=' . a:attr
    endif
    if a:sp != ''
        let l:cmd .= ' guisp=' . a:sp
    endif
    execute l:cmd
endfunction

" Core highlight groups
call s:hi('Normal', s:colors.fg, s:colors.bg, '', '')
call s:hi('NormalFloat', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('LineNr', s:colors.fg_dark, '', '', '')
call s:hi('CursorLine', '', s:colors.selection, '', '')
call s:hi('CursorLineNr', s:colors.fg, '', '', '')
call s:hi('Visual', '', s:colors.selection, '', '')
call s:hi('IncSearch', s:colors.bg, s:colors.orange, '', '')
call s:hi('Search', s:colors.bg, s:colors.yellow, '', '')

" Syntax highlighting
call s:hi('Comment', s:colors.comment, '', 'italic', '')
call s:hi('Constant', s:colors.yellow, '', '', '')
call s:hi('String', s:colors.green, '', '', '')
call s:hi('Character', s:colors.green, '', '', '')
call s:hi('Number', s:colors.yellow, '', '', '')
call s:hi('Boolean', s:colors.purple, '', '', '')
call s:hi('Float', s:colors.yellow, '', '', '')
call s:hi('Identifier', s:colors.fg, '', '', '')
call s:hi('Function', s:colors.orange, '', '', '')
call s:hi('Statement', s:colors.red, '', '', '')
call s:hi('Conditional', s:colors.red, '', '', '')
call s:hi('Repeat', s:colors.red, '', '', '')
call s:hi('Label', s:colors.red, '', '', '')
call s:hi('Operator', s:colors.red, '', '', '')
call s:hi('Keyword', s:colors.red, '', '', '')
call s:hi('Exception', s:colors.red, '', '', '')
call s:hi('PreProc', s:colors.purple, '', '', '')
call s:hi('Include', s:colors.red, '', '', '')
call s:hi('Define', s:colors.purple, '', '', '')
call s:hi('Macro', s:colors.cyan, '', '', '')
call s:hi('PreCondit', s:colors.purple, '', '', '')
call s:hi('Type', s:colors.yellow, '', '', '')
call s:hi('StorageClass', s:colors.red, '', '', '')
call s:hi('Structure', s:colors.yellow, '', '', '')
call s:hi('Typedef', s:colors.yellow, '', '', '')
call s:hi('Special', s:colors.orange, '', '', '')
call s:hi('SpecialChar', s:colors.orange, '', '', '')
call s:hi('Tag', s:colors.red, '', '', '')
call s:hi('Delimiter', s:colors.fg_dark, '', '', '')
call s:hi('SpecialComment', s:colors.comment, '', 'italic', '')
call s:hi('Debug', s:colors.red, '', '', '')

" Interface elements
call s:hi('StatusLine', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('StatusLineNC', s:colors.fg_dark, s:colors.bg_dark, '', '')
call s:hi('VertSplit', s:colors.selection, '', '', '')
call s:hi('TabLine', s:colors.fg_dark, s:colors.bg_dark, '', '')
call s:hi('TabLineFill', '', s:colors.bg_dark, '', '')
call s:hi('TabLineSel', s:colors.fg, s:colors.bg, '', '')

" Folding
call s:hi('Folded', s:colors.fg_dark, s:colors.bg_light, '', '')
call s:hi('FoldColumn', s:colors.fg_dark, s:colors.bg, '', '')

" Cursor
call s:hi('Cursor', s:colors.bg, s:colors.cursor, '', '')
call s:hi('CursorIM', s:colors.bg, s:colors.cursor, '', '')

" Popup menus
call s:hi('Pmenu', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('PmenuSel', s:colors.fg, s:colors.selection, '', '')
call s:hi('PmenuSbar', '', s:colors.bg_light, '', '')
call s:hi('PmenuThumb', '', s:colors.fg_dark, '', '')

" Diff
call s:hi('DiffAdd', s:colors.git_add, s:colors.diff_add, '', '')
call s:hi('DiffChange', s:colors.blue, s:colors.diff_change, '', '')
call s:hi('DiffDelete', s:colors.git_delete, s:colors.diff_delete, '', '')
call s:hi('DiffText', s:colors.blue, s:colors.diff_text, '', '')

" Spell checking
call s:hi('SpellBad', '', '', 'undercurl', s:colors.error)
call s:hi('SpellCap', '', '', 'undercurl', s:colors.warn)
call s:hi('SpellLocal', '', '', 'undercurl', s:colors.info)
call s:hi('SpellRare', '', '', 'undercurl', s:colors.hint)

" Error messages
call s:hi('ErrorMsg', s:colors.error, '', '', '')
call s:hi('WarningMsg', s:colors.warn, '', '', '')
call s:hi('ModeMsg', s:colors.fg, '', '', '')
call s:hi('MoreMsg', s:colors.green, '', '', '')
call s:hi('Question', s:colors.green, '', '', '')

" Matching
call s:hi('MatchParen', s:colors.orange, '', 'bold', '')

" Whitespace
call s:hi('Whitespace', s:colors.bg_light, '', '', '')
call s:hi('NonText', s:colors.bg_light, '', '', '')
call s:hi('SpecialKey', s:colors.bg_light, '', '', '')

" Concealed
call s:hi('Conceal', s:colors.fg_dark, '', '', '')

" Color column
call s:hi('ColorColumn', '', s:colors.bg_light, '', '')

" Sign column
call s:hi('SignColumn', s:colors.fg_dark, s:colors.bg, '', '')

" Directory
call s:hi('Directory', s:colors.yellow, '', '', '')

" Title
call s:hi('Title', s:colors.orange, '', 'bold', '')

" Substitute
call s:hi('Substitute', s:colors.bg, s:colors.orange, '', '')

" Wild menu
call s:hi('WildMenu', s:colors.fg, s:colors.selection, '', '')

" QuickFix
call s:hi('QuickFixLine', '', s:colors.selection, '', '')

" Messages
call s:hi('MsgArea', s:colors.fg, s:colors.bg, '', '')
call s:hi('MsgSeparator', s:colors.border, s:colors.bg, '', '')

" Floating windows
call s:hi('FloatBorder', s:colors.border, s:colors.bg_dark, '', '')
call s:hi('FloatTitle', s:colors.orange, s:colors.bg_dark, 'bold', '')

" Plugin Support: vim-airline
call s:hi('airline_a', s:colors.bg, s:colors.orange, 'bold', '')
call s:hi('airline_b', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('airline_c', s:colors.fg_dark, s:colors.bg, '', '')
call s:hi('airline_x', s:colors.fg_dark, s:colors.bg, '', '')
call s:hi('airline_y', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('airline_z', s:colors.bg, s:colors.green, 'bold', '')
call s:hi('airline_error', s:colors.red, '', '', '')
call s:hi('airline_warning', s:colors.yellow, '', '', '')

" Plugin Support: vim-gitgutter
call s:hi('GitGutterAdd', s:colors.green, '', '', '')
call s:hi('GitGutterChange', s:colors.yellow, '', '', '')
call s:hi('GitGutterDelete', s:colors.red, '', '', '')
call s:hi('GitGutterChangeDelete', s:colors.red, '', '', '')

" Plugin Support: vim-signify
call s:hi('SignifySignAdd', s:colors.green, '', '', '')
call s:hi('SignifySignChange', s:colors.yellow, '', '', '')
call s:hi('SignifySignDelete', s:colors.red, '', '', '')
call s:hi('SignifySignChangeDelete', s:colors.red, '', '', '')

" Plugin Support: NERDTree
call s:hi('NERDTreeDir', s:colors.fg, '', '', '')
call s:hi('NERDTreeDirSlash', s:colors.fg_dark, '', '', '')
call s:hi('NERDTreeOpenable', s:colors.yellow, '', '', '')
call s:hi('NERDTreeClosable', s:colors.yellow, '', '', '')
call s:hi('NERDTreeFile', s:colors.fg, '', '', '')
call s:hi('NERDTreeExecFile', s:colors.green, '', '', '')
call s:hi('NERDTreeUp', s:colors.fg_dark, '', '', '')
call s:hi('NERDTreeCWD', s:colors.orange, '', 'bold', '')
call s:hi('NERDTreeHelp', s:colors.fg_dark, '', '', '')
call s:hi('NERDTreeToggleOn', s:colors.green, '', '', '')
call s:hi('NERDTreeToggleOff', s:colors.red, '', '', '')

" Plugin Support: fzf
call s:hi('fzf1', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('fzf2', s:colors.fg, s:colors.bg_dark, '', '')
call s:hi('fzf3', s:colors.fg, s:colors.bg_dark, '', '')

" Plugin Support: CtrlP
call s:hi('CtrlPMatch', s:colors.orange, '', 'bold', '')
call s:hi('CtrlPLinePre', s:colors.fg_dark, '', '', '')
call s:hi('CtrlPPrtBase', s:colors.fg_dark, '', '', '')
call s:hi('CtrlPPrtText', s:colors.fg, '', '', '')
call s:hi('CtrlPPrtCursor', s:colors.fg, '', 'reverse', '')

" Plugin Support: vim-indent-guides
call s:hi('IndentGuidesOdd', '', s:colors.bg_light, '', '')
call s:hi('IndentGuidesEven', '', s:colors.bg_dark, '', '')

" Plugin Support: vim-startify
call s:hi('StartifyBracket', s:colors.fg_dark, '', '', '')
call s:hi('StartifyFile', s:colors.fg, '', '', '')
call s:hi('StartifyFooter', s:colors.fg_dark, '', '', '')
call s:hi('StartifyHeader', s:colors.orange, '', 'bold', '')
call s:hi('StartifyNumber', s:colors.yellow, '', '', '')
call s:hi('StartifyPath', s:colors.blue, '', '', '')
call s:hi('StartifySection', s:colors.green, '', 'bold', '')
call s:hi('StartifySelect', s:colors.fg, '', '', '')
call s:hi('StartifySlash', s:colors.fg_dark, '', '', '')
call s:hi('StartifySpecial', s:colors.orange, '', '', '')

" Plugin Support: vim-fugitive
call s:hi('fugitiveBlame', s:colors.fg_dark, '', '', '')
call s:hi('fugitiveHash', s:colors.purple, '', '', '')

" Plugin Support: vim-which-key
call s:hi('WhichKey', s:colors.orange, '', 'bold', '')
call s:hi('WhichKeyGroup', s:colors.blue, '', '', '')
call s:hi('WhichKeyDesc', s:colors.fg, '', '', '')
call s:hi('WhichKeySeperator', s:colors.fg_dark, '', '', '')
call s:hi('WhichKeyFloat', '', s:colors.bg_dark, '', '')
call s:hi('WhichKeyBorder', s:colors.border, s:colors.bg_dark, '', '')
call s:hi('WhichKeyValue', s:colors.green, '', '', '')

" Language-specific highlights
" HTML
call s:hi('htmlTag', s:colors.red, '', '', '')
call s:hi('htmlEndTag', s:colors.red, '', '', '')
call s:hi('htmlTagName', s:colors.red, '', '', '')
call s:hi('htmlArg', s:colors.yellow, '', '', '')
call s:hi('htmlSpecialChar', s:colors.orange, '', '', '')

" CSS
call s:hi('cssBraces', s:colors.fg, '', '', '')
call s:hi('cssClassName', s:colors.yellow, '', '', '')
call s:hi('cssClassNameDot', s:colors.yellow, '', '', '')
call s:hi('cssDefinition', s:colors.fg, '', '', '')
call s:hi('cssMediaType', s:colors.purple, '', '', '')
call s:hi('cssProp', s:colors.blue, '', '', '')
call s:hi('cssPseudoClassId', s:colors.orange, '', '', '')
call s:hi('cssTagName', s:colors.red, '', '', '')

" JavaScript
call s:hi('javaScriptBraces', s:colors.fg, '', '', '')
call s:hi('javaScriptFunction', s:colors.red, '', '', '')
call s:hi('javaScriptIdentifier', s:colors.red, '', '', '')
call s:hi('javaScriptMember', s:colors.fg, '', '', '')
call s:hi('javaScriptNumber', s:colors.yellow, '', '', '')
call s:hi('javaScriptNull', s:colors.purple, '', '', '')
call s:hi('javaScriptParens', s:colors.fg, '', '', '')

" Python
call s:hi('pythonBuiltin', s:colors.orange, '', '', '')
call s:hi('pythonBuiltinObj', s:colors.orange, '', '', '')
call s:hi('pythonBuiltinFunc', s:colors.orange, '', '', '')
call s:hi('pythonFunction', s:colors.orange, '', '', '')
call s:hi('pythonDecorator', s:colors.orange, '', '', '')
call s:hi('pythonInclude', s:colors.red, '', '', '')
call s:hi('pythonImport', s:colors.red, '', '', '')
call s:hi('pythonRun', s:colors.red, '', '', '')
call s:hi('pythonCoding', s:colors.comment, '', 'italic', '')
call s:hi('pythonOperator', s:colors.red, '', '', '')
call s:hi('pythonException', s:colors.red, '', '', '')
call s:hi('pythonExceptions', s:colors.orange, '', '', '')
call s:hi('pythonBoolean', s:colors.purple, '', '', '')
call s:hi('pythonDot', s:colors.fg, '', '', '')
call s:hi('pythonConditional', s:colors.red, '', '', '')
call s:hi('pythonRepeat', s:colors.red, '', '', '')
call s:hi('pythonDoctestValue', s:colors.green, '', '', '')

" Ruby
call s:hi('rubyAttribute', s:colors.orange, '', '', '')
call s:hi('rubyConstant', s:colors.yellow, '', '', '')
call s:hi('rubyInterpolation', s:colors.orange, '', '', '')
call s:hi('rubyInterpolationDelimiter', s:colors.orange, '', '', '')
call s:hi('rubyRegexp', s:colors.cyan, '', '', '')
call s:hi('rubySymbol', s:colors.purple, '', '', '')
call s:hi('rubyStringDelimiter', s:colors.green, '', '', '')

" PHP
call s:hi('phpVarSelector', s:colors.fg, '', '', '')
call s:hi('phpKeyword', s:colors.red, '', '', '')
call s:hi('phpRepeat', s:colors.red, '', '', '')
call s:hi('phpConditional', s:colors.red, '', '', '')
call s:hi('phpStatement', s:colors.red, '', '', '')
call s:hi('phpMemberSelector', s:colors.fg, '', '', '')

" Markdown
call s:hi('markdownCode', s:colors.green, '', '', '')
call s:hi('markdownError', s:colors.fg, s:colors.bg, '', '')
call s:hi('markdownCodeBlock', s:colors.green, '', '', '')
call s:hi('markdownHeadingDelimiter', s:colors.orange, '', 'bold', '')
call s:hi('markdownH1', s:colors.orange, '', 'bold', '')
call s:hi('markdownH2', s:colors.orange, '', 'bold', '')
call s:hi('markdownH3', s:colors.orange, '', 'bold', '')
call s:hi('markdownH4', s:colors.orange, '', 'bold', '')
call s:hi('markdownH5', s:colors.orange, '', 'bold', '')
call s:hi('markdownH6', s:colors.orange, '', 'bold', '')
call s:hi('markdownListMarker', s:colors.red, '', '', '')
call s:hi('markdownOrderedListMarker', s:colors.red, '', '', '')
call s:hi('markdownRule', s:colors.fg_dark, '', '', '')
call s:hi('markdownBold', s:colors.fg, '', 'bold', '')
call s:hi('markdownItalic', s:colors.fg, '', 'italic', '')
call s:hi('markdownBoldItalic', s:colors.fg, '', 'bold,italic', '')
call s:hi('markdownUrl', s:colors.cyan, '', 'underline', '')
call s:hi('markdownLinkText', s:colors.blue, '', '', '')
call s:hi('markdownLinkDelimiter', s:colors.fg_dark, '', '', '')
call s:hi('markdownLinkTextDelimiter', s:colors.fg_dark, '', '', '')
call s:hi('markdownCodeDelimiter', s:colors.orange, '', '', '')
call s:hi('markdownBlockquote', s:colors.fg_dark, '', 'italic', '')

" Git
call s:hi('gitcommitComment', s:colors.comment, '', 'italic', '')
call s:hi('gitcommitUnmerged', s:colors.red, '', '', '')
call s:hi('gitcommitOnBranch', s:colors.fg, '', '', '')
call s:hi('gitcommitBranch', s:colors.purple, '', '', '')
call s:hi('gitcommitDiscardedType', s:colors.red, '', '', '')
call s:hi('gitcommitSelectedType', s:colors.green, '', '', '')
call s:hi('gitcommitHeader', s:colors.fg, '', '', '')
call s:hi('gitcommitUntrackedFile', s:colors.red, '', '', '')
call s:hi('gitcommitDiscardedFile', s:colors.red, '', '', '')
call s:hi('gitcommitSelectedFile', s:colors.green, '', '', '')
call s:hi('gitcommitUnmergedFile', s:colors.yellow, '', '', '')
call s:hi('gitcommitFile', s:colors.fg, '', '', '')
call s:hi('gitcommitSummary', s:colors.fg, '', '', '')
call s:hi('gitcommitOverflow', s:colors.error, '', '', '')

" Vim
call s:hi('vimCommentTitle', s:colors.comment, '', 'bold,italic', '')
call s:hi('vimNotation', s:colors.orange, '', '', '')
call s:hi('vimBracket', s:colors.orange, '', '', '')
call s:hi('vimMapModKey', s:colors.orange, '', '', '')
call s:hi('vimCommand', s:colors.red, '', '', '')
call s:hi('vimLet', s:colors.red, '', '', '')
call s:hi('vimNorm', s:colors.red, '', '', '')
call s:hi('vimFuncSID', s:colors.fg, '', '', '')
call s:hi('vimFunction', s:colors.orange, '', '', '')
call s:hi('vimGroup', s:colors.blue, '', '', '')
call s:hi('vimHiGroup', s:colors.blue, '', '', '')
call s:hi('vimSetSep', s:colors.fg_dark, '', '', '')
call s:hi('vimSep', s:colors.fg_dark, '', '', '')
call s:hi('vimContinue', s:colors.fg_dark, '', '', '')

" Rust
call s:hi('rustAttribute', s:colors.purple, '', '', '')
call s:hi('rustDerive', s:colors.purple, '', '', '')
call s:hi('rustDeriveTrait', s:colors.purple, '', '', '')
call s:hi('rustMacro', s:colors.cyan, '', '', '')
call s:hi('rustSigil', s:colors.red, '', '', '')
call s:hi('rustLifetime', s:colors.purple, '', '', '')
call s:hi('rustModPath', s:colors.yellow, '', '', '')
call s:hi('rustModPathSep', s:colors.fg_dark, '', '', '')
call s:hi('rustSelf', s:colors.red, '', '', '')
call s:hi('rustSuper', s:colors.red, '', '', '')
call s:hi('rustAssert', s:colors.cyan, '', '', '')
call s:hi('rustPanic', s:colors.cyan, '', '', '')

" Go
call s:hi('goPackage', s:colors.red, '', '', '')
call s:hi('goImport', s:colors.red, '', '', '')
call s:hi('goType', s:colors.yellow, '', '', '')
call s:hi('goBuiltins', s:colors.orange, '', '', '')
call s:hi('goConst', s:colors.yellow, '', '', '')
call s:hi('goVar', s:colors.red, '', '', '')
call s:hi('goDeclaration', s:colors.red, '', '', '')
call s:hi('goDeclType', s:colors.yellow, '', '', '')
call s:hi('goReceiver', s:colors.fg, '', '', '')
call s:hi('goReceiverType', s:colors.yellow, '', '', '')
call s:hi('goNil', s:colors.purple, '', '', '')
call s:hi('goIota', s:colors.purple, '', '', '')

" Java
call s:hi('javaAnnotation', s:colors.purple, '', '', '')
call s:hi('javaCommentTitle', s:colors.comment, '', 'bold,italic', '')
call s:hi('javaDocComment', s:colors.comment, '', 'italic', '')
call s:hi('javaDocParam', s:colors.fg, '', '', '')
call s:hi('javaDocTags', s:colors.fg_dark, '', '', '')
call s:hi('javaExternal', s:colors.red, '', '', '')
call s:hi('javaScopeDecl', s:colors.red, '', '', '')
call s:hi('javaClassDecl', s:colors.red, '', '', '')
call s:hi('javaTypeDef', s:colors.yellow, '', '', '')

" C#
call s:hi('csAttribute', s:colors.purple, '', '', '')
call s:hi('csClass', s:colors.yellow, '', '', '')
call s:hi('csModifier', s:colors.red, '', '', '')
call s:hi('csNew', s:colors.red, '', '', '')
call s:hi('csPreCondit', s:colors.purple, '', '', '')
call s:hi('csType', s:colors.yellow, '', '', '')
call s:hi('csXmlTag', s:colors.comment, '', '', '')

" TypeScript
call s:hi('typescriptDecorator', s:colors.purple, '', '', '')
call s:hi('typescriptMember', s:colors.fg, '', '', '')
call s:hi('typescriptTypeReference', s:colors.yellow, '', '', '')
call s:hi('typescriptCall', s:colors.fg, '', '', '')
call s:hi('typescriptBraces', s:colors.fg, '', '', '')
call s:hi('typescriptParens', s:colors.fg, '', '', '')
call s:hi('typescriptVariable', s:colors.red, '', '', '')
call s:hi('typescriptImport', s:colors.red, '', '', '')
call s:hi('typescriptExport', s:colors.red, '', '', '')

" Lua
call s:hi('luaFunc', s:colors.orange, '', '', '')
call s:hi('luaFunction', s:colors.red, '', '', '')
call s:hi('luaTable', s:colors.fg, '', '', '')
call s:hi('luaIn', s:colors.red, '', '', '')
call s:hi('luaLocal', s:colors.red, '', '', '')
call s:hi('luaSpecialValue', s:colors.purple, '', '', '')
call s:hi('luaStatement', s:colors.red, '', '', '')

" Shell/Bash
call s:hi('shDeref', s:colors.cyan, '', '', '')
call s:hi('shDerefSimple', s:colors.cyan, '', '', '')
call s:hi('shDerefVar', s:colors.cyan, '', '', '')
call s:hi('shFunction', s:colors.orange, '', '', '')
call s:hi('shFunctionKey', s:colors.red, '', '', '')
call s:hi('shLoop', s:colors.red, '', '', '')
call s:hi('shStatement', s:colors.red, '', '', '')
call s:hi('shSet', s:colors.orange, '', '', '')
call s:hi('shSetList', s:colors.fg, '', '', '')
call s:hi('shVariable', s:colors.cyan, '', '', '')

" YAML
call s:hi('yamlKey', s:colors.red, '', '', '')
call s:hi('yamlKeyValueDelimiter', s:colors.fg, '', '', '')
call s:hi('yamlBlockMappingKey', s:colors.red, '', '', '')
call s:hi('yamlFlowMappingKey', s:colors.red, '', '', '')
call s:hi('yamlAnchor', s:colors.purple, '', '', '')
call s:hi('yamlAlias', s:colors.purple, '', '', '')
call s:hi('yamlDocumentStart', s:colors.fg_dark, '', '', '')
call s:hi('yamlDocumentEnd', s:colors.fg_dark, '', '', '')

" JSON
call s:hi('jsonKeyword', s:colors.red, '', '', '')
call s:hi('jsonKeywordMatch', s:colors.fg, '', '', '')
call s:hi('jsonString', s:colors.green, '', '', '')
call s:hi('jsonBoolean', s:colors.purple, '', '', '')
call s:hi('jsonNull', s:colors.purple, '', '', '')
call s:hi('jsonNumber', s:colors.yellow, '', '', '')
call s:hi('jsonBraces', s:colors.fg, '', '', '')

" TOML
call s:hi('tomlKey', s:colors.red, '', '', '')
call s:hi('tomlTable', s:colors.red, '', '', '')
call s:hi('tomlTableArray', s:colors.red, '', '', '')
call s:hi('tomlBoolean', s:colors.purple, '', '', '')
call s:hi('tomlDate', s:colors.cyan, '', '', '')

" Dockerfile
call s:hi('dockerfileKeyword', s:colors.red, '', '', '')
call s:hi('dockerfileFrom', s:colors.red, '', '', '')

" Terminal colors (if supported)
if exists('*term_setansicolors')
    let g:terminal_ansi_colors = [
        \ s:colors.t_black,
        \ s:colors.t_red,
        \ s:colors.t_green,
        \ s:colors.t_yellow,
        \ s:colors.t_blue,
        \ s:colors.t_magenta,
        \ s:colors.t_cyan,
        \ s:colors.t_white,
        \ s:colors.t_bright_black,
        \ s:colors.t_bright_red,
        \ s:colors.t_bright_green,
        \ s:colors.t_bright_yellow,
        \ s:colors.t_bright_blue,
        \ s:colors.t_bright_magenta,
        \ s:colors.t_bright_cyan,
        \ s:colors.t_bright_white
    \ ]
endif

" Cleanup
unlet s:colors
