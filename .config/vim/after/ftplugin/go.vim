" go auto-formats my code, so i don't need to know
set nolist nowrap

" open completion menu (omnifunc) when typing a dot character
inoremap <buffer> . .<C-x><C-o>
"        -------- only when in a buffer? what else could we be in?
"                 ANSWER: scoped to this buffer, and not all global buffers, eg in a markdown file

function! s:AddParens() abort
"       ^ ^             ----- stop if something goes wrong?
"       | |                   ANSWER: yes
"       | scoped to file namespace?
"       | ANSWER: yes, scoped to the script
"       |
"       overwrite if function already exists

  " only add parens if the completed item is a function (i.e., not a var)
  if get(v:completed_item, 'kind', '') !=# 'f'
"        - --------------              ^^^ what is this comparison? 
"        | |                               aANSWER: ==# and !=# case-sensetive
"        | |
"        | where does this varaible come from? vim-go?
"        | ANSWER: it's a vim builtin
"        |
"        `v` is vim's namespace for certain actions
    return
  endif

  " skip if completing an already function, like `fmt.Pri|(foo)`
  if getline('.')[col('.') - 1] ==# '('
    return
  endif

  let l:user_data = get(v:completed_item, 'user_data', {})
  let l:params = matchstr(get(user_data, 'detail', ''), '(\zs[^)]*\ze)')
"     ^ local namespace                                 --------------- i don't understand this pattern
"                                                                       ANSWER: \zs and \ze are 'match start' and 'match end', so even if the parens are
"                                                                               matched, it only returns what's inside the \zs and \zs. vim's ( is plain
"                                                                               (; use \( for a group...

  call feedkeys(empty(l:params) ? '()' : "()\<Left>", 'n') "                                                                       |
"                                        ---------- if function has parameters, move inside the parens. this must use double quotes,
"                                                   otherwise \<Left> will be printed verbatim
endfunction

" i don't undestand anything in this, other than ! overwrites previous somethings.
" (what is an augroup?)
augroup ftplugin_go
  autocmd! * <buffer>
  autocmd CompleteDone <buffer> call s:AddParens()
  autocmd BufWritePre <buffer> silent! LspFormat
augroup END
