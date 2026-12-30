local M = {}

function M.get()
  return {
    lsp = {
      array = '󰅪', -- 󰅪 nf-md-code_brackets
      boolean = '󰨙', -- 󰨙 nf-md-toggle_switch_off_outline
      class = '󰠱', -- 󰠱 nf-md-shape,  nf-cod-symbol_class
      color = '', --  nf-cod-symbol_color
      constant = '󰏿', -- 󰏿 nf-md-pi,  nf-cod-symbol_constant
      constructor = '󰙴', -- 󰙴 nf-md-creation,  nf-cod-gear
      enum = '󱍶', -- 󱍶 nf-md-label_multiple_outline,  nf-cod-symbol_enum,  nf-fa-sort_alpha_asc
      enum_member = '󱍶', -- 󱍶 nf-md-label_multiple_outline,  nf-cod-symbol_enum_member,  nf-fa-sort_alpha_asc
      event = '󰛕', -- 󰛕 nf-md-flash_outline
      field = '󰌖', -- 󰌖 nf-md-label_outline,  nf-cod-symbol_field
      file = '󰈤', -- 󰈤 nf-md-file_outline
      folder = '󰉖', -- 󰉖 nf-md-folder_outline
      ['function'] = '󰊕', -- 󰊕 nf-md-function
      interface = '', --  nf-fa-sitemap,  nf-cod-symbol_interface
      key = '󰌆', -- 󰌆 nf-md-key
      keyword = '', --  nf-cod-symbol_keyword
      method = '󰅲', -- 󰅲 nf-md-code_parentheses,  nf-cod-symbol_method
      module = '󰅴', -- 󰅴 nf-md-code_tags,  nf-cod-symbol_namespace
      namespace = '󰦮', -- 󰦮 nf-md-tournament,  nf-cod-symbol_namespace
      null = '', --  nf-fae-cc_zero,  nf-cod-circle_slash
      number = '󰎠', -- 󰎠 nf-md-numeric
      object = '󰅩', -- 󰅩 nf-md-code_braces
      operator = '󰆕', -- 󰆕 nf-md-contrast
      package = '', --  nf-oct-package,  nf-cod-package
      property = '󰓼', -- 󰓼 nf-md-tag_outline,  nf-cod-symbol_property
      reference = '󰌷', -- 󰌷 nf-md-link,  nf-cod-references
      snippet = '󰑷', -- 󰑷 nf-md-script_outline
      string = '', --  nf-cod-case_sensitive
      struct = '󰙅', -- 󰙅 nf-md-file_tree,  nf-cod-symbol_structure
      text = '󰦨', -- 󰦨 nf-md-text,  nf-cod-symbol_key
      type_parameter = '󰅴', -- 󰅴 nf-md-code_tags,  nf-cod-symbol_parameter, 󰗴 nf-md-format_title
      unit = '', --  nf-cod-symbol_ruler, 󰑭 nf-md-ruler
      value = '󱉏', -- 󱉏 nf-md-gold,  nf-fa-money_bill
      variable = '󰀫', -- 󰀫 nf-md-alpha,  nf-cod-symbol_variable
    },
    diag = {
      error = '', --  nf-oct-x_circle_fill, 󰅙 nf-md-close_circle, ● u+25cf black circle
      hint = '󰋼', -- 󰋼 nf-md-information, ◆ u+25c6 black diamond
      info = '󰋼', -- 󰋼 nf-md-information, ◆ u+25c6 black diamond
      warning = '', --  nf-fa-warning,  nf-seti-error, ▲ u+25b2 black up-pointing triangle
    },
    diff = { added = '󰐕', modified = '󰜥', removed = '-' }, -- 󰐕 nf-md-plus, 󰜥 nf-md-tilde
    file = {
      dir = '󰉖', -- 󰉖 nf-md-folder_outline
      file = '󰈤', -- 󰈤 nf-md-file_outline
      modified = '', --  nf-cod-circle_filled, ● u+25cf black circle
      readonly = '', --  nf-fa-lock, ■ u+25a0 black square
    },
    fold = {
      closed = '', --  nf-cod-triangle_right, ▶ u+25b6 black right-pointing triangle
      open = '', --  nf-cod-triangle_down, ▼ u+25bc black down-pointing triangle
    },
    colorizer = { virtualtext = '' }, --  nf-fa-square
    gitsigns = { changed = '│', git = '󰊢', staged = '┃' }, -- │ u+2502 box drawings light vertical, 󰊢 nf-md-git, ┃ u+2503 box drawings heavy vertical
    lazy = { cmd = '', config = '', vim = '' }, --  nf-oct-terminal,  nf-fa-gear,  nf-custom-vim
    listchars = {
      eol = '󰌑', -- 󰌑 nf-md-keyboard_return, ¬ u+00ac not sign
      tab = '󰌒 ', -- 󰌒 nf-md-keyboard_tab, → u+2192 rightwards arrow
      trail = '•', -- • u+2022 bullet, · u+00b7 middle dot
    },
    lualine = { separator = { left = '', right = '' } }, --  nf-ple-left_half_circle_thick,  nf-ple-right_half_circle_thick
    qf = '󱖫', -- 󱖫 nf-md-list_status
    package = { disabled = '', enabled = '', pending = '▶' }, --  nf-cod-circle,  nf-cod-circle_filled, ▶ u+25b6 black right-pointing triangle, ○ u+25cb white circle
    terminal = '', --  nf-dev-terminal
    treesitter_context = { separator = '─' }, -- ─ u+2500 box drawings light horizontal
    truncated = '󰇘', -- 󰇘 nf-md-dots_horizontal
  }
end

return M
