local status, comment = pcall(require, "todo-comments")
if (not status) then return end

comment.setup({
  signs = true, -- icono en la columna izquierda
  keywords = {
    FIX = {
      icon = " ",
      color = "error",
      alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
    },
    TODO = {
      icon = " ",
      color = "info",
    },
    HACK = {
      icon = " ",
      color = "warning",
    },
    WARN = {
      icon = " ",
      color = "warning",
      alt = { "WARNING", "XXX" },
    },
    NOTE = {
      icon = " ",
      color = "hint",
      alt = { "INFO" },
    },
  },
  highlight = {
    before = "",
    keyword = "wide",
    after = "fg",
  },
  -- Colores de Catppuccin Mocha
  colors = {
    error = { "DiagnosticError", "ErrorMsg", "#F38BA8" },     -- Red
    warning = { "DiagnosticWarn", "WarningMsg", "#FAB387" },  -- Peach
    info = { "DiagnosticInfo", "#89B4FA" },                   -- Blue
    hint = { "DiagnosticHint", "#A6E3A1" },                   -- Green
    default = { "Identifier", "#CBA6F7" },                    -- Mauve
    test = { "Identifier", "#F5C2E7" },                       -- Pink
    perf = { "DiagnosticHint", "#F9E2AF" },                   -- Yellow
  }
})
