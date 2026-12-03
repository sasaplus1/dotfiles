scriptencoding utf-8

" fzfが使用されるので読み込まない
" <C-p>を奪わないようにする
if executable('fzf')
  finish
endif

call dein#add('mattn/ctrlp-matchfuzzy', {
      \ 'if' : 'exists("*matchfuzzy")',
      \ 'lazy' : 1,
      \ 'on_source' : 'ctrlp.vim',
      \ })

" vim:ft=vim:fdm=marker:fen:
