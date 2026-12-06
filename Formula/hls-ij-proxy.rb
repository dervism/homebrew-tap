class HlsIjProxy < Formula
  desc "LSP relay that makes IntelliJ work with haskell-language-server"
  homepage "https://github.com/dervism/hls-ij-proxy"
  url "https://github.com/dervism/hls-ij-proxy/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "22bfe912d58b80a48be51f07cf8c25c225350304ead4e348d8dab8e11520012e"
  license "MIT"
  head "https://github.com/dervism/hls-ij-proxy.git", branch: "main"

  bottle do
    root_url "https://github.com/dervism/homebrew-tap/releases/download/hls-ij-proxy-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "b8c77f69c4c1deb46cef25af7637528300471781ac998148acaeca8d12a92a7e"
    sha256 cellar: :any,                 x86_64_linux: "4a0f26e364be19c5aad8bad7224436a7a53a034eab375d59cfa000bbf81853cf"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      hls-ij-proxy starts haskell-language-server-wrapper from your PATH.
      Install it with a GHC it was built for:
        brew install ghc cabal-install haskell-language-server
      In IntelliJ, under Settings > Languages & Frameworks > Language Servers,
      set the executable path to #{HOMEBREW_PREFIX}/bin/hls-ij-proxy
      and the arguments to --lsp.
    EOS
  end

  test do
    # A stand-in server that echoes its input shows what the proxy forwards.
    (testpath/"haskell-language-server-wrapper").write <<~SH
      #!/bin/sh
      exec cat
    SH
    chmod 0755, testpath/"haskell-language-server-wrapper"
    ENV.prepend_path "PATH", testpath

    body = {
      jsonrpc: "2.0",
      method:  "textDocument/didOpen",
      params:  {
        textDocument: { uri: "file://#{testpath}/Lib.hs", languageId: "plaintext", version: 1, text: "" },
      },
    }.to_json
    output = pipe_output(bin/"hls-ij-proxy", "Content-Length: #{body.bytesize}\r\n\r\n#{body}", 0)
    assert_match '"languageId":"haskell"', output
  end
end
