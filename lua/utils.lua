local Utils = {}

Utils.get_visual_selection = function()
  local _, ls, cs = unpack(vim.fn.getpos 'v')
  local _, le, ce = unpack(vim.fn.getpos '.')

  if le < ls or (le == ls and ce < cs) then
    ls, le = le, ls
    cs, ce = ce, cs
  end

  local lines = vim.fn.getline(ls, le)
  if #lines == 0 then
    return ''
  end

  lines[#lines] = lines[#lines]:sub(1, ce)
  lines[1] = lines[1]:sub(cs)
  print(table.concat(lines, '\n'))
  return table.concat(lines, '\n')
end

return Utils
