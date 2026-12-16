# Trogon Text

Format localized messages and lay out bidirectional text for a game or editor. The root package reads JSON catalogs. Import `github.com/trogonengine/text/shape` when you need font fallback, grapheme-aware selection or rendering to an RGBA image.

## Lay out a label

```go
package main

import (
	"fmt"

	"github.com/trogonengine/text/shape"
)

func main() {
	var shaper shape.Shaper
	line := shaper.Layout("مرحبًا Ana", 24, false)
	fmt.Println(line.RTL(), line.Width())
}
```

Keep one shaper per host to reuse its font cache. Caret and selection offsets count UTF-8 bytes. For translated labels, load `en.json` and an optional locale file with `text.Load`, then pass the result of `Catalog.Format` to `Layout`. The [selection test](layout_test.go) demonstrates that flow.

## Fonts

Inter Regular and Bold, Noto Sans Arabic, Noto Sans Hebrew and Noto Sans Devanagari are embedded in [fonts](fonts/README.md). Include their [SIL Open Font License and copyright notices](fonts/OFL.txt) when redistributing the fonts. CJK fallback uses a system font. It may be a collection (`.ttc`) or a variable font, and bold text uses its weight axis. The system's preferred sans-serif font comes first, then every font `fc-list` knows. Set `TROGON_CJK_FONT` to a font file to use that one instead.

Run `GOWORK=off go test ./...` from this directory.

## Releases

This module has its own [version](VERSION). A release tag must match that file. The [SDK](https://github.com/TrogonEngine/trogon) tests compatible updates before adopting them. Use the exact version selected in the SDK's go.mod to reproduce a game build.

[Changelog](CHANGELOG.md) · [Release policy](https://github.com/TrogonEngine/trogon/blob/main/docs/versions.md)
