local server = vim.fn.stdpath 'data' .. '/mason/packages/powershell-editor-services'
local temp = vim.fn.stdpath 'cache' .. '/powershell_es'

local cmd = ("& '%s/PowerShellEditorServices/Start-EditorServices.ps1' \z
  -BundledModulesPath '%s' -AdditionalModules @() \z
  -LogLevel Normal -LogPath '%s' \z
  -SessionDetailsPath '%s/session.json' \z
  -FeatureFlags @() \z
  -HostName nvim -HostProfileId 0 -HostVersion 1.0.0 \z
  -Stdio"):format(server, server, temp, temp)

return {
  cmd = { 'pwsh.exe', '-NoLogo', '-NoProfile', '-Command', cmd },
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
