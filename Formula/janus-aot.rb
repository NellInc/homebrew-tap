class JanusAot < Formula
  desc "Clean-room universal AOT kernel driver, firmware, and userland binary recompiler"
  homepage "https://janusrecomp.org"
  version "0.45.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NellInc/janus-aot/releases/download/v0.45.0/janus-aot-macos-arm64", using: :nounzip
      sha256 "e8708ea6d9db292d8c5bca9c34c5190ec9fe120d5a739a034282a4437498c924"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NellInc/janus-aot/releases/download/v0.45.0/janus-aot-linux-x86_64", using: :nounzip
      sha256 "6a476f78d0e7ebfbed069d4ba0b11ebcd156fd752b5edd538b53ba9be4d486ad"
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
