local action = require('vfiler/action')
require('vfiler/config').setup {
  options = {
    show_hidden_files = true,
  },
  mappings = {
    ['<F5>'] = action.reload,
    ['C'] = action.copy_to_filer,
    ['M'] = action.move_to_filer,
    ['P'] = action.sync_with_current_filer,
    ['Q'] = action.quit,
    ['R'] = action.rename,
    ['W'] = action.toggle_preview,
    ['p'] = action.paste,
    ['yf'] = action.yank_path,
    ['yy'] = action.copy,
  },
}
