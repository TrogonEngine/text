# Trogon Text

Translate messages and lay out text in any direction: Latin, Arabic, Hebrew, Devanagari and CJK, with font fallback, a caret that respects graphemes and rendering to an image.

[Documentation](https://trogonengine.github.io/docs/text/) · [All modules](https://trogonengine.github.io/docs/#modules) · [Changelog](CHANGELOG.md)

## Install

```sh
go get github.com/trogonengine/text@latest
```

Needs Go 1.27 or later.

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

## Translate

The root package reads JSON catalogs. Import `github.com/trogonengine/text/shape` for layout, fallback, selection and rendering.

## Fonts

Inter Regular and Bold, Noto Sans Arabic, Noto Sans Hebrew and Noto Sans Devanagari are embedded in [fonts](fonts/README.md). Include their [SIL Open Font License and copyright notices](fonts/OFL.txt) when redistributing the fonts. CJK fallback uses a system font. It may be a collection (`.ttc`) or a variable font, and bold text uses its weight axis. The system's preferred sans-serif font comes first, then every font `fc-list` knows. Set `TROGON_CJK_FONT` to a font file to use that one instead.

For joined emoji, install an outline font such as Noto Emoji. Set `TROGON_EMOJI_FONT` to its TTF or OTF path before the shaper first sees a supplementary pictograph. The shaper tries this file first, then fonts listed by fontconfig. It checks for a drawable 👨‍👩‍👧 ligature and skips files over 32 MiB. Bitmap and colour layers are not rendered. Without a suitable font, missing glyphs can still appear, but a joined family remains one editing cluster.

## Test

```sh
GOWORK=off go test ./...
```

## Releases and license

Trogon is before 1.0, so a release can change an API or a file format in place. Each module has its own [version](VERSION) and tag. The [SDK](https://github.com/TrogonEngine/trogon) tests updates before it adopts them. See the [release policy](https://github.com/TrogonEngine/trogon/blob/main/docs/versions.md).

No license has been chosen for this module yet.
