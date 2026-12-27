cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.0"
  sha256 arm:   "4ee6dbc561ff1adb7fadc2bd53bdf05c15800fecfb5e6741063c47904271bf7a",
         intel: "79878a3e47589a238681a891cca487a665bc1965e26dd8a7a82230c62a24cd49"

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
