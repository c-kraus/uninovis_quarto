-- Base64 encoder (pure Lua, no external dependencies)
local b64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'

local function base64_encode(data)
  return ((data:gsub('.', function(x)
    local r, b = '', x:byte()
    for i = 8, 1, -1 do
      r = r .. (b % 2^i - b % 2^(i-1) > 0 and '1' or '0')
    end
    return r
  end) .. '0000'):gsub('%d%d%d%d%d%d', function(x)
    if #x < 6 then return '' end
    local c = 0
    for i = 1, 6 do c = c + (x:sub(i,i) == '1' and 2^(6-i) or 0) end
    return b64:sub(c+1, c+1)
  end) .. ({ '', '==', '=' })[#data % 3 + 1])
end

local function inject_node_pattern(doc)
  if not quarto.doc.is_format("html") then return nil end

  local ext_dir = pandoc.path.directory(PANDOC_SCRIPT_FILE)
  local img_path = pandoc.path.join({ext_dir, "node-pattern.png"})

  local f = io.open(img_path, "rb")
  if not f then return nil end
  local data = f:read("*all")
  f:close()

  local encoded = base64_encode(data)
  local data_url = "data:image/png;base64," .. encoded

  local style_html = string.format([[
<style>
.sidebar-node-element {
  padding: 0.25rem 0.5rem 0.75rem;
  text-align: center;
}
.sidebar-node-element::before {
  content: "";
  display: block;
  width: 100%%;
  height: 160px;
  background-image: url('%s');
  background-size: contain;
  background-repeat: no-repeat;
  background-position: center;
  opacity: 0.85;
}
</style>
]], data_url)

  local style_block = pandoc.RawBlock("html", style_html)
  table.insert(doc.blocks, 1, style_block)
  return doc
end

return { { Pandoc = inject_node_pattern } }
