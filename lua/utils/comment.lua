return function(desc)
  return vim.tbl_extend("force", { noremap = true, silent = true }, { desc = desc })
end
