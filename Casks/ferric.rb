cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.1"
  sha256 arm:   "9bb3ef7d6449df2da546ecb175c54468b4929b1088899b1afda8a2a96f597182",
         intel: "f92d20c27d740a784dcc21d7de759bab86728bebff9c3d6769c1762263a293fd"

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
