-- Strudel shortcode for Quarto
-- Embeds Strudel patterns by tune ID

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

function strudel(args, kwargs, meta)
  ensureHtmlDeps()

  local height = "400"
  local width = "100%"
  local tune = ""

  if kwargs["height"] then
    height = pandoc.utils.stringify(kwargs["height"])
  end
  if kwargs["width"] then
    width = pandoc.utils.stringify(kwargs["width"])
  end
  if kwargs["tune"] then
    tune = pandoc.utils.stringify(kwargs["tune"])
  end

  if tune == "" then
    return pandoc.Str("[strudel: tune ID required]")
  end

  local iframe = string.format(
    '<iframe src="https://strudel.cc/?%s" width="%s" height="%s" style="border:1px solid #ccc; border-radius: 4px;"></iframe>',
    tune, width, height
  )
  return pandoc.RawBlock('html', iframe)
end

return {
  ['strudel'] = strudel
}
