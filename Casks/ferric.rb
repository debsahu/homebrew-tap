cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.23.0"
  sha256 arm:   "a96a6794c0bf6a2e77b7f0f1a5a383539fefac84ed74e0463237b2e520028a6c",
         intel: "2fffc0e4cd12e395f5f64441012750680986640fe697db70a604cd3b194ed984"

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
