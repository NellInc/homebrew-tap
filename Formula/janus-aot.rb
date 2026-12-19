class JanusAot < Formula
  desc "Clean-room universal AOT kernel driver, firmware, and userland binary recompiler"
  homepage "https://janusrecomp.org"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.4.0/janus-aot-macos-arm64", using: :nounzip
      sha256 "9de2fd9668bc61a494157b0c2ac41dee2c8952e8e98f641e91d5d466007be9a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.4.0/janus-aot-linux-x86_64", using: :nounzip
      sha256 "c36b2560c7385a29b8f1ed688f1e4ddc4475359213133f3e448c0fa8ab15b556"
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
