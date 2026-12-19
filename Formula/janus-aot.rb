class JanusAot < Formula
  desc "Clean-room universal AOT kernel driver, firmware, and userland binary recompiler"
  homepage "https://janusrecomp.org"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.3.0/janus-aot-macos-arm64", using: :nounzip
      sha256 "5a57504205e01a48bf2d16ec765ca54c9f64675a9989034179b6c199dc45734e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.3.0/janus-aot-linux-x86_64", using: :nounzip
      sha256 "a6b5d2bf364d823f22dcbdaf1ac59704d3cc18e4801f05869a3b7f7b08fd26da"
    end
  end

  def install
    if OS.mac?
      bin.install "janus-aot-macos-arm64" => "janus-aot"
    else
      bin.install "janus-aot-linux-x86_64" => "janus-aot"
    end
  end

  test do
    assert_match "JANUS-AOT", shell_output("#{bin}/janus-aot --help")
    out = shell_output("#{bin}/janus-aot catalog")
    assert_match "\"targets\"", out
  end
end
