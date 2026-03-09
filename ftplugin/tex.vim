filetype plugin indent on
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

inoremap <C-i> \textit
