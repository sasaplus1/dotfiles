scriptencoding utf-8

" fzfが無いので読み込まない
if !executable('fzf')
  finish
endif

" バイナリは自前で入れるのでダウンロードしない
call dein#add('junegunn/fzf', {
      "\ 'build' : './install --bin',
      \ 'lazy' : 1,
      \ 'merged' : 0
      \ })

" vim:ft=vim:fdm=marker:fen:
