-- Strudel filter for Quarto
-- Processes code blocks with the 'strudel' class

local added_dependency = false

function ensureHtmlDeps()
  if not added_dependency then
    quarto.doc.add_html_dependency({
      name = 'strudel-embed',
      version = 'latest',
      scripts = {
        {
          path = "",
          attribs = {src = "https://unpkg.com/@strudel/embed@latest"},
          afterBody = false
        }
      }
    })
    added_dependency = true
  end
end

function CodeBlock(block)
  -- Check if the block has the 'strudel' class
  for _, class in ipairs(block.classes) do
    if class == "strudel" then
      ensureHtmlDeps()

      local code = block.text
      local height = block.attributes["height"] or "400"
      local width = block.attributes["width"] or "100%"
      local tune = block.attributes["tune"] or ""

      -- If a tune ID is provided, use iframe mode
      if tune ~= "" then
        local iframe = string.format(
          '<iframe src="https://strudel.cc/?%s" width="%s" height="%s" style="border:1px solid #ccc; border-radius: 4px;"></iframe>',
          tune, width, height
        )
        return pandoc.RawBlock('html', iframe)
      end

      -- Otherwise use the embed component with the provided code
      local html = string.format(
        '<strudel-repl style="display:block; height:%spx; width:%s; margin: 1em 0;">\n<!--\n%s\n-->\n</strudel-repl>',
        height, width, code
      )

      return pandoc.RawBlock('html', html)
    end
  end
end
