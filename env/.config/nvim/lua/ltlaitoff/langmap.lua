local function escape(str)
  return vim.fn.escape(str, [[;,."|\]])
end

local pairs_list = {
  {
    ua = [[йцукенгшщзхїфівапролджєячсмитьбю.ґ]],
    en = [[qwertyuiop[]asdfghjkl;'zxcvbnm,./`]],
  },
  {
    ua = [[ЙЦУКЕНГШЩЗХЇФІВАПРОЛДЖЄЯЧСМИТЬБЮ,Ґ]],
    en = [[QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>?~]],
  },
}

local parts = {}
for _, p in ipairs(pairs_list) do
  local n_ua = vim.fn.strchars(p.ua)
  local n_en = vim.fn.strchars(p.en)
  assert(n_ua == n_en, ("langmap length mismatch: ua=%d en=%d"):format(n_ua, n_en))

  table.insert(parts, escape(p.ua) .. ';' .. escape(p.en))
end

vim.opt.langmap = table.concat(parts, ',')

