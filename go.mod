module github.com/trogonengine/text

go 1.27

toolchain go1.27.1

require (
	github.com/go-text/typesetting v0.3.5
	github.com/gogpu/gg v0.52.9
	github.com/trogonengine/core v0.0.0-20261213010916-26ec47ad9a0d
	golang.org/x/image v0.45.0
	golang.org/x/text v0.41.0
)

require (
	github.com/go-webgpu/webgpu v0.6.0 // indirect
	github.com/gogpu/gpucontext v0.32.1 // indirect
	github.com/gogpu/gputypes v0.9.2 // indirect
	github.com/gogpu/naga v0.22.8 // indirect
)

// Use the TrogonEngine forks at these versions so workspace checkouts still take precedence.
replace (
	github.com/go-webgpu/goffi v0.6.8 => github.com/trogonengine/goffi v0.6.9-0.20261214023111-6a1b48d441e4
	github.com/gogpu/naga v0.22.8 => github.com/trogonengine/shader v0.22.9-0.20261214020023-05c7d855e481
	github.com/gogpu/wgpu v0.35.6 => github.com/trogonengine/gpu v0.0.0-20261214021654-8c9afefba3b5
)
