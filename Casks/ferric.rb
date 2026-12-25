cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.1"
  sha256 arm:   "24ea3bf611da44ded3fb6402bb569e4d38f28c52f3e3ba391e5182e9d7e5849b",
         intel: "3355411de3a5f48f16eecb9c315aa4f056ea6fc867d9e47e4814b06b31e0e80f"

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
