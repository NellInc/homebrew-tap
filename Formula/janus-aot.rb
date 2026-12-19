class JanusAot < Formula
  desc "Clean-room universal AOT kernel driver, firmware, and userland binary recompiler"
  homepage "https://janusrecomp.org"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.5.0/janus-aot-macos-arm64", using: :nounzip
      sha256 "901aa8f17648e9d878a2cc280b24b62ae196f4697be845330e1271321bda2c12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.5.0/janus-aot-linux-x86_64", using: :nounzip
      sha256 "735a149c5d31599ed6d454eae679113f7411c7f4a7dc672168de78d0e381d8b3"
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
