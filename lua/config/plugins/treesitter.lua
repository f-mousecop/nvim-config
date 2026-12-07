return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').setup {
        -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
        install_dir = vim.fn.stdpath('data') .. '/site'
      }
      require('nvim-treesitter').install {
        'lua',
        'c',
        'markdown',
        'rust',
        'javascript',
        'zig',
        'python',
        'typescript',
        'tsx',
        'java',
        'html',
        'css',
        'latex',
        'yaml',
        'json',
        'astro',
        'bash',
      }

      -- enable treesitter highlighting
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('custom-treesitter', {
          clear = true,
        }),
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  }
}
