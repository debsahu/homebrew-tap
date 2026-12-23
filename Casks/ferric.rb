cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.2"
  sha256 arm:   "8027a647bdf9f84203d558f7bbb844c1b52dc8017ac7e4ba6fcc470cc8f875e6",
         intel: "9a28b8d022f463a03ac1dfc316515b757cb158092357a46dc1d559bad3e06bfd"

  url "https://github.com/debsahu/ferric/releases/download/v#{version}/ferric-v#{version}-macos-#{arch}.dmg"
  name "FERRIC"
  desc "Open-source Rust + WebGPU NMR resonance assignment, dynamics & chemometrics workbench"
  homepage "https://debsahu.github.io/ferric/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "FERRIC.app"
  binary "#{appdir}/FERRIC.app/Contents/MacOS/ferric"

  caveats <<~EOS
    FERRIC.app is ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks first launch,
    remove the quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/FERRIC.app
  EOS
end
