cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.24.1"
  sha256 arm:   "c5bd47c0ec218c786dd88c9a816ada607ad0ff101f3f5e8ef15cc09ea9c534ef",
         intel: "7b33735722effe6c9eb0adc2c541fb216ba12f15dbbe43130949d612e316b811"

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
