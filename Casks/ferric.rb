cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.24.0"
  sha256 arm:   "75e86691e943c8b9fff56bee62d009aa7978ee1ff645ee8353dca3521ed023c2",
         intel: "0de63eb7bde3626430d6275a7cc15ca5052d24e84c846384069c0afde087f281"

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
