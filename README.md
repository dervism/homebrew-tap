# dervism's Homebrew tap

Homebrew formulae for projects by [dervism](https://github.com/dervism).

## Formulae

| Formula | Description |
| --- | --- |
| [git-agent](#git-agent) | Generate git commit messages from your changes with a language model |
| [egon-mcp](#egon-mcp) | MCP server for creating, editing, checking and rendering Egon.io domain stories |
| [hls-ij-proxy](#hls-ij-proxy) | LSP relay that makes IntelliJ work with haskell-language-server |

### git-agent

[git-agent](https://github.com/dervism/git-agent) writes git commit messages for your
changes with a language model, running on your own machine or at a cloud provider.
Homebrew builds it from source, and installs its own Rust for the build if you don't
have it yet. Its [README](https://github.com/dervism/git-agent#readme) explains how to
set it up.

### egon-mcp

[egon-mcp](https://github.com/dervism/egon-mcp) lets AI agents create, edit, check and
render domain stories for [Egon.io](https://egon.io), the Domain Storytelling modeler.
Homebrew installs it from npm with its own Node, and links the agent skill that comes
with it to `$(brew --prefix egon-mcp)/share/egon-mcp/skill`. Its
[README](https://github.com/dervism/egon-mcp#readme) explains how to connect it to
Claude Code or Claude Desktop.

### hls-ij-proxy

[hls-ij-proxy](https://github.com/dervism/hls-ij-proxy) sits between IntelliJ's
built-in LSP client and haskell-language-server, and tells HLS which files are Haskell
so it checks them. It runs `haskell-language-server-wrapper` from your `PATH`, which
Homebrew doesn't install with it. Its
[README](https://github.com/dervism/hls-ij-proxy#readme) explains which Haskell tools to
install and how to set it up in IntelliJ.

## Installing

Install a formula by its full name:

```sh
brew install dervism/tap/git-agent
```

This trusts only the formula you install, not the rest of this tap.
`brew upgrade git-agent` updates it later.

### By short name

Homebrew only loads formulae from taps outside Homebrew that you have trusted. To
install by the short name, tap the repository and trust the formula first:

```sh
brew tap dervism/tap
brew trust --formula dervism/tap/git-agent
brew install git-agent
```

### In a Brewfile

For `brew bundle`, mark the formula as trusted:

```ruby
brew "dervism/tap/git-agent", trusted: true
```

`brew help`, `man brew` or [Homebrew's documentation](https://docs.brew.sh) explain
the rest.
