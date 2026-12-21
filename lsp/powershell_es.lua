local server = vim.fn.stdpath 'data' .. '/mason/packages/powershell-editor-services'
local temp = vim.fn.stdpath 'cache' .. '/powershell_es'

local cmd = ("& '%s/PowerShellEditorServices/Start-EditorServices.ps1' \z
  -BundledModulesPath '%s' -HostName nvim -LanguageServiceOnly \z
  -LogLevel Warning -LogPath '%s' -SessionDetailsPath '%s/session.json' \z
  -Stdio"):format(server, server, temp, temp)

-- PSES keeps stale text after a buffer reload, so resend it
local function on_attach(client, bufnr)
  vim.api.nvim_buf_attach(bufnr, false, {
    on_reload = vim.schedule_wrap(function()
      local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
      client:notify('textDocument/didChange', {
        textDocument = { uri = vim.uri.from_fname(vim.api.nvim_buf_get_name(bufnr)) },
        contentChanges = { { text = table.concat(lines, '\n') .. '\n' } },
      })
    end),
  })
end

return {
  cmd = { 'pwsh.exe', '-NoLogo', '-NoProfile', '-Command', cmd },
  on_attach = on_attach,
  filetypes = { 'ps1' },
  root_markers = { '.git' },
  settings = {
    powershell = {
      codeFormatting = {
        -- https://learn.microsoft.com/en-us/powershell/utility-modules/psscriptanalyzer/rules/readme
        -- https://github.com/PowerShell/vscode-powershell/blob/main/package.json

        Preset = 'Custom', -- presets override the brace settings below
        ignoreOneLineBlock = true,
        newLineAfterCloseBrace = false,
        newLineAfterOpenBrace = true,
        openBraceOnSameLine = true,

        -- indentation size and kind come from shiftwidth and expandtab
        pipelineIndentationStyle = 'IncreaseIndentationForFirstPipeline',

        alignEnumMemberValues = false,
        alignPropertyValuePairs = false,

        addWhitespaceAroundPipe = true,
        trimWhitespaceAroundPipe = true,
        whitespaceAfterSeparator = true,
        whitespaceAroundOperator = true,
        whitespaceBeforeOpenBrace = true,
        whitespaceBeforeOpenParen = true,
        whitespaceBetweenParameters = true,
        whitespaceInsideBrace = true,

        autoCorrectAliases = true,
        avoidSemicolonsAsLineTerminators = true,
        useConstantStrings = true,
        useCorrectCasing = true,
      },
      rename = { acceptDisclaimer = true },
    },
  },
}
