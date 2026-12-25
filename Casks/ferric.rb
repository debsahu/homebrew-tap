cask "ferric" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.3"
  sha256 arm:   "2d455e6e3841db39da10990dd4b9ca59e690b0d33906a9896e08947cdd5e1a97",
         intel: "46e0750610f99587da04aaf1c5d7692f4203f2ada9ac7dfe4ef23bb769955a89"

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
