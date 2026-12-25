class Ferric < Formula
  desc "Open-source Rust + WebGPU NMR resonance assignment, dynamics & chemometrics CLI"
  homepage "https://debsahu.github.io/ferric/"
  version "0.22.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/debsahu/ferric/releases/download/v#{version}/ferric-v#{version}-macos-arm64.tar.gz"
      sha256 "53a8ff34fbb65cc04ef9c13c97afe235e073039637ba06edbcb0d7c6b4b63626"
    end

    on_intel do
      url "https://github.com/debsahu/ferric/releases/download/v#{version}/ferric-v#{version}-macos-x86_64.tar.gz"
      sha256 "989190583cb1ed87e701bf44ccfbc2ffdca15facf571ea7af77324acadac597b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/debsahu/ferric/releases/download/v#{version}/ferric-v#{version}-linux-x86_64.tar.gz"
      sha256 "2978af44e4b5f081aef3b53dbbb7b3175bf7a6aa2c70411fae05f3bc3cb2ddac"
    end
  end

  def install
    bin.install "bin/ferric"
    bin.install "bin/ferric-gui" if File.exist?("bin/ferric-gui")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "THIRD_PARTY.md" if File.exist?("THIRD_PARTY.md")
  end

  def caveats
    <<~EOS
      To also install the native macOS desktop workbench (FERRIC.app):
        brew install --cask debsahu/tap/ferric
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferric --version")
  end
end
