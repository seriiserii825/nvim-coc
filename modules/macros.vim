" h2 html to scss at position in scss
let @k='^f"lvf_hc&veyu€üLpa {'

" copy code block in markdown (cursor inside block)
let @b='?```jV/```ky'
" check next empty checkbox [ ] in markdown
let @a='/\[ \]lrx'

" js log
let @c='^wvt yoconsole.log()i""hpla, pla;'

" delete props vue
let @d='/const propsvf=xx nhG'

" format file
let @f='gg=G'

" js log json stringify
let @j='0A,yyp'

" li
let @l='I<li>jjA</li>jjj'

" php my_get_image
let @m='^f=llimy_get_image(id€kb€kb€kb_id(lx$hp'

" vue class
let @n='^f_vf"h"ayGkko&"apa{'

" p
let @p='I<p>jjA</p>jj^llllj'

" copy class from html to scss
let @s='^/__ nhve"ay€üLGO&=@a {Ox"_x'

" h3
let @t='I<h3>jjA</h3>jj^llllj'

" uncomment php block code
let @u='/\/\*\*v/\*\/:s//€kb€kb€kbd'

" vardump
let @v='^vt hl"myovardump("mpA;^'

" delete to up
let @u='Vggx'

" markdown site update: cursor on URL in left split, block to copy in right split
function! SiteUpdateBlock() abort
  let l:line = getline('.')
  let l:url = matchstr(l:line, 'https\?://\S\+')
  if empty(l:url) | let l:url = trim(l:line) | endif
  wincmd l
  let l:start = search('^#', 'bcW')
  if l:start == 0 | echoerr 'site update: no heading above cursor' | return | endif
  let l:next = search('^#', 'nW')
  let l:end = l:next > 0 ? l:next - 1 : line('$')
  while l:end > l:start && getline(l:end) =~ '^\s*$' | let l:end -= 1 | endwhile
  let l:body = map(getline(l:start + 1, l:end), {_, v -> substitute(v, '\[x\]', '[ ]', '')})
  call append(l:end, ['', '## ' . l:url] + l:body)
  call cursor(l:end + 2, 1)
endfunction
" set on VimEnter: shada restores registers after config load and would override it
let @u = ":call SiteUpdateBlock()\<CR>"
augroup SiteUpdateMacro
  autocmd!
  autocmd VimEnter * let @u = ":call SiteUpdateBlock()\<CR>"
augroup END
