vim.diagnostic.config({
  underline = true,          -- подчёркивание проблемного места
  signs = true,              -- значки в колонке слева
  virtual_text = true,       -- текст ошибки в конце строки
  update_in_insert = true,  -- не обновлять во время набора
  severity_sort = true,
  float = { border = "rounded" },
})
