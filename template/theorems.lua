-- template/theorems.lua
local envs = {
  theorem = true,
  corollary = true,
  lemma = true,
  conjecture = true,
  remark = true,
  proof = true,
  disclosure = true,
}

function Div(el)
  for _, cls in ipairs(el.classes) do
    if envs[cls] then
      local title = (el.attributes["title"] or ""):gsub('"', '\\"')
      local blocks = {
        pandoc.RawBlock("typst", string.format('#%s(title: "%s")[', cls, title)),
      }
      for _, b in ipairs(el.content) do
        table.insert(blocks, b)
      end
      table.insert(blocks, pandoc.RawBlock("typst", "]"))
      return blocks
    end
  end
end
