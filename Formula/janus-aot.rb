class JanusAot < Formula
  desc "Clean-room universal AOT kernel driver, firmware, and userland binary recompiler"
  homepage "https://janusrecomp.org"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.2.0/janus-aot-macos-arm64", using: :nounzip
      sha256 "78acf0be85a2ea185b5afbf39ce6752dd80b97ba616fc02ef17868b55fcaf060"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NellInc/janus-aot/releases/download/v1.2.0/janus-aot-linux-x86_64", using: :nounzip
      sha256 "2c21f0b567d12046f4ce63e6d1d1ce4e3211f28df57c48668e97f0961fd7f659"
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
