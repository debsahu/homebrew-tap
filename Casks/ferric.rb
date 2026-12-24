cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.21.0"
  sha256 arm:   "d4d119e150f8576fdc354a816a784e8299767e1f09dd4dbe93429c6849108acb",
         intel: "264201bf037bed11f1e99d48c7bcf43231a5be01dd4fbf2f062b99eaecf84837"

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
