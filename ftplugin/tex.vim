filetype plugin indent on
let g:vimtex_view_method = 'zathura'
let g:Tex_BibtexFlavor = 'biber'
let g:Tex_MultipleCompileFormats='pdf,dvi'

let g:vimtex_quickfix_ignore_filters = [
            \ 'Underfull',
            \ 'Overfull',
            \ 'XeLaTeX',
            \ 'lipsum',
            \ 'everypage',
            \ 'Package caption',
            \ 'biblatex',
            \ 'nullfont',
            \]

let maplocalleader = ' '
set cc =

Copilot disable

inoremap <C-i> \textit
