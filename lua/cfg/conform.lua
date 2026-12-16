local M = {}

local formatters = {
  css = { 'prettier' },
  go = { 'goimports', 'gofmt' },
  html = { 'prettier' },
  javascript = { 'organize_imports', 'prettier' },
  json = { 'prettier' },
  jsonc = { 'prettier' },
  lua = { 'stylua' },
  python = { 'ruff_format', 'ruff_organize_imports' },
  rust = { 'rustfmt' },
  terraform = { 'terraform_fmt' },
  toml = { 'taplo' },
  typescript = { 'organize_imports', 'prettier' },
  xml = { 'xmlformatter' },
  yaml = { 'prettier' },
  ['_'] = { 'trim_whitespace' },
}

if vim.fn.has 'win32' == 1 then
  formatters.ps1 = { 'trim_whitespace', lsp_format = 'last' }
else
  formatters.sh = { 'shfmt' }
end

function M.config()
  local conform_loaded, conform = pcall(require, 'conform')
  if not conform_loaded then
    return
  end

  conform.setup {
    default_format_opts = { lsp_format = 'fallback' },
    format_on_save = function()
      if vim.g.disable_autoformat then
        return
      end
      return { timeout_ms = 1000 }
    end,
    formatters = {
      organize_imports = {
        format = function(_self, ctx, lines, callback)
          local scratch = vim.api.nvim_create_buf(false, true)
          vim.api.nvim_buf_set_lines(scratch, 0, -1, false, lines)
          local client = vim.lsp.get_clients({ bufnr = ctx.buf, name = 'ts_ls' })[1]
          local response = client
            and client:request_sync('textDocument/codeAction', {
              textDocument = { uri = vim.uri_from_bufnr(ctx.buf) },
              range = {
                start = { line = 0, character = 0 },
                ['end'] = { line = #lines, character = 0 },
              },
              context = { only = { 'source.organizeImports' }, diagnostics = {} },
            }, 1000, ctx.buf)
          for _, action in ipairs(response and response.result or {}) do
            for _, change in ipairs(action.edit.documentChanges) do
              vim.lsp.util.apply_text_edits(change.edits, scratch, client.offset_encoding)
            end
          end
          callback(nil, vim.api.nvim_buf_get_lines(scratch, 0, -1, false))
          vim.api.nvim_buf_delete(scratch, { force = true })
        end,
      },
    },
    formatters_by_ft = formatters,
  }

  -- handled by .prettierrc
  -- require('conform').formatters.prettier = {
  --   prepend_args = function()
  --     return vim.o.filetype == 'jsonc' and { '--trailing-comma', 'none' } or {}
  --   end,
  -- }

  vim.api.nvim_create_user_command('FormatToggle', function()
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    vim.notify('format on save ' .. (vim.g.disable_autoformat and 'disabled' or 'enabled'))
  end, {})

  local nmap = require('cfg.util').nmap
  nmap('<leader>f', function()
    conform.format { async = true }
  end)
  nmap('<leader>F', ':FormatToggle<cr>')
end

return M
