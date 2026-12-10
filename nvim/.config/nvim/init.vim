" ── Vim-Plug bootstrap ──────────────────────────────────────
let vimplug_exists=expand('~/.config/nvim/autoload/plug.vim')
let curl_exists=expand('curl')

if !filereadable(vimplug_exists)
  if !executable(curl_exists)
    echoerr "Install curl or vim-plug manually!"
    execute "q!"
  endif
  echo "Installing Vim-Plug..."
  silent exec "!" . curl_exists . " -fLo " . shellescape(vimplug_exists) . " --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim"
  autocmd VimEnter * PlugInstall
endif

" ── Plugins ─────────────────────────────────────────────────
call plug#begin(expand('~/.config/nvim/plugged'))

" Dependencies
Plug 'nvim-lua/plenary.nvim'

" File navigation
Plug 'nvim-tree/nvim-tree.lua'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" LSP & Completion
Plug 'neovim/nvim-lspconfig'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'

" Git
Plug 'tpope/vim-fugitive'
Plug 'lewis6991/gitsigns.nvim'

" Syntax & Treesitter
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

" Python
Plug 'Vimjas/vim-python-pep8-indent'

" LaTeX
Plug 'lervag/vimtex'

" UI
Plug 'morhetz/gruvbox'
Plug 'nvim-lualine/lualine.nvim'
Plug 'lukas-reineke/indent-blankline.nvim'

" Utilities
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'windwp/nvim-autopairs'
Plug 'folke/which-key.nvim'
Plug 'christoomey/vim-tmux-navigator'

call plug#end()

" ── Basic Setup ─────────────────────────────────────────────
filetype plugin indent on

set encoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8
set fileformats=unix,dos,mac

set backspace=indent,eol,start
set hidden
set autoread

" Tabs (overridden per filetype below)
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

" Leader
let mapleader=','
let g:mapleader=','

" Shell
if exists('$SHELL')
  set shell=$SHELL
else
  set shell=/bin/sh
endif

" ── Visual Settings ─────────────────────────────────────────
syntax on
set ruler
set number
set wildmenu
set mouse=a
set mousemodel=popup
set t_Co=256
set laststatus=2
set modeline
set modelines=10
set title
set titleold="Terminal"
set titlestring=%F
set gcr=a:blinkon0        " no blinking cursor
set noerrorbells visualbell t_vb=
if has('autocmd')
  autocmd GUIEnter * set visualbell t_vb=
endif

colorscheme gruvbox

set hlsearch
set incsearch
set ignorecase
set smartcase

" Center view on search result jump
nnoremap n nzzzv
nnoremap N Nzzzv

" ── Keybindings ─────────────────────────────────────────────

" Fast save
nmap <leader>ö :w!<cr>

" Line start/end
nnoremap B ^
nnoremap E $
nnoremap $ <nop>
nnoremap ^ <nop>

" Highlight last inserted text
nnoremap gV `[v`]

" Search
map <space> /
map <c-space> ?

" Soft line movement
nnoremap j gj
nnoremap k gk

" Escape insert mode
imap kj <Esc>

" Splits
noremap <Leader>h :<C-u>split<CR>
noremap <Leader>v :<C-u>vsplit<CR>

" Window navigation: vim-tmux-navigator (Ctrl+hjkl)

" Tabs
nnoremap <Tab> gt
nnoremap <S-Tab> gT
nnoremap <silent> <S-t> :tabnew<CR>

" Buffers
noremap <leader>z :bp<CR>
noremap <leader>q :bp<CR>
noremap <leader>x :bn<CR>
noremap <leader>w :bn<CR>
noremap <leader>c :bd<CR>

" Clear search highlight
nnoremap <silent> <leader><cr> :noh<cr>

" Working directory
nnoremap <leader>. :lcd %:p:h<CR>

" Open file relative to current buffer
noremap <Leader>E :e <C-R>=expand("%:p:h") . "/" <CR>
noremap <Leader>te :tabe <C-R>=expand("%:p:h") . "/" <CR>

" Clipboard
if has('unnamedplus')
  set clipboard=unnamed,unnamedplus
endif
noremap YY "+y<CR>
noremap <leader>p "+gP<CR>
noremap XX "+x<CR>

" Visual indent — stay in visual mode
vmap < <gv
vmap > >gv

" Move visual block up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Git (fugitive)
noremap <Leader>ga :Gwrite<CR>
noremap <Leader>gc :Git commit --verbose<CR>
noremap <Leader>gsh :Git push<CR>
noremap <Leader>gll :Git pull<CR>
noremap <Leader>gs :Git<CR>
noremap <Leader>gb :Git blame<CR>
noremap <Leader>gd :Gvdiffsplit<CR>
noremap <Leader>gr :GRemove<CR>
nnoremap <Leader>o :.Gbrowse<CR>

" FZF
set wildmode=list:longest,list:full
set wildignore+=*.o,*.obj,.git,*.rbc,*.pyc,__pycache__
nnoremap <silent> <leader>b :Buffers<CR>
nnoremap <silent> <leader>e :FZF -m<CR>
nmap <leader>y :History:<CR>

" FZF backend — prefer rg, fallback ag, fallback find
if executable('rg')
  let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --follow --glob "!.git/*"'
  set grepprg=rg\ --vimgrep
  command! -bang -nargs=* Find call fzf#vim#grep('rg --column --line-number --no-heading --fixed-strings --ignore-case --hidden --follow --glob "!.git/*" --color "always" '.shellescape(<q-args>).'| tr -d "\017"', 1, <bang>0)
elseif executable('ag')
  let $FZF_DEFAULT_COMMAND = 'ag --hidden --ignore .git -g ""'
  set grepprg=ag\ --nogroup\ --nocolor
else
  let $FZF_DEFAULT_COMMAND = "find * -path '*/\.*' -prune -o -path 'node_modules/**' -prune -o -type f -print 2>/dev/null"
endif

" nvim-tree toggle
nnoremap <silent> <leader>nn :NvimTreeToggle<CR>
nnoremap <silent> <leader>nf :NvimTreeFindFile<CR>

" ── Abbreviations ───────────────────────────────────────────
cnoreabbrev W! w!
cnoreabbrev Q! q!
cnoreabbrev Qall! qall!
cnoreabbrev Wq wq
cnoreabbrev Wa wa
cnoreabbrev wQ wq
cnoreabbrev WQ wq
cnoreabbrev W w
cnoreabbrev Q q
cnoreabbrev Qall qall

" ── Commands ────────────────────────────────────────────────
command! FixWhitespace :%s/\s\+$//e
autocmd BufWritePre * if &modifiable | :%s/\s\+$//e | endif
autocmd BufRead,BufNewFile * if &modifiable | set fileformat=unix | endif

" ── Filetype Rules ──────────────────────────────────────────

" Python
augroup vimrc-python
  autocmd!
  autocmd FileType python setlocal expandtab shiftwidth=4 tabstop=8
      \ softtabstop=4 colorcolumn=120
      \ formatoptions+=croq
      \ cinwords=if,elif,else,for,while,try,except,finally,def,class,with
augroup END

" YAML / Ansible
augroup ansible_yaml
  autocmd!
  autocmd FileType yaml setlocal shiftwidth=2 tabstop=2
augroup END

" Text wrapping
function! s:setupWrapping()
  set wrap
  set wm=2
  set textwidth=79
endfunction

augroup vimrc-wrapping
  autocmd!
  autocmd BufRead,BufNewFile *.txt call s:setupWrapping()
augroup END

" Make / CMake
augroup vimrc-make-cmake
  autocmd!
  autocmd FileType make setlocal noexpandtab
  autocmd BufNewFile,BufRead CMakeLists.txt setlocal filetype=cmake
augroup END

" Syntax sync
augroup vimrc-sync-fromstart
  autocmd!
  autocmd BufEnter * :syntax sync maxlines=200
augroup END

" Remember cursor position
augroup vimrc-remember-cursor-position
  autocmd!
  autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g`\"" | endif
augroup END

" Scroll offset in terminal
au TermEnter * setlocal scrolloff=0
au TermLeave * setlocal scrolloff=3

" Terminal
nnoremap <silent> <leader>sh :terminal<CR>

" Highlight Python syntax
let python_highlight_all = 1

" ── VimTeX ──────────────────────────────────────────────────
let g:vimtex_view_method = 'zathura'
let g:vimtex_compiler_method = 'latexmk'
let g:vimtex_compiler_latexmk = {
  \ 'callback' : 1,
\}
let g:vimtex_quickfix_mode = 0
let g:vimtex_syntax_enabled = 1
let g:vimtex_indent_enabled = 1
" needs neovim-remote (nvr)
let g:vimtex_compiler_progname = 'nvr'

augroup vimtex_mappings
  autocmd!
  autocmd FileType tex nmap <buffer> <leader>ll <plug>(vimtex-compile)
  autocmd FileType tex nmap <buffer> <leader>lv <plug>(vimtex-view)
  autocmd FileType tex nmap <buffer> <leader>lo <plug>(vimtex-compile-output)
  autocmd FileType tex nmap <buffer> <leader>lt <plug>(vimtex-toc-open)
  autocmd FileType tex nmap <buffer> <leader>lc <plug>(vimtex-clean)
  autocmd FileType tex nmap <buffer> <leader>le <plug>(vimtex-errors)
  autocmd FileType tex setlocal conceallevel=2
  autocmd FileType tex setlocal spell spelllang=en_us
augroup END

let g:tex_conceal='abdmg'

" ── LaTeX wrapping ──────────────────────────────────────────
augroup latex_wrapping
  autocmd!
  autocmd FileType tex setlocal wrap linebreak nolist textwidth=0 wrapmargin=0
  autocmd FileType tex setlocal colorcolumn=0
augroup END

" ── Local config override ────────────────────────────────────
if filereadable(expand("~/.config/nvim/local_init.vim"))
  source ~/.config/nvim/local_init.vim
endif

" ── Lua config ──────────────────────────────────────────────
lua << EOF

-- =============================================================================
-- Mason
-- =============================================================================
local mason_ok, mason = pcall(require, "mason")
if mason_ok then
  mason.setup()
  local mlsp_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
  if mlsp_ok then
    mason_lspconfig.setup({
      -- ruff replaces black/isort/flake8; pyright for type checking; texlab for LaTeX
      ensure_installed = { "pyright", "texlab", "ruff" }
    })
  end
end

-- =============================================================================
-- Treesitter
-- =============================================================================
local ts_ok, ts_configs = pcall(require, 'nvim-treesitter.configs')
if ts_ok then
  ts_configs.setup {
    ensure_installed = { "python", "lua", "vim", "latex", "bash", "yaml" },
    highlight = { enable = true },
    indent = { enable = true },
  }
end

-- =============================================================================
-- Autopairs
-- =============================================================================
local ap_ok, autopairs = pcall(require, 'nvim-autopairs')
if ap_ok then
  autopairs.setup{}
end

-- =============================================================================
-- Gitsigns
-- =============================================================================
local gs_ok, gitsigns = pcall(require, 'gitsigns')
if gs_ok then
  gitsigns.setup()
end

-- =============================================================================
-- Lualine
-- =============================================================================
local ll_ok, lualine = pcall(require, 'lualine')
if ll_ok then
  lualine.setup {
    options = {
      theme = 'gruvbox',
      component_separators = '|',
      section_separators = '',
    }
  }
end

-- =============================================================================
-- Indent Blankline
-- =============================================================================
local ibl_ok, ibl = pcall(require, 'ibl')
if ibl_ok then
  ibl.setup()
end

-- =============================================================================
-- nvim-tree
-- =============================================================================
local nt_ok, nvimtree = pcall(require, "nvim-tree")
if nt_ok then
  -- disable netrw (required by nvim-tree)
  vim.g.loaded_netrw = 1
  vim.g.loaded_netrwPlugin = 1
  nvimtree.setup({
    view = { width = 35 },
    renderer = {
      group_empty = true,
      icons = { show = { file = true, folder = true, folder_arrow = true } },
    },
    filters = { dotfiles = false },
    git = { enable = true },
    actions = {
      open_file = { quit_on_open = false },
    },
  })
end

-- =============================================================================
-- Which-Key
-- =============================================================================
local wk_ok, whichkey = pcall(require, "which-key")
if wk_ok then
  whichkey.setup{}
end

-- =============================================================================
-- LSP
-- =============================================================================
local cmp_lsp_ok, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
local capabilities = cmp_lsp_ok and cmp_nvim_lsp.default_capabilities() or {}

vim.lsp.config.pyright = {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'requirements.txt', '.git' },
  capabilities = capabilities,
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = 'workspace',
      }
    }
  }
}

vim.lsp.config.ruff = {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'setup.py', 'requirements.txt', '.git' },
  capabilities = capabilities,
}

vim.lsp.config.texlab = {
  cmd = { 'texlab' },
  filetypes = { 'tex', 'bib' },
  root_markers = { '.latexmkrc', '.git', 'main.tex' },
  capabilities = capabilities,
  settings = {
    texlab = {
      forwardSearch = {
        executable = 'zathura',
        args = { '--synctex-forward', '%l:%c:%f', '%p' }
      },
--      build = { onSave = true },
    }
  }
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'python',
  callback = function()
    vim.lsp.enable('pyright')
    vim.lsp.enable('ruff')
  end
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'tex', 'bib' },
  callback = function()
    vim.lsp.enable('texlab')
  end
})

-- LSP keybindings
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', 'K',  vim.lsp.buf.hover,      { desc = 'Hover docs' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename,      { desc = 'Rename symbol' })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code action' })
vim.keymap.set('n', 'gr',         vim.lsp.buf.references,  { desc = 'References' })

-- =============================================================================
-- Completion (nvim-cmp + LuaSnip)
-- =============================================================================
local cmp_ok, cmp = pcall(require, 'cmp')
local ls_ok, luasnip = pcall(require, 'luasnip')

if cmp_ok and ls_ok then
  cmp.setup({
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-b>']     = cmp.mapping.scroll_docs(-4),
      ['<C-f>']     = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>']     = cmp.mapping.abort(),
      ['<CR>']      = cmp.mapping.confirm({ select = true }),
      ['<Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<S-Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { 'i', 's' }),
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'luasnip' },
      { name = 'buffer' },
      { name = 'path' },
    }),
  })

  require("luasnip.loaders.from_vscode").lazy_load()
end


EOF
