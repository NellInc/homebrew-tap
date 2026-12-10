# NellInc Homebrew Tap

Official Homebrew tap for [JANUS-AOT](https://github.com/NellInc/janus-aot) (Apache-2.0 clean-room universal AOT binary recompiler across 32 CPU ISAs, 56 formats, and 144 targets).

## Install (Zero Python Required)

```bash
brew install nellinc/tap/janus-aot
janus-aot --help
janus-aot ui --host 127.0.0.1 --port 8765 --open
```

Supports macOS Apple Silicon (`arm64`) and Linux `x86_64` via verified single-file release binaries from [JANUS-AOT Releases](https://github.com/NellInc/janus-aot/releases).
