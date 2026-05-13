return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install({
      'bash', 'lua', 'luadoc', 'vim', 'vimdoc', 'query',
      'markdown', 'markdown_inline',
      'python', 'go',
      'javascript', 'typescript', 'tsx', 'html', 'css', 'json', 'yaml', 'toml',
    })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = {
        'bash', 'c', 'lua', 'vim', 'vimdoc', 'query',
        'markdown',
        'python', 'rust', 'go',
        'javascript', 'typescript', 'typescriptreact', 'html', 'css', 'json', 'yaml', 'toml',
      },
      callback = function() vim.treesitter.start() end,
    })
  end
}
