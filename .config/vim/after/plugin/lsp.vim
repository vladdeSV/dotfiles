vim9script

if !exists('*g:LspAddServer')
  finish
endif

g:LspOptionsSet({
  showDiagOnStatusLine: true,
  autoComplete: false,
  ignoreMissingServer: true,
})

g:LspAddServer([
  {
    name: 'typescript',
    filetype: ['javascript', 'typescript'],
    path: 'typescript-language-server',
    args: ['--stdio'],
  },
  {
    name: 'shell',
    filetype: ['sh', 'bash'],
    path: 'bash-language-server',
    args: ['start'],
  },
  {
    name: 'c/c++',
    filetype: ['c', 'cpp'],
    path: 'clangd',
    args: ['--background-index', '--clang-tidy'],
  },
  {
    name: 'go',
    filetype: ['go', 'gomod', 'gowork', 'gotmpl'],
    path: 'gopls',
    args: ['serve'],
    syncInit: true,
    rootMarkers: ['go.work', 'go.mod', '.git'],
    workspaceConfig: {
      gopls: {
        staticcheck: true,
        gofumpt: true,
        analyses: {
          unusedparams: true,
        },
      },
    },
  },
  {
    name: 'sourcekit-lsp',
    filetype: ['swift', 'objc', 'objcpp'],
    path: 'sourcekit-lsp',
    args: [],
    rootMarkers: ['Package.swift', '.git'],
  },
])

augroup MyLspMappings
  autocmd!
  autocmd User LspAttached {
    nnoremap <buffer> gd :LspGotoDefinition<CR>
    nnoremap <buffer> gD :LspGotoDeclaration<CR>
    nnoremap <buffer> gr :LspReferences<CR>
    nnoremap <buffer> K :LspHover<CR>
    nnoremap <buffer> <leader>ln :LspRename<CR>
    nnoremap <buffer> <leader>la :LspCodeAction<CR>
    nnoremap <buffer> <leader>lf :LspFormat<CR>
    nnoremap <buffer> <leader>ls :LspDiag show<CR>
    nnoremap <buffer> <leader>l. :LspDiag nextWrap<CR>
    nnoremap <buffer> <leader>l, :LspDiag prevWrap<CR>
  }
augroup END
