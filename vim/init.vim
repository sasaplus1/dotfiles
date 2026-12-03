scriptencoding utf-8

" グループの初期化
augroup vimrc
  autocmd!
augroup END

" ランタイムパスの初期化
set runtimepath&

" コマンドを持っているかどうかを確認する
function! s:has_commands(commands)
  return empty(filter(a:commands, '!executable(v:val)'))
endfunction

" 設定ファイルなどのディレクトリ
let g:vimrc_vim_dir = has('nvim') ? expand('~/.nvim') : expand('~/.vim')

" node.js {{{

" renovate: datasource=github-tags depName=nodejs/node
let s:node_version = 'v24.0.1'

" プラグインが使用するnode.jsのパス
let s:node_bin = simplify(g:vimrc_vim_dir . '/node/bin/node')
let s:node_dir = fnamemodify(s:node_bin, ':h:h')
let s:node_ver = substitute(s:node_version, '^v', '', '')

" プラグインが使用するnode.jsをインストールする
" TODO: シェルスクリプトに移した方が良さそう
function! s:install_node() abort
  " 必要なコマンドが存在しない場合は何もしない
  if !s:has_commands(['curl', 'tar', 'uname'])
    return
  endif

  let info = trim(system('uname -ms'))
  let os = info =~? '\vDarwin' ? 'darwin' : info =~? '\vLinux' ? 'linux' : ''
  let arch = info =~? '\varm64|aarch64' ? 'arm64' : info =~? '\vx86_64' ? 'x64' : ''

  if empty(os) || empty(arch)
    return
  endif

  call mkdir(s:node_dir, 'p')

  let script = printf(
        \ 'curl -fsSL "https://nodejs.org/download/release/v%s/node-v%s-%s-%s.tar.gz" | ' .
        \ 'tar -xzf - -C "%s" --strip-components 1',
        \ s:node_ver, s:node_ver, os, arch, s:node_dir,
        \ )

  execute '!' . script
endfunction

" プラグインが使用するnode.jsが存在しない場合はインストールする
if empty(glob(s:node_bin))
  call s:install_node()
endif

" パスを通す
let $PATH = fnamemodify(s:node_bin, ':h') . ':' . $PATH

" }}}

" vim:ft=vim:fdm=marker:fen:
