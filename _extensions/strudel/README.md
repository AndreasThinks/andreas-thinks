# Strudel Extension for Quarto

Embed interactive [Strudel](https://strudel.cc) live coding music patterns in your Quarto documents.

## Installation

```bash
quarto add andreas-thinks/strudel
```

Or copy the `_extensions/strudel` directory to your Quarto project.

## Usage

First, add the `strudel` filter to your document's YAML front matter:

```yaml
---
title: "My Document"
filters:
  - strudel
---
```

### Embed Strudel Code

Use code blocks with the `.strudel` class to embed live-editable Strudel patterns:

````markdown
```{.strudel}
note("c a f e").sound("piano")
```
````

### Custom Size

Specify custom height and width as attributes:

````markdown
```{.strudel height="500" width="800px"}
s("bd sd").fast(2)
```
````

### Embed from Strudel.cc

Link to an existing pattern using its tune ID with the shortcode:

```markdown
{{< strudel tune="xwWRfuCE8TAR" width="100%" height="400" >}}
```

## Parameters

### Code Block Attributes

- `height`: Height in pixels (default: "400")
- `width`: Width with CSS units (default: "100%")
- `tune`: Strudel.cc tune ID for iframe embedding (uses iframe instead of embed)

### Shortcode Parameters

- `tune`: Strudel.cc tune ID (required for shortcode)
- `height`: Height in pixels (default: "400")
- `width`: Width with CSS units (default: "100%")

## About Strudel

Strudel is a music live coding environment for the browser, porting the TidalCycles pattern language to JavaScript. Learn more at [strudel.cc](https://strudel.cc).

## License

MIT
