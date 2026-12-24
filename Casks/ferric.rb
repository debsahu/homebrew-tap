cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.4"
  sha256 arm:   "99fa8ab27d1e1fcda4ad86cafba3c99059680bdb5e7805038f1ebfa34f0def93",
         intel: "41cdf676d48af4e13e2ef92bf71288a282ab50a71b232c2056ce4e66de1de52f"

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
