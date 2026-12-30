local M = {}

local icons = require('cfg.icons').get()

local function buffer()
  return vim.fn.bufnr '%'
end

local function format()
  return (vim.o.fileencoding == '' and '' or vim.o.fileencoding .. ' ')
    .. (vim.o.fileformat == 'unix' and 'lf' or 'crlf')
end

local function cursor()
  local selection = tostring(require 'lualine.components.selectioncount'())
  return string.format(
    '%.f%s %d×%d%s', -- × u+00d7 multiplication sign
    100 * vim.fn.line '.' / vim.fn.line '$',
    '󱉸', -- 󱉸 nf-md-percent_outline
    vim.fn.line '.',
    vim.fn.col '.',
    selection == '' and '' or ' ' .. selection:gsub('x', '×')
  )
end

local function recording()
  local register = vim.fn.reg_recording()
  return register == '' and '' or '@' .. register
end

local function refresh_on_recording()
  vim.api.nvim_create_autocmd({ 'RecordingEnter', 'RecordingLeave' }, {
    callback = function()
      vim.schedule(require('lualine').refresh)
    end,
    group = vim.api.nvim_create_augroup('LualineRecording', { clear = true }),
  })
end

local function search()
  if vim.v.hlsearch == 0 then
    return ''
  end
  local ok, count = pcall(vim.fn.searchcount, { maxcount = 999, timeout = 100 })
  if not ok or (count.total or 0) == 0 or count.incomplete == 1 then -- 1 is timed out
    return ''
  end
  local more = count.incomplete == 2 -- over maxcount
  return string.format(
    '%s󰿟%s', -- 󰿟 nf-md-slash_forward
    count.current > count.maxcount and '>' .. count.maxcount or count.current,
    more and '>' .. count.maxcount or count.total
  )
end

local function recording_cond()
  return recording() ~= ''
end

local function search_cond()
  return search() ~= ''
end

local function contains(table, item)
  for _, value in ipairs(table) do
    if item == value then
      return true
    end
  end
  return false
end

local function buffer_cond()
  return not contains({ 'help', 'netrw', 'qf' }, vim.o.filetype)
end

local function filename_cond()
  return not contains({ 'netrw', 'qf', 'checkhealth' }, vim.o.filetype)
end

local function format_cond()
  return not contains({ 'checkhealth', 'help', 'netrw', 'qf' }, vim.o.filetype)
    and not (vim.o.buftype ~= '' and vim.o.buftype == 'terminal')
end

local function mode_fmt(mode)
  return mode:sub(1, 1):lower()
end

local function filetype_fmt(filetype)
  if filetype == '' and vim.o.buftype ~= 'terminal' then
    return ''
  end
  local icon = MiniIcons.get('filetype', filetype)
  local name = filetype:lower()
  if vim.o.buftype == 'terminal' then
    icon = icons.terminal
    name = 'term'
  elseif filetype == 'qf' then
    icon = icons.qf
  end
  return icon .. ' ' .. name
end

local function tabs_fmt(name, context)
  local bufnr = vim.fn.tabpagebuflist(context.tabnr)[vim.fn.tabpagewinnr(context.tabnr)]
  local buftype = vim.fn.getbufvar(bufnr, '&buftype')
  local filetype = vim.fn.getbufvar(bufnr, '&filetype')
  local icon = MiniIcons.get('filetype', filetype)
  local mod = vim.fn.getbufvar(bufnr, '&mod')
  if buftype == 'terminal' then
    icon = icons.terminal
    name = 'term'
  elseif filetype == 'checkhealth' then
    name = 'checkhealth'
  elseif filetype == 'qf' then
    icon = icons.qf
    name = 'qf'
  elseif name == '[No Name]' then
    icon = MiniIcons.get('default', 'file')
    name = 'untitled'
  end
  return (icon == nil and '' or icon .. ' ')
    .. name
    .. (mod == 1 and ' ' .. icons.file.modified or '')
end

local function bubble(component)
  local separator = icons.lualine.separator
  component.padding = 0
  component.separator = { left = separator.left, right = separator.right }
  return component
end

function M.config()
  local lualine_loaded, lualine = pcall(require, 'lualine')
  if not lualine_loaded then
    return
  end

  local space = {
    function()
      return ' '
    end,
    color = { fg = 'NONE', bg = 'NONE' },
    padding = 0,
  }

  local function space_if(cond)
    return vim.tbl_extend('force', space, { cond = cond })
  end

  local filename = {
    'filename',
    symbols = {
      modified = icons.file.modified,
      readonly = icons.file.readonly,
      unnamed = 'untitled',
    },
    cond = filename_cond,
  }

  local filetype = { 'filetype', fmt = filetype_fmt }

  lualine.setup {
    options = {
      icons_enabled = false,
      theme = require('cfg.' .. require('cfg.theme').get().vim).lualine_theme(),
      component_separators = '',
      section_separators = '',
      always_show_tabline = false,
    },
    sections = {
      lualine_a = { bubble { 'mode', fmt = mode_fmt }, space },
      lualine_b = { bubble { buffer, cond = buffer_cond } },
      lualine_c = { filename },
      lualine_x = {
        {
          'diagnostics',
          sources = { 'nvim_diagnostic' },
          sections = { 'error', 'warn', 'info', 'hint' },
          symbols = {
            error = icons.diag.error .. ' ',
            warn = icons.diag.warning .. ' ',
            info = icons.diag.info .. ' ',
            hint = icons.diag.hint .. ' ',
          },
        },
        {
          'diff',
          symbols = {
            added = icons.diff.added,
            modified = icons.diff.modified,
            removed = icons.diff.removed,
          },
        },
        filetype,
      },
      lualine_y = {
        bubble { recording, cond = recording_cond, color = 'lualine_a_replace' },
        space_if(recording_cond),
        bubble { search, cond = search_cond, color = 'Search' },
        space_if(search_cond),
        bubble { format, cond = format_cond },
      },
      lualine_z = { space, bubble { cursor } },
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { filename },
      lualine_x = { filetype },
      lualine_y = {},
      lualine_z = {},
    },
    tabline = {
      lualine_a = {
        {
          'tabs',
          tab_max_length = 32,
          max_length = vim.o.columns,
          mode = 1,
          show_modified_status = false,
          tabs_color = { active = 'lualine_c_normal', inactive = 'lualine_c_inactive' },
          fmt = tabs_fmt,
        },
      },
      lualine_b = {},
      lualine_c = {},
      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
  }

  refresh_on_recording()
end

return M
